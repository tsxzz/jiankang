<template>
	<view class="page">
		<view v-if="loadingBoot" class="card">
			<text class="muted">加载中…</text>
		</view>
		<template v-else>
			<view class="card">
				<text class="title">健康评估</text>
				<text class="desc">依据后台配置的评估方法，结合您在「健康数据」中的记录自动分析；结果仅供参考。</text>
				<text class="sub">档案编号 {{ profileId || '—' }}</text>

				<view v-if="methods.length" class="method-list">
					<text class="section">当前可用评估项</text>
					<view v-for="m in methods" :key="m.methodId" class="method-row">
						<text class="method-name">{{ m.methodName }}</text>
						<text class="method-desc">{{ m.description || m.methodCode }}</text>
					</view>
				</view>
				<text v-else class="muted">后台暂未启用评估方法</text>

				<button class="btn primary" :disabled="running || !profileId || !methods.length" @click="runAssessment">
					{{ running ? '评估中…' : '生成评估报告' }}
				</button>
			</view>

			<view v-if="lastResult" class="card mt">
				<text class="title">本次综合结论</text>
				<view :class="['badge', 'lvl-' + (lastResult.overallLevel || 'ok')]">
					<text class="badge-label">{{ overallLevelText(lastResult.overallLevel) }}</text>
				</view>
				<text class="overall-text">{{ lastResult.overallSummary }}</text>
				<view v-for="(it, idx) in lastResult.items" :key="idx" :class="['item', 'lvl-' + (it.resultLevel || 'ok')]">
					<text class="item-title">{{ it.methodName }}</text>
					<text class="item-sum">{{ it.summary }}</text>
					<text class="item-detail">{{ it.detail }}</text>
				</view>
			</view>

			<view class="card mt">
				<view class="title-row">
					<text class="title">评估历史</text>
					<text class="link" @click="copySummary">复制摘要</text>
				</view>
				<view v-if="!history.length" class="muted">暂无记录，生成报告后将显示</view>
				<view v-for="h in history" :key="h.recordId" class="history">
					<text class="h-time">{{ h.createTime }}</text>
					<text class="h-line">{{ h.methodName }} — {{ h.summary }}</text>
				</view>
			</view>
		</template>
	</view>
</template>

<script setup>
import { ref } from 'vue'
import { onShow } from '@dcloudio/uni-app'
import {
	ensureMiniProfileId,
	listMiniAssessmentMethods,
	runMiniAssessment,
	listMiniAssessmentHistory
} from '../../utils/api.js'

const loadingBoot = ref(true)
const running = ref(false)
const profileId = ref(null)
const methods = ref([])
const lastResult = ref(null)
const history = ref([])

function overallLevelText(lvl) {
	if (lvl === 'risk') return '需重点关注'
	if (lvl === 'warn') return '建议关注'
	return '整体良好'
}

async function loadMethods() {
	try {
		methods.value = await listMiniAssessmentMethods()
	} catch (e) {
		methods.value = []
	}
}

async function loadHistory() {
	if (!profileId.value) return
	try {
		history.value = await listMiniAssessmentHistory(profileId.value, 40)
	} catch (e) {
		history.value = []
	}
}

async function boot() {
	loadingBoot.value = true
	try {
		const id = await ensureMiniProfileId()
		profileId.value = id
		await loadMethods()
		await loadHistory()
	} catch (e) {
		uni.showModal({
			title: '提示',
			content: (e && e.msg) || '无法加载档案，请先检查网络与后端',
			showCancel: false
		})
	} finally {
		loadingBoot.value = false
	}
}

onShow(() => {
	boot()
})

const runAssessment = async () => {
	if (!profileId.value || running.value) return
	running.value = true
	try {
		const data = await runMiniAssessment(profileId.value)
		lastResult.value = data
		uni.showToast({ title: '评估完成', icon: 'success' })
		await loadHistory()
	} catch (e) {
		uni.showToast({ title: (e && e.msg) || '评估失败', icon: 'none' })
	} finally {
		running.value = false
	}
}

const copySummary = () => {
	if (!lastResult.value) {
		uni.showToast({ title: '暂无本次报告', icon: 'none' })
		return
	}
	const lines = [lastResult.value.overallSummary || '']
	;(lastResult.value.items || []).forEach((it) => {
		lines.push(`${it.methodName}: ${it.summary}`)
	})
	uni.setClipboardData({
		data: lines.join('\n'),
		success: () => uni.showToast({ title: '已复制', icon: 'none' })
	})
}
</script>

<style>
.page { padding: 24rpx; min-height: 100vh; background: #f7f8fa; padding-bottom: 48rpx; }
.card { background: #fff; border-radius: 16rpx; padding: 24rpx; }
.mt { margin-top: 18rpx; }
.title { font-size: 32rpx; font-weight: 600; color: #111827; }
.desc { display: block; margin-top: 10rpx; font-size: 25rpx; color: #6b7280; line-height: 1.5; }
.sub { display: block; margin-top: 8rpx; font-size: 24rpx; color: #9ca3af; }
.muted { color: #9ca3af; font-size: 26rpx; }
.section { font-size: 26rpx; font-weight: 600; color: #374151; display: block; margin-top: 16rpx; }
.method-list { margin-top: 8rpx; }
.method-row { border: 1rpx solid #e5e7eb; border-radius: 12rpx; padding: 14rpx 16rpx; margin-top: 12rpx; }
.method-name { font-size: 28rpx; color: #111827; font-weight: 600; display: block; }
.method-desc { font-size: 24rpx; color: #6b7280; margin-top: 6rpx; display: block; line-height: 1.45; }
.btn { margin-top: 20rpx; background: #2f9bff; color: #fff; font-size: 28rpx; }
.badge { margin-top: 14rpx; padding: 12rpx 16rpx; border-radius: 12rpx; display: inline-block; }
.badge-label { font-size: 28rpx; font-weight: 600; }
.lvl-ok { background: #ecfdf5; color: #047857; }
.lvl-warn { background: #fffbeb; color: #b45309; }
.lvl-risk { background: #fef2f2; color: #b91c1c; }
.overall-text { display: block; margin-top: 14rpx; font-size: 26rpx; color: #374151; line-height: 1.5; }
.item { margin-top: 16rpx; padding: 14rpx; border-radius: 12rpx; border: 1rpx solid #e5e7eb; }
.item.lvl-ok { border-color: #a7f3d0; background: #f0fdf4; }
.item.lvl-warn { border-color: #fcd34d; background: #fffbeb; }
.item.lvl-risk { border-color: #fca5a5; background: #fef2f2; }
.item-title { font-size: 28rpx; font-weight: 600; color: #111827; display: block; }
.item-sum { font-size: 26rpx; color: #1d4ed8; margin-top: 8rpx; display: block; }
.item-detail { font-size: 24rpx; color: #4b5563; margin-top: 8rpx; display: block; line-height: 1.5; }
.title-row { display: flex; justify-content: space-between; align-items: center; }
.link { color: #2563eb; font-size: 24rpx; }
.history { margin-top: 12rpx; border: 1rpx solid #e5e7eb; border-radius: 12rpx; padding: 12rpx 14rpx; }
.h-time { font-size: 22rpx; color: #9ca3af; display: block; }
.h-line { font-size: 24rpx; color: #374151; margin-top: 6rpx; display: block; line-height: 1.45; }
</style>
