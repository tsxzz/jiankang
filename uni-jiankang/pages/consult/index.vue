<template>
	<view class="page">
		<view class="hint card">
			<text class="hint-title">与后台的对应关系</text>
			<text class="hint-line">• 知识库文章 → 管理端「咨询知识库」</text>
			<text class="hint-line">• 您的提问与回复 → 管理端「用户咨询记录」</text>
		</view>

		<view class="card block">
			<text class="block-title">提交咨询</text>
			<text class="block-sub">需先在「我的」保存个人档案（profileId）</text>
			<input class="input" v-model="qTitle" placeholder="问题标题（简要概括）" />
			<textarea class="textarea" v-model="qContent" placeholder="请描述症状、持续时间、已采取措施等（示例数据，非真实诊疗）" />
			<view v-if="imageUrl" class="img-preview">
				<image :src="imageUrl" mode="aspectFill" class="img" />
				<text class="img-remove" @click="imageUrl = ''">移除配图</text>
			</view>
			<view class="actions">
				<button class="btn ghost" size="mini" @click="pickImage">上传配图</button>
				<button class="btn primary" size="mini" :loading="submitting" @click="submitQuestion">提交问题</button>
			</view>
		</view>

		<view class="card block">
			<view class="row-head">
				<text class="block-title">我的咨询</text>
				<text class="link" @click="reloadRecords">刷新</text>
			</view>
			<view v-if="!profileId" class="empty">请先完成个人信息档案</view>
			<view v-else-if="records.length === 0" class="empty">暂无记录，提交后管理员将在后台回复</view>
			<view v-else class="rec-list">
				<view class="rec" v-for="r in records" :key="r.recordId">
					<view class="rec-top">
						<text class="rec-title">{{ r.questionTitle }}</text>
						<text class="badge" :class="r.status === '1' ? 'ok' : 'wait'">{{ r.statusLabel }}</text>
					</view>
					<text class="rec-q">{{ r.questionContent }}</text>
					<image v-if="r.imageUrl" :src="r.imageUrl" mode="widthFix" class="rec-img" />
					<view v-if="r.status === '1'" class="rec-a">
						<text class="rec-a-label">回复</text>
						<text class="rec-a-text">{{ r.answerContent }}</text>
						<text v-if="r.answerTime" class="rec-meta">{{ r.answerTime }}</text>
					</view>
					<text v-else class="rec-pending">等待工作人员回复，您可在下方继续补充提问</text>
					<text class="follow" @click="followUp(r)">继续追问</text>
				</view>
			</view>
		</view>

		<view class="card block">
			<text class="block-title">健康知识库</text>
			<view class="filter-row">
				<picker mode="selector" :range="catLabels" :value="catIndex" @change="onCatChange">
					<view class="picker">{{ catLabels[catIndex] }}</view>
				</picker>
			</view>
			<input class="input" v-model="kbKeyword" placeholder="搜索标题或正文关键词" @confirm="reloadKb" />
			<button class="btn primary full" size="mini" @click="reloadKb">搜索</button>
			<view v-if="kbLoading" class="empty">加载中…</view>
			<view v-else-if="kbList.length === 0" class="empty">暂无匹配文章</view>
			<view v-else class="kb-list">
				<view class="kb-item" v-for="k in kbList" :key="k.kbId" @click="openKb(k.kbId)">
					<text class="kb-tag">{{ k.catLabel }}</text>
					<text class="kb-title">{{ k.kbTitle }}</text>
					<text class="kb-sum">{{ k.kbSummary || '点击查看全文' }}</text>
				</view>
			</view>
		</view>
	</view>
</template>

<script setup>
import { ref } from 'vue'
import { onShow } from '@dcloudio/uni-app'
import {
	STORAGE_MINI_PROFILE_ID,
	listMiniConsultKnowledge,
	listMiniConsultRecord,
	submitMiniConsultRecord,
	uploadMiniConsultPhoto
} from '../../utils/api.js'

const profileId = ref(null)
const qTitle = ref('')
const qContent = ref('')
const imageUrl = ref('')
const submitting = ref(false)
const records = ref([])

const catValues = ['ALL', 'GENERAL', 'NUTRITION', 'DISEASE', 'LIFESTYLE']
const catLabels = ['全部分类', '综合', '营养', '慢病', '生活方式']
const catIndex = ref(0)
const kbKeyword = ref('')
const kbList = ref([])
const kbLoading = ref(false)

function readProfile() {
	try {
		const v = uni.getStorageSync(STORAGE_MINI_PROFILE_ID)
		const n = v != null && v !== '' ? Number(v) : NaN
		profileId.value = Number.isFinite(n) && n > 0 ? n : null
	} catch (e) {
		profileId.value = null
	}
}

function reloadRecords() {
	readProfile()
	if (!profileId.value) {
		records.value = []
		return
	}
	listMiniConsultRecord(profileId.value, 50)
		.then((list) => {
			records.value = list
		})
		.catch(() => {
			records.value = []
			uni.showToast({ title: '咨询记录加载失败', icon: 'none' })
		})
}

function reloadKb() {
	kbLoading.value = true
	const cat = catValues[catIndex.value]
	listMiniConsultKnowledge({
		kbCategory: cat,
		keyword: kbKeyword.value,
		limit: 80
	})
		.then((list) => {
			kbList.value = list
		})
		.catch(() => {
			kbList.value = []
			uni.showToast({ title: '知识库加载失败', icon: 'none' })
		})
		.finally(() => {
			kbLoading.value = false
		})
}

function onCatChange(e) {
	const i = Number(e.detail.value)
	if (Number.isFinite(i)) catIndex.value = i
	reloadKb()
}

onShow(() => {
	readProfile()
	reloadRecords()
	reloadKb()
})

function pickImage() {
	uni.chooseImage({
		count: 1,
		sizeType: ['compressed'],
		success: (res) => {
			const p = res.tempFilePaths && res.tempFilePaths[0]
			if (!p) return
			uni.showLoading({ title: '上传中' })
			uploadMiniConsultPhoto(p)
				.then((url) => {
					imageUrl.value = url
					uni.showToast({ title: '已上传', icon: 'success' })
				})
				.catch((err) => {
					uni.showToast({ title: err.msg || '上传失败', icon: 'none' })
				})
				.finally(() => uni.hideLoading())
		}
	})
}

function submitQuestion() {
	readProfile()
	if (!profileId.value) {
		uni.showToast({ title: '请先在「我的」保存档案', icon: 'none' })
		return
	}
	const t = qTitle.value.trim()
	const c = qContent.value.trim()
	if (!t) {
		uni.showToast({ title: '请填写问题标题', icon: 'none' })
		return
	}
	if (!c) {
		uni.showToast({ title: '请填写问题详情', icon: 'none' })
		return
	}
	submitting.value = true
	submitMiniConsultRecord({
		profileId: profileId.value,
		questionTitle: t,
		questionContent: c,
		imageUrl: imageUrl.value || undefined
	})
		.then(() => {
			qTitle.value = ''
			qContent.value = ''
			imageUrl.value = ''
			uni.showToast({ title: '已提交', icon: 'success' })
			reloadRecords()
		})
		.catch((err) => {
			uni.showToast({ title: err.msg || '提交失败', icon: 'none' })
		})
		.finally(() => {
			submitting.value = false
		})
}

function followUp(r) {
	qTitle.value = `【追问】${r.questionTitle || ''}`.slice(0, 120)
	qContent.value = ''
	uni.pageScrollTo({ scrollTop: 0, duration: 200 })
}

function openKb(id) {
	uni.navigateTo({
		url: `/pages/consult/knowledge-detail?kbId=${id}`
	})
}
</script>

<style>
.page {
	min-height: 100vh;
	padding: 24rpx 24rpx calc(24rpx + env(safe-area-inset-bottom));
	background: #f7f8fa;
	box-sizing: border-box;
}
.card {
	background: #fff;
	border-radius: 20rpx;
	padding: 24rpx;
	box-sizing: border-box;
}
.hint {
	margin-bottom: 20rpx;
	background: linear-gradient(135deg, #eff6ff 0%, #fff 100%);
	border: 1rpx solid #dbeafe;
}
.hint-title {
	display: block;
	font-size: 28rpx;
	font-weight: 600;
	color: #1e40af;
	margin-bottom: 12rpx;
}
.hint-line {
	display: block;
	font-size: 24rpx;
	color: #475569;
	line-height: 1.55;
}
.block {
	margin-bottom: 20rpx;
}
.block-title {
	font-size: 32rpx;
	font-weight: 600;
	color: #111827;
}
.block-sub {
	display: block;
	font-size: 24rpx;
	color: #6b7280;
	margin-top: 8rpx;
	margin-bottom: 16rpx;
}
.input {
	width: 100%;
	height: 80rpx;
	border: 1rpx solid #e5e7eb;
	border-radius: 12rpx;
	padding: 0 20rpx;
	margin-top: 12rpx;
	box-sizing: border-box;
	font-size: 28rpx;
}
.textarea {
	width: 100%;
	min-height: 200rpx;
	border: 1rpx solid #e5e7eb;
	border-radius: 12rpx;
	margin-top: 12rpx;
	padding: 16rpx;
	box-sizing: border-box;
	font-size: 28rpx;
}
.img-preview {
	margin-top: 16rpx;
}
.img {
	width: 100%;
	max-height: 360rpx;
	border-radius: 12rpx;
}
.img-remove {
	display: inline-block;
	margin-top: 8rpx;
	font-size: 24rpx;
	color: #ef4444;
}
.actions {
	margin-top: 16rpx;
	display: flex;
	gap: 16rpx;
	flex-wrap: wrap;
}
.btn.primary {
	background: #2f9bff !important;
	color: #fff !important;
}
.btn.ghost {
	background: #f3f4f6 !important;
	color: #374151 !important;
}
.btn.full {
	margin-top: 12rpx;
	width: 100%;
}
.row-head {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 8rpx;
}
.link {
	font-size: 26rpx;
	color: #2563eb;
}
.empty {
	padding: 32rpx 0;
	text-align: center;
	color: #9ca3af;
	font-size: 26rpx;
}
.rec-list {
	margin-top: 8rpx;
}
.rec {
	border: 1rpx solid #e5e7eb;
	border-radius: 16rpx;
	padding: 20rpx;
	margin-top: 16rpx;
}
.rec-top {
	display: flex;
	justify-content: space-between;
	align-items: flex-start;
	gap: 12rpx;
}
.rec-title {
	flex: 1;
	min-width: 0;
	font-size: 28rpx;
	font-weight: 600;
	color: #111827;
}
.badge {
	font-size: 22rpx;
	padding: 4rpx 12rpx;
	border-radius: 8rpx;
	flex-shrink: 0;
}
.badge.wait {
	background: #fef3c7;
	color: #b45309;
}
.badge.ok {
	background: #d1fae5;
	color: #047857;
}
.rec-q {
	display: block;
	margin-top: 12rpx;
	font-size: 26rpx;
	color: #4b5563;
	line-height: 1.55;
	word-break: break-word;
}
.rec-img {
	width: 100%;
	margin-top: 12rpx;
	border-radius: 12rpx;
}
.rec-a {
	margin-top: 16rpx;
	padding: 16rpx;
	background: #f0fdf4;
	border-radius: 12rpx;
}
.rec-a-label {
	font-size: 22rpx;
	color: #047857;
	font-weight: 600;
}
.rec-a-text {
	display: block;
	margin-top: 8rpx;
	font-size: 26rpx;
	color: #166534;
	line-height: 1.55;
	white-space: pre-wrap;
	word-break: break-word;
}
.rec-meta {
	display: block;
	margin-top: 8rpx;
	font-size: 22rpx;
	color: #6b7280;
}
.rec-pending {
	display: block;
	margin-top: 12rpx;
	font-size: 24rpx;
	color: #9ca3af;
}
.follow {
	display: inline-block;
	margin-top: 12rpx;
	font-size: 26rpx;
	color: #2563eb;
}
.filter-row {
	margin-top: 12rpx;
}
.picker {
	display: inline-block;
	padding: 12rpx 20rpx;
	background: #f3f4f6;
	border-radius: 12rpx;
	font-size: 26rpx;
	color: #374151;
}
.kb-list {
	margin-top: 8rpx;
}
.kb-item {
	margin-top: 16rpx;
	padding: 20rpx;
	border-radius: 16rpx;
	background: linear-gradient(135deg, #f8fafc 0%, #eff6ff 100%);
	border: 1rpx solid #e0e7ff;
}
.kb-tag {
	font-size: 22rpx;
	color: #4f46e5;
}
.kb-title {
	display: block;
	margin-top: 8rpx;
	font-size: 30rpx;
	font-weight: 600;
	color: #1e1b4b;
}
.kb-sum {
	display: block;
	margin-top: 8rpx;
	font-size: 24rpx;
	color: #64748b;
	line-height: 1.45;
}
</style>
