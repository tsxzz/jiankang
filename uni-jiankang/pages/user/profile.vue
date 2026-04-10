<template>
	<view class="page">
		<view v-if="loading" class="card">
			<text class="muted">加载中…</text>
		</view>
		<template v-else>
			<view class="card">
				<text class="title">个人信息</text>
				<text v-if="profileId" class="sub">档案编号 {{ profileId }}{{ boundUserHint }}</text>
				<input class="input" v-model="form.nickName" placeholder="昵称" />
				<input class="input" v-model="form.age" type="number" placeholder="年龄" />
				<picker mode="selector" :range="genderLabels" :value="genderIndex" @change="onGenderChange">
					<view class="input">{{ genderLabels[genderIndex] }}</view>
				</picker>
				<input class="input" v-model="form.phonenumber" type="number" maxlength="11" placeholder="手机号（选填）" />
				<button class="btn primary" :disabled="saving" @click="saveProfile">{{ saving ? '保存中…' : '保存信息' }}</button>
			</view>

			<view class="card mt">
				<text class="title">密码修改</text>
				<text class="hint">仅在后台为您的档案绑定了系统用户账号后可修改密码。</text>
				<input class="input" password v-model="pwd.oldPwd" placeholder="原密码" />
				<input class="input" password v-model="pwd.newPwd" placeholder="新密码" />
				<button class="btn warn" @click="changePwd">确认修改</button>
				<button class="btn" @click="logout">清除本地档案并返回首页</button>
			</view>
		</template>
	</view>
</template>

<script setup>
import { computed, reactive, ref } from 'vue'
import { onShow } from '@dcloudio/uni-app'
import {
	STORAGE_MINI_PROFILE_ID,
	initMiniProfile,
	getMiniProfile,
	updateMiniProfile,
	changeMiniProfilePassword,
	normalizeProfileRow
} from '../../utils/api.js'

const genderLabels = ['男', '女']
const loading = ref(true)
const saving = ref(false)
const profileId = ref(null)
const boundUserId = ref(null)

const form = reactive({
	nickName: '',
	age: '',
	sex: '0',
	phonenumber: ''
})
const pwd = reactive({ oldPwd: '', newPwd: '' })

const genderIndex = computed(() => (form.sex === '1' ? 1 : 0))

const boundUserHint = computed(() =>
	boundUserId.value ? ' · 已绑定系统账号' : ' · 未绑定系统账号（后台可绑定）'
)

function applyRow(row) {
	const n = normalizeProfileRow(row)
	if (!n) return
	form.nickName = n.nickName || ''
	form.age = n.age != null && !Number.isNaN(n.age) ? String(n.age) : ''
	form.sex = n.sex === '1' ? '1' : '0'
	form.phonenumber = n.phonenumber || ''
	boundUserId.value = n.userId
}

async function ensureLoaded() {
	loading.value = true
	try {
		let id = uni.getStorageSync(STORAGE_MINI_PROFILE_ID)
		if (!id) {
			const created = await initMiniProfile()
			id = created.profileId
			uni.setStorageSync(STORAGE_MINI_PROFILE_ID, id)
		}
		profileId.value = id
		const row = await getMiniProfile(id)
		applyRow(row)
	} catch (e) {
		const msg = (e && e.msg) || (e && e.message) || '加载失败，请检查网络与后端服务'
		uni.showModal({ title: '提示', content: String(msg), showCancel: false })
	} finally {
		loading.value = false
	}
}

onShow(() => {
	ensureLoaded()
})

const onGenderChange = (e) => {
	const i = Number(e.detail.value)
	form.sex = i === 1 ? '1' : '0'
}

const saveProfile = async () => {
	if (!profileId.value) {
		uni.showToast({ title: '档案未就绪', icon: 'none' })
		return
	}
	const ageNum = form.age === '' ? null : parseInt(form.age, 10)
	if (form.age !== '' && (Number.isNaN(ageNum) || ageNum < 0)) {
		uni.showToast({ title: '年龄格式不正确', icon: 'none' })
		return
	}
	saving.value = true
	try {
		await updateMiniProfile({
			profileId: profileId.value,
			nickName: form.nickName.trim() || '健康用户',
			age: ageNum,
			sex: form.sex,
			phonenumber: (form.phonenumber || '').trim() || null
		})
		uni.showToast({ title: '已保存', icon: 'success' })
	} catch (e) {
		uni.showToast({ title: (e && e.msg) || '保存失败', icon: 'none' })
	} finally {
		saving.value = false
	}
}

const changePwd = async () => {
	if (!profileId.value) return
	try {
		await changeMiniProfilePassword({
			profileId: profileId.value,
			oldPassword: pwd.oldPwd,
			newPassword: pwd.newPwd
		})
		pwd.oldPwd = ''
		pwd.newPwd = ''
		uni.showToast({ title: '密码已更新', icon: 'success' })
	} catch (e) {
		uni.showToast({ title: (e && e.msg) || '修改失败', icon: 'none' })
	}
}

const logout = () => {
	uni.removeStorageSync(STORAGE_MINI_PROFILE_ID)
	profileId.value = null
	uni.showToast({ title: '已清除本地档案', icon: 'none' })
	setTimeout(() => {
		uni.reLaunch({ url: '/pages/index/index' })
	}, 400)
}
</script>

<style>
.page { padding: 24rpx; min-height: 100vh; background: #f7f8fa; }
.card { background: #fff; border-radius: 16rpx; padding: 24rpx; }
.mt { margin-top: 18rpx; }
.title { font-size: 32rpx; font-weight: 600; color: #111827; margin-bottom: 8rpx; display: block; }
.sub { font-size: 24rpx; color: #6b7280; display: block; margin-bottom: 12rpx; }
.muted { color: #9ca3af; font-size: 28rpx; }
.hint { font-size: 24rpx; color: #6b7280; line-height: 1.5; display: block; margin-bottom: 12rpx; }
.input { height: 82rpx; border: 1rpx solid #e5e7eb; border-radius: 12rpx; padding: 0 20rpx; margin-bottom: 12rpx; line-height: 82rpx; background: #fff; box-sizing: border-box; }
.btn { margin-top: 10rpx; font-size: 28rpx; background: #eef2ff; color: #374151; }
.primary { background: #2f9bff; color: #fff; }
.warn { background: #f59e0b; color: #fff; }
</style>
