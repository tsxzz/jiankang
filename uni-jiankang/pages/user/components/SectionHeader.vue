<template>
	<view class="wrap">
		<text class="title">{{ title }}</text>
		<text class="desc" v-if="desc">{{ desc }}</text>
	</view>
</template>

<script setup>
defineProps({
	title: { type: String, default: '模块标题' },
	desc: { type: String, default: '' }
})
</script>

<style scoped>
.wrap { margin-bottom: 12rpx; }
.title { font-size: 32rpx; font-weight: 600; color: #111827; }
.desc { display: block; margin-top: 8rpx; font-size: 24rpx; color: #6b7280; }
</style>
