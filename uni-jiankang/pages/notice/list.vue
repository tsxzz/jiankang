<template>
	<view class="page">
		<view v-if="loading" class="state">加载中...</view>
		<view v-else-if="!list.length" class="state">暂无公告</view>
		<view v-else class="list">
			<view
				class="item card"
				v-for="row in list"
				:key="String(row.noticeId)"
				@tap="goDetail(row.noticeId)"
			>
				<text class="item-title">{{ row.noticeTitle }}</text>
				<text class="item-summary">{{ row.noticeSummary || row.text || '点击查看详情' }}</text>
				<text class="item-time" v-if="row.createTime">{{ row.createTime }}</text>
			</view>
		</view>
	</view>
</template>

<script setup>
import { ref } from 'vue'
import { onLoad } from '@dcloudio/uni-app'
import { getNoticeList } from '../../utils/api.js'

const loading = ref(true)
const list = ref([])

const load = async () => {
	loading.value = true
	try {
		const rows = await getNoticeList(100)
		list.value = rows
	} catch (e) {
		uni.showToast({ title: '加载失败，请检查网络与接口', icon: 'none' })
		list.value = []
	} finally {
		loading.value = false
	}
}

const goDetail = (id) => {
	uni.navigateTo({
		url: `/pages/notice/detail?id=${id}`,
		fail: () => uni.showToast({ title: '无法打开详情', icon: 'none' })
	})
}

onLoad(() => {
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
	padding: 24rpx;
	margin-bottom: 18rpx;
	box-shadow: 0 8rpx 24rpx rgba(15, 23, 42, 0.06);
}
.item-title {
	display: block;
	font-size: 30rpx;
	font-weight: 700;
	color: #0f172a;
	line-height: 1.4;
}
.item-summary {
	display: block;
	margin-top: 12rpx;
	font-size: 24rpx;
	color: #64748b;
	line-height: 1.5;
}
.item-time {
	display: block;
	margin-top: 14rpx;
	font-size: 22rpx;
	color: #94a3b8;
}
</style>
