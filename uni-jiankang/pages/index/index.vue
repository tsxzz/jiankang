<template>
	<view class="page">
		<view class="bg" />

		<view class="header card">
			<view class="header-top">
				<view>
					<text class="hello">健康医疗系统</text>
					<text class="sub">随时记录健康数据，获取评估报告与个性化建议</text>
				</view>
				<view class="header-actions">
					<button class="mini-btn" @click="go('/pages/auth/login')">登录</button>
					<button class="mini-btn primary" @click="go('/pages/user/profile')">我的</button>
				</view>
			</view>
		</view>

		<view class="card section">
			<view class="section-title">系统亮点</view>
			<swiper
				class="swiper"
				indicator-dots
				autoplay
				circular
				interval="4000"
				:indicator-active-color="'#2f9bff'"
			>
				<swiper-item v-for="b in banners" :key="b.title">
					<view class="banner">
						<image class="banner-image" :src="b.image" mode="aspectFit" />
						<view class="banner-mask" />
						<view class="banner-text">
							<text class="banner-title">{{ b.title }}</text>
							<text class="banner-desc">{{ b.desc }}</text>
						</view>
					</view>
				</swiper-item>
			</swiper>
		</view>

		<view class="row2" :class="{ 'row2-stacked': row2Stacked }">
			<view class="card section row2-card">
				<view class="section-title">系统公告</view>
				<scroll-view class="notice" scroll-y enable-flex :style="{ height: noticeHeight }">
					<view
						class="notice-item"
						v-for="(item, idx) in notices"
						:key="item.noticeId != null ? String(item.noticeId) : 'd' + idx"
						@tap="onNoticeItemTap(item)"
					>
						<view class="dot" />
						<view class="notice-body">
							<text class="notice-text" :class="{ link: item.noticeId != null }">{{ item.text }}</text>
						</view>
					</view>
				</scroll-view>
				<view class="more" @tap.stop="goNoticeList">查看全部</view>
			</view>

			<view class="card section row2-card">
				<view class="section-title">今日健康提示</view>
				<view class="tip">
					<text class="tip-text">{{ todayTip }}</text>
				</view>
				<view class="tip-actions">
					<button size="mini" @click="go('/pages/recommendation/index')">查看建议</button>
					<button size="mini" @click="showToast('提示保存预留')">收藏</button>
				</view>
			</view>
		</view>

		<view class="card section module-section">
			<view class="section-title">用户功能模块</view>
			<view class="module-grid" :class="'cols-' + moduleCols">
				<view class="module" v-for="item in modules" :key="item.path" @click="go(item.path)">
					<view class="icon" :style="{ background: item.iconBg }">
						<text class="icon-text" :style="{ color: item.accent }">{{ item.icon }}</text>
					</view>
					<text class="module-name">{{ item.name }}</text>
					<text class="module-desc">{{ item.desc }}</text>
				</view>
			</view>
		</view>
	</view>
</template>

<script setup>
import { ref } from 'vue'
import { onLoad, onShow, onResize } from '@dcloudio/uni-app'
import { getNoticeList } from '../../utils/api.js'

const tabPages = ['/pages/index/index', '/pages/health/data', '/pages/assessment/index', '/pages/user/profile']

const banners = [
	{
		title: '健康数据同步',
		desc: '手动录入 + 智能设备同步（接口对接后启用）',
		image: '/static/image/1.png'
	},
	{
		title: '自动健康评估',
		desc: '基于指标生成评估报告，支持历史对比',
		image: '/static/image/2.png'
	},
	{
		title: '个性化建议',
		desc: '饮食、运动、作息建议更贴合你的目标',
		image: '/static/image/3.png'
	}
]

const notices = ref([
	{ noticeId: null, text: '系统维护：今晚 23:00-23:30 可能短暂停用' },
	{ noticeId: null, text: '新功能预告：饮食拍照识别与营养分析将逐步开放' },
	{ noticeId: null, text: '安全提醒：请妥善保管账号密码，避免泄露' }
])

const todayTip = ref('坚持规律作息，减少熬夜；饭后适量步行 10-20 分钟更利于血糖稳定。')
const noticeHeight = ref('250rpx')

/** 功能模块列数：真机常报 390～430 宽，原先易误判为 4 列导致右侧被裁切 */
const moduleCols = ref(3)

/** 中间「公告 | 提示」双列：较窄时改纵向堆叠，避免两列 + 子项 margin 撑爆宽度 */
const row2Stacked = ref(false)

function updateModuleCols() {
	try {
		const win = uni.getWindowInfo ? uni.getWindowInfo() : null
		const sys = uni.getSystemInfoSync()
		const w = win ? win.windowWidth : sys.windowWidth
		// ≤360：2 列；360～499：3 列；≥500 才 4 列（平板/大屏）
		if (w <= 360) moduleCols.value = 2
		else if (w < 500) moduleCols.value = 3
		else moduleCols.value = 4
		// 双列公告区：<580 纵向排列更稳（含微信安全区外实际可见宽度偏窄）
		row2Stacked.value = w < 580
	} catch (e) {
		moduleCols.value = 3
		row2Stacked.value = true
	}
}

const modules = [
	{
		name: '注册登录',
		desc: '微信授权/手机号',
		path: '/pages/auth/login',
		accent: '#2f9bff',
		iconBg: 'rgba(47,155,255,0.14)',
		icon: '登'
	},
	{
		name: '个人信息',
		desc: '资料与密码修改',
		path: '/pages/user/profile',
		accent: '#10b981',
		iconBg: 'rgba(16,185,129,0.14)',
		icon: '我'
	},
	{
		name: '健康数据',
		desc: '录入/查询/趋势',
		path: '/pages/health/data',
		accent: '#3b82f6',
		iconBg: 'rgba(59,130,246,0.14)',
		icon: '数'
	},
	{
		name: '健康评估',
		desc: '报告与历史',
		path: '/pages/assessment/index',
		accent: '#8b5cf6',
		iconBg: 'rgba(139,92,246,0.14)',
		icon: '评'
	},
	{
		name: '个性建议',
		desc: '搜索/收藏/反馈',
		path: '/pages/recommendation/index',
		accent: '#f97316',
		iconBg: 'rgba(249,115,22,0.14)',
		icon: '荐'
	},
	{
		name: '运动管理',
		desc: '目标/记录/指导',
		path: '/pages/exercise/index',
		accent: '#06b6d4',
		iconBg: 'rgba(6,182,212,0.14)',
		icon: '动'
	},
	{
		name: '饮食管理',
		desc: '录入/分析/推荐',
		path: '/pages/diet/index',
		accent: '#ef4444',
		iconBg: 'rgba(239,68,68,0.14)',
		icon: '食'
	},
	{
		name: '健康咨询',
		desc: '提问/追问/知识库',
		path: '/pages/consult/index',
		accent: '#111827',
		iconBg: 'rgba(17,24,39,0.12)',
		icon: '问'
	}
]

const go = (url) => {
	// tabBar 页面建议使用 switchTab
	if (tabPages.includes(url)) return uni.switchTab({ url })
	return uni.navigateTo({ url })
}

const showToast = (title) => uni.showToast({ title, icon: 'none' })

const openNoticeDetail = (id) => {
	if (id == null || id === '') return
	uni.navigateTo({
		url: `/pages/notice/detail?id=${id}`,
		fail: () => uni.showToast({ title: '无法打开详情', icon: 'none' })
	})
}

const onNoticeItemTap = (item) => {
	if (item.noticeId != null) {
		openNoticeDetail(item.noticeId)
	}
}

const goNoticeList = () => {
	uni.navigateTo({
		url: '/pages/notice/list',
		fail: () => uni.showToast({ title: '无法打开公告列表', icon: 'none' })
	})
}

const fetchNoticeList = async () => {
	try {
		const rows = await getNoticeList(5)
		if (!rows.length) return
		// api.js 已做字段归一化，保证 text 有兜底文案
		notices.value = rows.map((r) => ({
			noticeId: r.noticeId,
			text: r.text || r.noticeTitle || r.noticeSummary || '系统公告'
		}))
	} catch (e) {
		// 请求失败时继续展示上方默认三条（无 noticeId，仅展示，不可点进详情）
	}
}

onLoad(() => {
	updateModuleCols()
	fetchNoticeList()
})

onShow(() => {
	updateModuleCols()
})

onResize(() => {
	updateModuleCols()
})
</script>

<style>
.page {
	min-height: 100vh;
	width: 100%;
	max-width: 100%;
	overflow-x: hidden;
	background: #f7f8fa;
	box-sizing: border-box;
	padding-left: 24rpx;
	padding-right: 24rpx;
	padding-bottom: calc(26rpx + env(safe-area-inset-bottom));
	position: relative;
}

.bg {
	position: absolute;
	top: 0;
	left: 0;
	right: 0;
	height: 360rpx;
	background: linear-gradient(135deg, rgba(47,155,255,0.22), rgba(16,185,129,0.12));
	z-index: 0;
}

.card {
	position: relative;
	z-index: 1;
	width: 100%;
	max-width: 100%;
	background: rgba(255, 255, 255, 0.92);
	border-radius: 18rpx;
	padding: 24rpx;
	box-sizing: border-box;
	box-shadow: 0 10rpx 30rpx rgba(17,24,39,0.08);
}

.header {
	margin: 24rpx 0 0;
}

.section {
	margin: 18rpx 0 0;
}

.header-top {
	display: flex;
	justify-content: space-between;
	align-items: flex-start;
	gap: 16rpx;
	min-width: 0;
}

.hello {
	display: block;
	font-size: 40rpx;
	font-weight: 800;
	color: #0f172a;
}

.header-top > view:first-child {
	flex: 1;
	min-width: 0;
}

.sub {
	display: block;
	margin-top: 8rpx;
	font-size: 24rpx;
	color: #6b7280;
	line-height: 1.5;
	word-break: break-word;
}

.header-actions {
	display: flex;
	gap: 12rpx;
	flex-shrink: 0;
}

.mini-btn {
	font-size: 24rpx;
	background: #eef2ff;
	color: #3730a3;
	padding: 14rpx 18rpx;
	border-radius: 12rpx;
}

.mini-btn.primary {
	background: #2f9bff;
	color: #fff;
}

.section-title {
	font-size: 30rpx;
	font-weight: 800;
	color: #111827;
	margin-bottom: 16rpx;
}

.swiper {
	width: 100%;
	height: 220rpx;
	border-radius: 16rpx;
	overflow: hidden;
}

.banner {
	position: relative;
	height: 220rpx;
	padding: 24rpx;
	box-sizing: border-box;
	display: flex;
	align-items: center;
	overflow: hidden;
	background: linear-gradient(135deg, #0f172a, #1e3a8a);
}

.banner-image {
	position: absolute;
	inset: 0;
	width: 100%;
	height: 100%;
	padding: 8rpx;
	box-sizing: border-box;
}

.banner-mask {
	position: absolute;
	inset: 0;
	background: linear-gradient(135deg, rgba(15,23,42,0.56), rgba(30,58,138,0.35));
}

.banner-text {
	position: relative;
	z-index: 1;
	display: flex;
	flex-direction: column;
	gap: 8rpx;
}

.banner-title {
	font-size: 34rpx;
	color: #ffffff;
	font-weight: 900;
}

.banner-desc {
	font-size: 24rpx;
	color: rgba(255,255,255,0.92);
	line-height: 1.5;
	max-width: 520rpx;
}

.row2 {
	margin: 18rpx 0 0;
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 18rpx;
	width: 100%;
	max-width: 100%;
	box-sizing: border-box;
	min-width: 0;
}

/* 双列时不要给格子里的卡片再加左右 margin，否则 grid 子项总宽会超过 100% 导致右侧被遮住 */
.row2 .row2-card {
	margin-left: 0 !important;
	margin-right: 0 !important;
	width: 100%;
	max-width: 100%;
	box-sizing: border-box;
}

.row2-stacked {
	grid-template-columns: 1fr;
}

.row2 .card {
	min-width: 0;
}

.notice {
	background: #f8fafc;
	border-radius: 14rpx;
	padding: 12rpx 14rpx;
	box-sizing: border-box;
	display: flex;
	flex-direction: column;
}

.notice-item {
	display: flex;
	align-items: flex-start;
	margin-bottom: 10rpx;
}

.dot {
	width: 10rpx;
	height: 10rpx;
	border-radius: 999rpx;
	background: #2f9bff;
	margin-top: 12rpx;
	margin-right: 12rpx;
	flex-shrink: 0;
}

.notice-body {
	flex: 1;
	min-width: 0;
}

.notice-text {
	font-size: 24rpx;
	color: #334155;
	line-height: 1.5;
	word-break: break-word;
}
.notice-text.link {
	color: #2563eb;
}

.more {
	margin-top: 12rpx;
	font-size: 24rpx;
	color: #2563eb;
	text-align: right;
}

.tip {
	background: #fff7ed;
	border: 1rpx solid rgba(245,158,11,0.25);
	border-radius: 14rpx;
	padding: 14rpx;
	box-sizing: border-box;
}

.tip-text {
	font-size: 26rpx;
	color: #9a3412;
	line-height: 1.6;
}

.tip-actions {
	margin-top: 12rpx;
	display: flex;
	flex-wrap: wrap;
	gap: 12rpx;
	min-width: 0;
}

.tip-actions button {
	flex: 1;
	min-width: 0;
	max-width: 100%;
}

.module-section {
	overflow: hidden;
}

.module-grid {
	display: grid;
	width: 100%;
	max-width: 100%;
	box-sizing: border-box;
	gap: 14rpx;
	min-width: 0;
}

.module-grid.cols-2 {
	grid-template-columns: repeat(2, minmax(0, 1fr));
}

.module-grid.cols-3 {
	grid-template-columns: repeat(3, minmax(0, 1fr));
}

.module-grid.cols-4 {
	grid-template-columns: repeat(4, minmax(0, 1fr));
}

.module {
	min-width: 0;
	max-width: 100%;
	overflow: hidden;
	background: #ffffff;
	border-radius: 16rpx;
	padding: 14rpx 10rpx;
	box-sizing: border-box;
	box-shadow: 0 8rpx 22rpx rgba(17,24,39,0.06);
	border: 1rpx solid rgba(47,155,255,0.10);
	display: flex;
	flex-direction: column;
	align-items: center;
	text-align: center;
}

.icon {
	width: 56rpx;
	height: 56rpx;
	max-width: 100%;
	border-radius: 16rpx;
	display: flex;
	align-items: center;
	justify-content: center;
	flex-shrink: 0;
}

.icon-text {
	font-size: 26rpx;
	font-weight: 900;
}

.module-name {
	display: block;
	margin-top: 10rpx;
	width: 100%;
	max-width: 100%;
	font-size: 22rpx;
	font-weight: 800;
	color: #0f172a;
	line-height: 1.25;
	overflow: hidden;
	text-overflow: ellipsis;
	white-space: nowrap;
	box-sizing: border-box;
}

.module-desc {
	display: -webkit-box;
	-webkit-box-orient: vertical;
	-webkit-line-clamp: 2;
	margin-top: 6rpx;
	width: 100%;
	max-width: 100%;
	font-size: 20rpx;
	color: #6b7280;
	line-height: 1.35;
	overflow: hidden;
	word-break: break-word;
	box-sizing: border-box;
}

button {
	border-radius: 12rpx;
}
</style>
