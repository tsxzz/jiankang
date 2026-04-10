<template>
	<view class="page">
		<view class="card">
			<text class="title">个性化建议</text>
			<input class="input" v-model="keyword" placeholder="搜索标题或摘要关键词" @confirm="loadList" />
			<view class="tabs">
				<view
					v-for="t in tabItems"
					:key="t.value"
					class="tab"
					:class="{ active: activeType === t.value }"
					@click="switchTab(t.value)"
				>{{ t.label }}</view>
			</view>
		</view>

		<view v-if="loading" class="card mt">
			<text class="muted">加载中…</text>
		</view>
		<view v-else-if="!list.length" class="card mt">
			<text class="muted">暂无建议，请稍后在后台配置或更换筛选条件</text>
		</view>

		<view class="card mt item-card" v-for="item in list" :key="item.recId" @click="goDetail(item)">
			<view class="row">
				<text class="tag">{{ item.typeLabel }}</text>
				<text class="fav" @click.stop="toggleFav(item)">{{ isFav(item.recId) ? '★ 已藏' : '☆ 收藏' }}</text>
			</view>
			<text class="item-title">{{ item.recTitle }}</text>
			<text class="item-text">{{ displaySummary(item) }}</text>
			<view class="actions" @click.stop>
				<button class="mini-btn" size="mini" @click="feedback(item, '有用')">有用</button>
				<button class="mini-btn" size="mini" @click="feedback(item, '一般')">一般</button>
				<button class="mini-btn" size="mini" @click="share(item)">分享标题</button>
			</view>
		</view>
	</view>
</template>

<script setup>
import { ref, watch } from 'vue'
import { onShow } from '@dcloudio/uni-app'
import {
	listMiniRecommendation,
	STORAGE_REC_FAV_IDS
} from '../../utils/api.js'

const tabItems = [
	{ label: '全部', value: 'ALL' },
	{ label: '饮食', value: 'DIET' },
	{ label: '运动', value: 'SPORT' },
	{ label: '作息', value: 'REST' }
]

const keyword = ref('')
const activeType = ref('ALL')
const list = ref([])
const loading = ref(false)
const favSet = ref(new Set())

function readFavSet() {
	try {
		const raw = uni.getStorageSync(STORAGE_REC_FAV_IDS)
		const arr = raw ? JSON.parse(raw) : []
		return new Set((Array.isArray(arr) ? arr : []).map(Number).filter((n) => !Number.isNaN(n)))
	} catch (e) {
		return new Set()
	}
}

function saveFavSet(set) {
	uni.setStorageSync(STORAGE_REC_FAV_IDS, JSON.stringify([...set]))
}

const isFav = (id) => favSet.value.has(id)

const toggleFav = (item) => {
	const s = new Set(favSet.value)
	if (s.has(item.recId)) {
		s.delete(item.recId)
	} else {
		s.add(item.recId)
	}
	favSet.value = s
	saveFavSet(s)
	uni.showToast({ title: s.has(item.recId) ? '已收藏' : '已取消', icon: 'none' })
}

const displaySummary = (item) => {
	const t = (item.recSummary || '').trim()
	if (t) return t
	return (item.recContent || '').slice(0, 120) + ((item.recContent || '').length > 120 ? '…' : '')
}

const loadList = async () => {
	loading.value = true
	try {
		list.value = await listMiniRecommendation({
			recType: activeType.value,
			keyword: keyword.value,
			limit: 120
		})
	} catch (e) {
		list.value = []
		uni.showToast({ title: (e && e.msg) || '加载失败', icon: 'none' })
	} finally {
		loading.value = false
	}
}

const switchTab = (v) => {
	activeType.value = v
	loadList()
}

const goDetail = (item) => {
	uni.navigateTo({ url: `/pages/recommendation/detail?id=${item.recId}` })
}

const feedback = (item, r) => {
	uni.showToast({ title: `「${item.recTitle}」：${r}（本地反馈）`, icon: 'none' })
}

const share = (item) => {
	const t = item.recTitle || '健康建议'
	uni.setClipboardData({
		data: t,
		success: () => uni.showToast({ title: '标题已复制', icon: 'none' })
	})
}

let debounceTimer = null
watch(
	() => keyword.value,
	() => {
		clearTimeout(debounceTimer)
		debounceTimer = setTimeout(() => {
			loadList()
		}, 450)
	}
)

onShow(() => {
	favSet.value = readFavSet()
	loadList()
})
</script>

<style>
.page { padding: 24rpx; min-height: 100vh; background: #f7f8fa; padding-bottom: 40rpx; }
.card { background: #fff; border-radius: 16rpx; padding: 24rpx; }
.mt { margin-top: 18rpx; }
.item-card { cursor: pointer; }
.title { font-size: 32rpx; font-weight: 600; color: #111827; }
.input { height: 82rpx; border: 1rpx solid #e5e7eb; border-radius: 12rpx; padding: 0 20rpx; margin-top: 14rpx; box-sizing: border-box; background: #fff; }
.tabs { display: flex; gap: 10rpx; margin-top: 14rpx; flex-wrap: wrap; }
.tab { padding: 8rpx 18rpx; border-radius: 999rpx; background: #eef2ff; color: #374151; font-size: 24rpx; }
.active { background: #2f9bff; color: #fff; }
.muted { color: #9ca3af; font-size: 26rpx; }
.row { display: flex; justify-content: space-between; align-items: center; }
.tag { font-size: 22rpx; color: #0369a1; background: #e0f2fe; padding: 4rpx 12rpx; border-radius: 8rpx; }
.fav { font-size: 24rpx; color: #2563eb; }
.item-title { display: block; font-size: 28rpx; color: #111827; font-weight: 600; margin-top: 12rpx; }
.item-text { display: block; margin-top: 10rpx; color: #4b5563; font-size: 24rpx; line-height: 1.5; }
.actions { margin-top: 12rpx; display: flex; gap: 12rpx; flex-wrap: wrap; }
.mini-btn { font-size: 24rpx; }
</style>
