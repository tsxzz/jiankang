<template>
	<view class="page">
		<view class="card">
			<text class="title">用户认证</text>
			<text class="desc">支持微信授权登录和手机号登录，注册后可维护个人信息与密码</text>
			<view class="tabs">
				<view class="tab" :class="{ active: loginType === 'wechat' }" @click="loginType = 'wechat'">微信授权</view>
				<view class="tab" :class="{ active: loginType === 'mobile' }" @click="loginType = 'mobile'">手机号</view>
			</view>
			<view v-if="loginType === 'mobile'" class="form">
				<input class="input" v-model="mobile" placeholder="请输入手机号" />
				<input class="input" password v-model="password" placeholder="请输入密码" />
			</view>
			<button class="btn primary" @click="submit">{{ loginType === 'wechat' ? '微信一键登录' : '手机号登录/注册' }}</button>
		</view>
	</view>
</template>

<script setup>
import { ref } from 'vue'

const loginType = ref('wechat')
const mobile = ref('')
const password = ref('')

const submit = () => {
	const msg = loginType.value === 'wechat' ? '模拟微信授权成功' : '模拟手机号登录成功'
	uni.showToast({ title: msg, icon: 'none' })
}
</script>

<style>
.page { padding: 24rpx; min-height: 100vh; background: #f7f8fa; }
.card { background: #fff; border-radius: 16rpx; padding: 24rpx; }
.title { font-size: 36rpx; font-weight: 600; color: #111827; }
.desc { display: block; margin-top: 12rpx; color: #6b7280; font-size: 26rpx; line-height: 1.5; }
.tabs { margin-top: 18rpx; display: flex; gap: 12rpx; }
.tab { flex: 1; text-align: center; padding: 14rpx 0; border-radius: 12rpx; background: #eef2ff; color: #374151; }
.active { background: #2f9bff; color: #fff; }
.form { margin-top: 16rpx; }
.input { height: 82rpx; border: 1rpx solid #e5e7eb; border-radius: 12rpx; padding: 0 20rpx; margin-bottom: 14rpx; background: #fff; }
.btn { margin-top: 10rpx; font-size: 28rpx; }
.primary { background: #2f9bff; color: #fff; }
</style>
