<template>
	<view class="page">
		<view v-if="booting" class="card">
			<text class="muted">加载档案与健康数据…</text>
		</view>
		<template v-else>
			<view class="card">
				<text class="title">健康数据录入</text>
				<text class="sub">档案编号 {{ profileId }} · 请先完善「我的」中的个人信息</text>
				<input class="input" v-model="newItem.date" placeholder="日期 yyyy-MM-dd" />
				<input class="input" v-model="newItem.weight" type="digit" placeholder="体重(kg)，与血压至少填一项" />
				<input class="input" v-model="newItem.bp" placeholder="血压 如 120/80（可与体重同时填）" />
				<button class="btn primary" :disabled="submitting" @click="addItem">{{ editingId ? '保存修改' : '新增数据' }}</button>
				<button v-if="editingId" class="btn" @click="cancelEdit">取消编辑</button>
			</view>

			<view class="card mt">
				<view class="row">
					<text class="title">数据趋势与管理</text>
					<text class="link" @click="shareReport">复制趋势摘要</text>
				</view>
				<view class="chart">{{ chartText }}</view>
				<view v-if="!list.length" class="empty">暂无记录，请在上方新增</view>
				<view class="list-item" v-for="item in list" :key="item.dataId">
					<view class="col">
						<text class="main-line">{{ item.recordDate }} · {{ formatWeight(item.weight) }} · {{ formatBp(item) }}</text>
						<text v-if="item.remark" class="remark">{{ item.remark }}</text>
					</view>
					<view class="actions">
						<text class="link" @click="editItem(item)">修改</text>
						<text class="danger" @click="removeItem(item)">删除</text>
					</view>
				</view>
			</view>
		</template>
	</view>
</template>

<script setup>
import { computed, reactive, ref } from 'vue'
import { onShow } from '@dcloudio/uni-app'
import {
	ensureMiniProfileId,
	listMiniHealthData,
	addMiniHealthData,
	updateMiniHealthData,
	deleteMiniHealthData,
	normalizeHealthDataRow
} from '../../utils/api.js'

function todayStr() {
	const d = new Date()
	const m = d.getMonth() + 1
	const day = d.getDate()
	const p = (n) => (n < 10 ? '0' + n : '' + n)
	return `${d.getFullYear()}-${p(m)}-${p(day)}`
}

function parseBp(s) {
	if (!s || !String(s).trim()) return { high: null, low: null }
	const m = String(s).trim().match(/^(\d+)\s*\/\s*(\d+)$/)
	if (!m) return null
	return { high: parseInt(m[1], 10), low: parseInt(m[2], 10) }
}

const booting = ref(true)
const submitting = ref(false)
const profileId = ref(null)
const list = ref([])
const editingId = ref(null)

const newItem = reactive({
	date: todayStr(),
	weight: '',
	bp: ''
})

const chartText = computed(() => {
	if (!list.value.length) return '暂无体重数据'
	const weights = list.value.map((i) => i.weight).filter((w) => w != null && !Number.isNaN(w))
	if (!weights.length) return '暂无体重数据'
	return `近 ${weights.length} 次体重：${weights.map((w) => w).join(' → ')} kg`
})

function formatWeight(w) {
	if (w == null || w === '') return '体重—'
	return `${w} kg`
}

function formatBp(item) {
	if (item.bpHigh != null && item.bpLow != null) return `${item.bpHigh}/${item.bpLow}`
	return '血压—'
}

async function reloadList() {
	if (!profileId.value) return
	const rows = await listMiniHealthData(profileId.value)
	list.value = rows
}

async function boot() {
	booting.value = true
	try {
		const id = await ensureMiniProfileId()
		profileId.value = id
		await reloadList()
	} catch (e) {
		const msg = (e && e.msg) || '无法加载档案，请检查网络与后端'
		uni.showModal({ title: '提示', content: String(msg), showCancel: false })
	} finally {
		booting.value = false
	}
}

onShow(() => {
	boot()
})

const cancelEdit = () => {
	editingId.value = null
	newItem.date = todayStr()
	newItem.weight = ''
	newItem.bp = ''
}

const editItem = (item) => {
	const n = normalizeHealthDataRow(item)
	if (!n) return
	editingId.value = n.dataId
	newItem.date = n.recordDate
	newItem.weight = n.weight != null ? String(n.weight) : ''
	if (n.bpHigh != null && n.bpLow != null) {
		newItem.bp = `${n.bpHigh}/${n.bpLow}`
	} else {
		newItem.bp = ''
	}
	uni.pageScrollTo({ scrollTop: 0, duration: 200 })
}

const buildPayload = () => {
	const w = newItem.weight === '' ? null : Number(newItem.weight)
	const bp = parseBp(newItem.bp)
	if (newItem.bp && !bp) {
		return { err: '血压格式应为 收缩压/舒张压，如 120/80' }
	}
	if (w != null && (Number.isNaN(w) || w <= 0)) {
		return { err: '体重须为大于 0 的数字' }
	}
	const hasW = w != null && !Number.isNaN(w) && w > 0
	const hasBp = bp && bp.high > 0 && bp.low > 0
	if (!hasW && !hasBp) {
		return { err: '请至少填写有效体重或完整血压' }
	}
	if (!newItem.date || !/^\d{4}-\d{2}-\d{2}$/.test(newItem.date)) {
		return { err: '请填写正确日期 yyyy-MM-dd' }
	}
	return {
		payload: {
			profileId: profileId.value,
			recordDate: newItem.date,
			weight: hasW ? w : null,
			bpHigh: hasBp ? bp.high : null,
			bpLow: hasBp ? bp.low : null,
			remark: null
		}
	}
}

const addItem = async () => {
	if (!profileId.value) return
	const built = buildPayload()
	if (built.err) {
		uni.showToast({ title: built.err, icon: 'none' })
		return
	}
	submitting.value = true
	try {
		if (editingId.value) {
			await updateMiniHealthData({
				dataId: editingId.value,
				...built.payload
			})
			uni.showToast({ title: '已保存', icon: 'success' })
			cancelEdit()
		} else {
			await addMiniHealthData(built.payload)
			uni.showToast({ title: '已新增', icon: 'success' })
			newItem.weight = ''
			newItem.bp = ''
			newItem.date = todayStr()
		}
		await reloadList()
	} catch (e) {
		uni.showToast({ title: (e && e.msg) || '操作失败', icon: 'none' })
	} finally {
		submitting.value = false
	}
}

const removeItem = (item) => {
	if (!item.dataId || !profileId.value) return
	uni.showModal({
		title: '删除确认',
		content: `确定删除 ${item.recordDate} 的记录？`,
		success: async (res) => {
			if (!res.confirm) return
			try {
				await deleteMiniHealthData(item.dataId, profileId.value)
				uni.showToast({ title: '已删除', icon: 'none' })
				if (editingId.value === item.dataId) cancelEdit()
				await reloadList()
			} catch (e) {
				uni.showToast({ title: (e && e.msg) || '删除失败', icon: 'none' })
			}
		}
	})
}

const shareReport = () => {
	const t = chartText.value
	uni.setClipboardData({
		data: t,
		success: () => uni.showToast({ title: '已复制', icon: 'none' })
	})
}
</script>

<style>
.page { padding: 24rpx; min-height: 100vh; background: #f7f8fa; padding-bottom: 48rpx; }
.card { background: #fff; border-radius: 16rpx; padding: 24rpx; }
.mt { margin-top: 18rpx; }
.row { display: flex; justify-content: space-between; align-items: center; }
.title { font-size: 32rpx; font-weight: 600; color: #111827; }
.sub { display: block; font-size: 24rpx; color: #6b7280; margin-top: 8rpx; margin-bottom: 4rpx; }
.muted { color: #9ca3af; font-size: 28rpx; }
.empty { color: #9ca3af; font-size: 26rpx; margin-top: 16rpx; text-align: center; }
.input { height: 82rpx; border: 1rpx solid #e5e7eb; border-radius: 12rpx; padding: 0 20rpx; margin-top: 12rpx; box-sizing: border-box; background: #fff; }
.btn { margin-top: 14rpx; font-size: 28rpx; }
.primary { background: #2f9bff; color: #fff; }
.chart { margin-top: 12rpx; background: #eff6ff; color: #1d4ed8; border-radius: 12rpx; padding: 16rpx; font-size: 24rpx; line-height: 1.5; }
.list-item { margin-top: 12rpx; border: 1rpx solid #e5e7eb; border-radius: 12rpx; padding: 14rpx; display: flex; justify-content: space-between; align-items: flex-start; font-size: 24rpx; }
.col { flex: 1; min-width: 0; }
.main-line { color: #111827; }
.remark { display: block; color: #6b7280; margin-top: 6rpx; font-size: 22rpx; }
.actions { display: flex; gap: 16rpx; flex-shrink: 0; margin-left: 12rpx; }
.link { color: #2563eb; font-size: 24rpx; }
.danger { color: #dc2626; font-size: 24rpx; }
</style>
