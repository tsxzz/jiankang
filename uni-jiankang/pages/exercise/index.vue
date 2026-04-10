<template>
	<view class="page">
		<view class="hero">
			<view class="hero-inner">
				<text class="hero-title">运动打卡</text>
				<text class="hero-sub">选项目 · 记时长 · 周统计一目了然</text>
				<view class="stats-row">
					<view class="stat-pill">
						<text class="stat-val">{{ stats.weekMinutes }}</text>
						<text class="stat-lbl">本周分钟</text>
					</view>
					<view class="stat-pill">
						<text class="stat-val">{{ stats.monthMinutes }}</text>
						<text class="stat-lbl">本月分钟</text>
					</view>
					<view class="stat-pill accent">
						<text class="stat-val">{{ formatKcal(stats.weekKcalEstimated) }}</text>
						<text class="stat-lbl">本周千卡估</text>
					</view>
					<view class="stat-pill">
						<text class="stat-val">{{ stats.logCount7d }}</text>
						<text class="stat-lbl">近7天条数</text>
					</view>
				</view>
			</view>
		</view>

		<view v-if="booting" class="card load-card">
			<text class="muted">加载运动库与记录…</text>
		</view>
		<template v-else>
			<view class="search-wrap">
				<text class="search-icon">🔍</text>
				<input class="search-input" v-model="keyword" placeholder="搜索运动名称" confirm-type="search" />
			</view>

			<scroll-view class="tabs-scroll" scroll-x enable-flex>
				<view
					v-for="t in tabList"
					:key="t.key"
					:class="['tab-chip', activeCat === t.key ? 'tab-on' : '']"
					@click="activeCat = t.key"
				>
					<text>{{ t.label }}</text>
				</view>
			</scroll-view>

			<view class="section-head">
				<text class="section-title">选择项目</text>
				<text class="section-hint">{{ filteredCatalog.length }} 项</text>
			</view>
			<view v-if="!filteredCatalog.length" class="empty-block">
				<text class="empty-text">该分类下暂无项目，试试「全部」或联系管理员上架</text>
			</view>
			<view class="grid">
				<view
					v-for="ex in filteredCatalog"
					:key="ex.exerciseId"
					class="ex-card"
					:style="{ borderLeftColor: catColor(ex.category) }"
					@click="openLog(ex)"
				>
					<view class="ex-top">
						<text class="ex-emoji">{{ ex.iconTag }}</text>
						<view class="ex-meta">
							<text class="ex-name">{{ ex.exerciseName }}</text>
							<text class="ex-tag">{{ catLabel(ex.category) }} · {{ ex.defaultMin }} 分钟参考</text>
						</view>
					</view>
					<text class="ex-kcal">约 {{ formatKpm(ex.kcalPerMin) }} 千卡/分</text>
				</view>
			</view>

			<view class="section-head mt-section">
				<text class="section-title">最近记录</text>
				<text class="section-hint">点击右侧删除</text>
			</view>
			<view v-if="!logs.length" class="empty-block soft">
				<text class="empty-text">还没有打卡，点上方卡片快速记录</text>
			</view>
			<view v-else class="timeline">
				<view v-for="log in logs" :key="log.logId" class="tl-row">
					<view class="tl-dot" />
					<view class="tl-card">
						<view class="tl-head">
							<text class="tl-icon">{{ log.iconTag || '📝' }}</text>
							<view class="tl-main">
								<text class="tl-title">{{ log.exerciseName || '运动' }}</text>
								<text class="tl-sub">{{ log.logDate }} · {{ log.durationMin }} 分钟 · 估 {{ formatKcal(log.kcalEstimated) }} 千卡</text>
							</view>
							<text class="tl-del" @click="confirmRemove(log)">删除</text>
						</view>
						<text v-if="log.note" class="tl-note">{{ log.note }}</text>
					</view>
				</view>
			</view>

			<view class="tips-card">
				<text class="tips-title">温馨提示</text>
				<text class="tips-body">运动前热身、运动后拉伸；有慢病或关节不适请咨询医生。消耗量为估算值，因人而异。</text>
			</view>
		</template>

		<view v-if="sheet.show" class="mask" @click="closeSheet" />
		<view v-if="sheet.show" class="sheet">
			<view class="sheet-handle" />
			<text class="sheet-title">记录「{{ sheet.exercise ? sheet.exercise.exerciseName : '' }}」</text>
			<view class="field">
				<text class="field-lbl">运动日期</text>
				<picker mode="date" :value="sheet.logDate" @change="onDateChange">
					<view class="field-picker">{{ sheet.logDate }}</view>
				</picker>
			</view>
			<view class="field">
				<text class="field-lbl">时长（分钟）</text>
				<slider
					:value="sheet.durationMin"
					min="5"
					max="120"
					step="5"
					activeColor="#6366f1"
					block-size="20"
					show-value
					@change="onDurChange"
				/>
			</view>
			<input class="sheet-note" v-model="sheet.note" placeholder="备注（可选）" />
			<button class="sheet-btn" :disabled="sheetSubmitting" @click="submitSheet">保存打卡</button>
		</view>
	</view>
</template>

<script setup>
import { computed, reactive, ref } from 'vue'
import { onShow } from '@dcloudio/uni-app'
import {
	ensureMiniProfileId,
	listMiniExerciseCatalog,
	listMiniExerciseLogs,
	getMiniExerciseStats,
	addMiniExerciseLog,
	deleteMiniExerciseLog
} from '../../utils/api.js'

const tabList = [
	{ key: 'ALL', label: '全部' },
	{ key: 'AEROBIC', label: '有氧' },
	{ key: 'STRENGTH', label: '力量' },
	{ key: 'FLEX', label: '柔韧' },
	{ key: 'BALL', label: '球类' },
	{ key: 'LEISURE', label: '休闲' }
]

const catLabels = {
	AEROBIC: '有氧',
	STRENGTH: '力量',
	FLEX: '柔韧',
	BALL: '球类',
	LEISURE: '休闲'
}

const catColors = {
	AEROBIC: '#6366f1',
	STRENGTH: '#f97316',
	FLEX: '#14b8a6',
	BALL: '#eab308',
	LEISURE: '#a855f7'
}

function todayStr() {
	const d = new Date()
	const m = d.getMonth() + 1
	const day = d.getDate()
	const p = (n) => (n < 10 ? '0' + n : '' + n)
	return `${d.getFullYear()}-${p(m)}-${p(day)}`
}

function catLabel(c) {
	return catLabels[c] || c || '其他'
}

function catColor(c) {
	return catColors[c] || '#94a3b8'
}

function formatKpm(n) {
	if (n == null || Number.isNaN(Number(n))) return '—'
	return Number(n).toFixed(2)
}

function formatKcal(n) {
	if (n == null || n === '') return '—'
	const x = Number(n)
	if (Number.isNaN(x)) return '—'
	return x.toFixed(1)
}

const booting = ref(true)
const profileId = ref(null)
const catalog = ref([])
const logs = ref([])
const activeCat = ref('ALL')
const keyword = ref('')
const stats = reactive({
	weekMinutes: 0,
	monthMinutes: 0,
	weekKcalEstimated: 0,
	logCount7d: 0
})

const sheet = reactive({
	show: false,
	exercise: null,
	logDate: todayStr(),
	durationMin: 30,
	note: ''
})
const sheetSubmitting = ref(false)

const filteredCatalog = computed(() => {
	let list = catalog.value
	if (activeCat.value !== 'ALL') {
		list = list.filter((x) => x.category === activeCat.value)
	}
	const k = keyword.value.trim().toLowerCase()
	if (k) {
		list = list.filter((x) => x.exerciseName.toLowerCase().includes(k))
	}
	return list
})

async function reload() {
	const pid = await ensureMiniProfileId()
	profileId.value = pid
	const [cat, lg, st] = await Promise.all([
		listMiniExerciseCatalog('ALL', 280),
		listMiniExerciseLogs(pid, 80),
		getMiniExerciseStats(pid)
	])
	catalog.value = cat
	logs.value = lg
	stats.weekMinutes = st.weekMinutes
	stats.monthMinutes = st.monthMinutes
	stats.weekKcalEstimated = st.weekKcalEstimated
	stats.logCount7d = st.logCount7d
}

onShow(async () => {
	booting.value = true
	try {
		await reload()
	} catch (e) {
		const msg = (e && e.msg) || '加载失败，请检查网络与后端'
		uni.showToast({ title: msg, icon: 'none' })
	} finally {
		booting.value = false
	}
})

function openLog(ex) {
	sheet.exercise = ex
	sheet.logDate = todayStr()
	sheet.durationMin = ex.defaultMin && ex.defaultMin > 0 ? ex.defaultMin : 30
	sheet.note = ''
	sheet.show = true
}

function closeSheet() {
	sheet.show = false
}

function onDateChange(e) {
	sheet.logDate = e.detail.value || todayStr()
}

function onDurChange(e) {
	sheet.durationMin = Number(e.detail.value) || 30
}

async function submitSheet() {
	const ex = sheet.exercise
	if (!ex || !profileId.value) return
	sheetSubmitting.value = true
	try {
		await addMiniExerciseLog({
			profileId: profileId.value,
			exerciseId: ex.exerciseId,
			logDate: sheet.logDate,
			durationMin: sheet.durationMin,
			note: sheet.note.trim() || undefined
		})
		uni.showToast({ title: '已记录', icon: 'success' })
		sheet.show = false
		await reload()
	} catch (err) {
		uni.showToast({ title: (err && err.msg) || '保存失败', icon: 'none' })
	} finally {
		sheetSubmitting.value = false
	}
}

function confirmRemove(log) {
	uni.showModal({
		title: '删除记录',
		content: '确定删除这条运动打卡吗？',
		success: async (res) => {
			if (!res.confirm || !profileId.value) return
			try {
				await deleteMiniExerciseLog(log.logId, profileId.value)
				uni.showToast({ title: '已删除', icon: 'none' })
				await reload()
			} catch (e) {
				uni.showToast({ title: (e && e.msg) || '删除失败', icon: 'none' })
			}
		}
	})
}
</script>

<style scoped>
.page {
	min-height: 100vh;
	padding-bottom: 48rpx;
	background: linear-gradient(180deg, #e0e7ff 0%, #f8fafc 38%, #f1f5f9 100%);
}

.hero {
	padding: 28rpx 24rpx 8rpx;
}
.hero-inner {
	border-radius: 28rpx;
	padding: 36rpx 28rpx 28rpx;
	background: linear-gradient(135deg, #4f46e5 0%, #7c3aed 48%, #a855f7 100%);
	box-shadow: 0 20rpx 50rpx rgba(79, 70, 229, 0.35);
}
.hero-title {
	display: block;
	font-size: 44rpx;
	font-weight: 700;
	color: #fff;
	letter-spacing: 2rpx;
}
.hero-sub {
	display: block;
	margin-top: 12rpx;
	font-size: 26rpx;
	color: rgba(255, 255, 255, 0.88);
}
.stats-row {
	display: flex;
	flex-wrap: wrap;
	gap: 16rpx;
	margin-top: 28rpx;
}
.stat-pill {
	flex: 1;
	min-width: 140rpx;
	background: rgba(255, 255, 255, 0.18);
	border-radius: 20rpx;
	padding: 18rpx 12rpx;
	align-items: center;
}
.stat-pill.accent {
	background: rgba(255, 255, 255, 0.28);
}
.stat-val {
	display: block;
	font-size: 34rpx;
	font-weight: 700;
	color: #fff;
	text-align: center;
}
.stat-lbl {
	display: block;
	margin-top: 6rpx;
	font-size: 22rpx;
	color: rgba(255, 255, 255, 0.85);
	text-align: center;
}

.load-card {
	margin: 20rpx 24rpx 0;
}
.muted {
	color: #64748b;
	font-size: 28rpx;
}

.search-wrap {
	margin: 24rpx 24rpx 0;
	display: flex;
	align-items: center;
	background: #fff;
	border-radius: 999rpx;
	padding: 0 28rpx;
	box-shadow: 0 8rpx 28rpx rgba(15, 23, 42, 0.06);
}
.search-icon {
	font-size: 28rpx;
	margin-right: 12rpx;
}
.search-input {
	flex: 1;
	height: 88rpx;
	font-size: 28rpx;
}

.tabs-scroll {
	white-space: nowrap;
	margin: 22rpx 0 8rpx;
	padding: 0 16rpx;
}
.tab-chip {
	display: inline-flex;
	padding: 14rpx 28rpx;
	margin: 0 8rpx;
	border-radius: 999rpx;
	background: #fff;
	font-size: 26rpx;
	color: #475569;
	box-shadow: 0 4rpx 16rpx rgba(15, 23, 42, 0.05);
}
.tab-on {
	background: linear-gradient(90deg, #6366f1, #8b5cf6);
	color: #fff;
	font-weight: 600;
}

.section-head {
	display: flex;
	align-items: baseline;
	justify-content: space-between;
	padding: 24rpx 28rpx 12rpx;
}
.section-title {
	font-size: 32rpx;
	font-weight: 700;
	color: #0f172a;
}
.section-hint {
	font-size: 24rpx;
	color: #64748b;
}
.mt-section {
	margin-top: 8rpx;
}

.grid {
	display: flex;
	flex-wrap: wrap;
	gap: 20rpx;
	padding: 0 20rpx;
}
.ex-card {
	width: calc(50% - 10rpx);
	box-sizing: border-box;
	background: #fff;
	border-radius: 22rpx;
	padding: 22rpx;
	border-left: 8rpx solid #6366f1;
	box-shadow: 0 10rpx 32rpx rgba(15, 23, 42, 0.07);
}
.ex-top {
	display: flex;
	align-items: flex-start;
	gap: 14rpx;
}
.ex-emoji {
	font-size: 44rpx;
	line-height: 1;
}
.ex-meta {
	flex: 1;
	min-width: 0;
}
.ex-name {
	display: block;
	font-size: 28rpx;
	font-weight: 600;
	color: #0f172a;
}
.ex-tag {
	display: block;
	margin-top: 8rpx;
	font-size: 22rpx;
	color: #64748b;
}
.ex-kcal {
	display: block;
	margin-top: 14rpx;
	font-size: 22rpx;
	color: #6366f1;
	font-weight: 500;
}

.empty-block {
	margin: 16rpx 28rpx;
	padding: 40rpx;
	background: rgba(255, 255, 255, 0.65);
	border-radius: 20rpx;
	text-align: center;
}
.empty-block.soft {
	background: rgba(255, 255, 255, 0.5);
}
.empty-text {
	font-size: 26rpx;
	color: #64748b;
	line-height: 1.5;
}

.timeline {
	padding: 0 20rpx 12rpx;
}
.tl-row {
	display: flex;
	margin-bottom: 8rpx;
}
.tl-dot {
	width: 16rpx;
	margin-top: 28rpx;
	margin-right: 8rpx;
}
.tl-dot::before {
	content: '';
	display: block;
	width: 16rpx;
	height: 16rpx;
	border-radius: 50%;
	background: #a5b4fc;
	box-shadow: 0 0 0 6rpx rgba(99, 102, 241, 0.2);
}
.tl-card {
	flex: 1;
	background: #fff;
	border-radius: 20rpx;
	padding: 20rpx 22rpx;
	margin-bottom: 16rpx;
	box-shadow: 0 8rpx 24rpx rgba(15, 23, 42, 0.06);
}
.tl-head {
	display: flex;
	align-items: flex-start;
	gap: 14rpx;
}
.tl-icon {
	font-size: 36rpx;
}
.tl-main {
	flex: 1;
	min-width: 0;
}
.tl-title {
	display: block;
	font-size: 28rpx;
	font-weight: 600;
	color: #0f172a;
}
.tl-sub {
	display: block;
	margin-top: 8rpx;
	font-size: 24rpx;
	color: #64748b;
}
.tl-del {
	font-size: 24rpx;
	color: #ef4444;
	padding: 8rpx 0 8rpx 16rpx;
}
.tl-note {
	display: block;
	margin-top: 12rpx;
	padding-top: 12rpx;
	border-top: 1rpx solid #f1f5f9;
	font-size: 24rpx;
	color: #475569;
}

.tips-card {
	margin: 20rpx 24rpx 0;
	padding: 28rpx;
	background: rgba(255, 255, 255, 0.85);
	border-radius: 22rpx;
	border: 1rpx solid rgba(99, 102, 241, 0.15);
}
.tips-title {
	display: block;
	font-size: 28rpx;
	font-weight: 600;
	color: #4338ca;
	margin-bottom: 12rpx;
}
.tips-body {
	font-size: 24rpx;
	color: #475569;
	line-height: 1.65;
}

.mask {
	position: fixed;
	left: 0;
	right: 0;
	top: 0;
	bottom: 0;
	background: rgba(15, 23, 42, 0.45);
	z-index: 100;
}
.sheet {
	position: fixed;
	left: 0;
	right: 0;
	bottom: 0;
	z-index: 101;
	background: #fff;
	border-radius: 28rpx 28rpx 0 0;
	padding: 20rpx 32rpx calc(28rpx + env(safe-area-inset-bottom));
	box-shadow: 0 -12rpx 48rpx rgba(15, 23, 42, 0.12);
}
.sheet-handle {
	width: 80rpx;
	height: 8rpx;
	background: #e2e8f0;
	border-radius: 8rpx;
	margin: 8rpx auto 20rpx;
}
.sheet-title {
	display: block;
	font-size: 32rpx;
	font-weight: 700;
	color: #0f172a;
	margin-bottom: 24rpx;
}
.field {
	margin-bottom: 24rpx;
}
.field-lbl {
	display: block;
	font-size: 24rpx;
	color: #64748b;
	margin-bottom: 10rpx;
}
.field-picker {
	background: #f1f5f9;
	border-radius: 16rpx;
	padding: 22rpx 24rpx;
	font-size: 28rpx;
	color: #0f172a;
}
.sheet-note {
	width: 100%;
	box-sizing: border-box;
	margin-top: 8rpx;
	margin-bottom: 20rpx;
	padding: 22rpx 24rpx;
	background: #f8fafc;
	border-radius: 16rpx;
	font-size: 28rpx;
	border: 1rpx solid #e2e8f0;
}
.sheet-btn {
	background: linear-gradient(90deg, #4f46e5, #7c3aed);
	color: #fff;
	font-size: 30rpx;
	font-weight: 600;
	border-radius: 999rpx;
	border: none;
	padding: 22rpx;
}
.sheet-btn[disabled] {
	opacity: 0.6;
}

.card {
	background: #fff;
	border-radius: 16rpx;
	padding: 24rpx;
}
</style>
