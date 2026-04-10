<template>
	<view class="page">
		<view v-if="loading" class="state">加载中...</view>
		<view v-else-if="!detail" class="state">公告不存在或已下架</view>
		<view v-else class="card">
			<text class="title">{{ detail.noticeTitle }}</text>
			<view class="meta" v-if="detail.createTime">
				<text class="meta-text">发布时间：{{ detail.createTime }}</text>
			</view>
			<view class="block" v-if="detail.noticeSummary">
				<text class="label">摘要</text>
				<text class="summary">{{ detail.noticeSummary }}</text>
			</view>
			<view class="block">
				<text class="label">正文</text>
				<text class="content">{{ detail.noticeContent || '暂无正文' }}</text>
			</view>
		</view>
	</view>
</template>

<script setup>
import { ref } from 'vue'
import { onLoad } from '@dcloudio/uni-app'
import { getNoticeDetail } from '../../utils/api.js'

const loading = ref(true)
const detail = ref(null)

let noticeId = ''

const load = async () => {
	if (!noticeId) {
		loading.value = false
		return
	}
	loading.value = true
	try {
		detail.value = await getNoticeDetail(noticeId)
	} catch (e) {
		detail.value = null
		uni.showToast({ title: (e && e.msg) || '加载失败', icon: 'none' })
	} finally {
		loading.value = false
	}
}

onLoad((q) => {
	noticeId = q.id || q.noticeId || ''
	if (noticeId) {
		uni.setNavigationBarTitle({ title: '公告详情' })
	}
	load()
})
</script>

<style>
.page {
	min-height: 100vh;
	background: #f7f8fa;
	padding: 24rpx;
	box-sizing: border-box;
}
.state {
	text-align: center;
	color: #64748b;
	font-size: 28rpx;
	padding: 80rpx 0;
}
.card {
	background: #fff;
	border-radius: 16rpx;
	padding: 28rpx;
	box-shadow: 0 8rpx 24rpx rgba(15, 23, 42, 0.06);
}
.title {
	display: block;
	font-size: 36rpx;
	font-weight: 800;
	color: #0f172a;
	line-height: 1.35;
}
.meta {
	margin-top: 16rpx;
	padding-bottom: 20rpx;
	border-bottom: 1rpx solid #e2e8f0;
}
.meta-text {
	font-size: 24rpx;
	color: #94a3b8;
}
.block {
	margin-top: 24rpx;
}
.label {
	display: block;
	font-size: 24rpx;
	font-weight: 600;
	color: #475569;
	margin-bottom: 10rpx;
}
.summary {
	display: block;
	font-size: 26rpx;
	color: #334155;
	line-height: 1.6;
}
.content {
	display: block;
	font-size: 28rpx;
	color: #1e293b;
	line-height: 1.75;
	white-space: pre-wrap;
	word-break: break-word;
}
</style>
