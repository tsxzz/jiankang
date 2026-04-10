<template>
	<view class="page">
		<view v-if="loading" class="state">加载中…</view>
		<view v-else-if="!detail" class="state">文章不存在或已下架</view>
		<view v-else class="card">
			<view class="tag">{{ detail.catLabel }}</view>
			<text class="title">{{ detail.kbTitle }}</text>
			<text v-if="detail.kbSummary" class="summary">{{ detail.kbSummary }}</text>
			<text class="content">{{ detail.kbContent || '暂无正文' }}</text>
			<text class="tip">提示：科普内容不能替代医生面诊，如有不适请及时就医。</text>
		</view>
	</view>
</template>

<script setup>
import { ref } from 'vue'
import { onLoad } from '@dcloudio/uni-app'
import { getMiniConsultKnowledgeDetail } from '../../utils/api.js'

const loading = ref(true)
const detail = ref(null)

onLoad((q) => {
	const id = q.kbId != null ? Number(q.kbId) : NaN
	if (!Number.isFinite(id) || id <= 0) {
		loading.value = false
		return
	}
	getMiniConsultKnowledgeDetail(id)
		.then((d) => {
			detail.value = d
		})
		.catch(() => {
			detail.value = null
		})
		.finally(() => {
			loading.value = false
		})
})
</script>

<style>
.page {
	min-height: 100vh;
	padding: 24rpx;
	background: #f7f8fa;
	box-sizing: border-box;
}
.state {
	padding: 80rpx 24rpx;
	text-align: center;
	color: #6b7280;
	font-size: 28rpx;
}
.card {
	background: #fff;
	border-radius: 20rpx;
	padding: 28rpx;
	box-sizing: border-box;
}
.tag {
	display: inline-block;
	font-size: 22rpx;
	color: #2563eb;
	background: rgba(37, 99, 235, 0.1);
	padding: 6rpx 16rpx;
	border-radius: 999rpx;
	margin-bottom: 16rpx;
}
.title {
	display: block;
	font-size: 36rpx;
	font-weight: 700;
	color: #111827;
	line-height: 1.35;
}
.summary {
	display: block;
	margin-top: 16rpx;
	font-size: 28rpx;
	color: #4b5563;
	line-height: 1.55;
}
.content {
	display: block;
	margin-top: 28rpx;
	font-size: 28rpx;
	color: #374151;
	line-height: 1.75;
	white-space: pre-wrap;
	word-break: break-word;
}
.tip {
	display: block;
	margin-top: 32rpx;
	font-size: 24rpx;
	color: #9ca3af;
	line-height: 1.5;
}
</style>
