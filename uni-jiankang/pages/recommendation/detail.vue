<template>
	<view class="page">
		<view v-if="loading" class="state">加载中...</view>
		<view v-else-if="!detail" class="state">建议不存在或已下架</view>
		<view v-else class="card">
			<text class="type-tag">{{ detail.typeLabel }}</text>
			<text class="title">{{ detail.recTitle }}</text>
			<view class="block" v-if="detail.recSummary">
				<text class="label">摘要</text>
				<text class="summary">{{ detail.recSummary }}</text>
			</view>
			<view class="block">
				<text class="label">正文</text>
				<text class="content">{{ detail.recContent || '暂无正文' }}</text>
			</view>
		</view>
	</view>
</template>

<script setup>
import { ref } from 'vue'
import { onLoad } from '@dcloudio/uni-app'
import { getMiniRecommendationDetail, RECOMMEND_TYPE_LABEL } from '../../utils/api.js'

const loading = ref(true)
const detail = ref(null)

let recId = ''

const load = async () => {
	if (!recId) {
		loading.value = false
		return
	}
	loading.value = true
	try {
		const d = await getMiniRecommendationDetail(Number(recId))
		const tp = String(d.recType || 'GENERAL').toUpperCase()
		detail.value = {
			...d,
			typeLabel: RECOMMEND_TYPE_LABEL[tp] || '综合'
		}
	} catch (e) {
		detail.value = null
		uni.showToast({ title: (e && e.msg) || '加载失败', icon: 'none' })
	} finally {
		loading.value = false
	}
}

onLoad((q) => {
	recId = q.id || q.recId || ''
	if (recId) {
		uni.setNavigationBarTitle({ title: '建议详情' })
	}
	load()
})
</script>

<style>
.page { min-height: 100vh; background: #f7f8fa; padding: 24rpx; box-sizing: border-box; }
.state { text-align: center; color: #64748b; font-size: 28rpx; padding: 80rpx 0; }
.card { background: #fff; border-radius: 16rpx; padding: 28rpx; }
.type-tag { display: inline-block; font-size: 22rpx; color: #0369a1; background: #e0f2fe; padding: 6rpx 14rpx; border-radius: 8rpx; margin-bottom: 12rpx; }
.title { display: block; font-size: 34rpx; font-weight: 700; color: #0f172a; line-height: 1.35; }
.block { margin-top: 20rpx; }
.label { display: block; font-size: 24rpx; color: #64748b; margin-bottom: 8rpx; }
.summary { font-size: 26rpx; color: #334155; line-height: 1.55; }
.content { font-size: 26rpx; color: #1e293b; line-height: 1.65; white-space: pre-wrap; }
</style>
