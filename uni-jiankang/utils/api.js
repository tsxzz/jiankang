/**
 * 后端根地址（真机调试请改为电脑局域网 IP，如 http://192.168.1.5:8080）
 * 微信开发者工具：设置 → 项目设置 → 本地设置 → 不校验合法域名
 */
export const API_BASE_URL = 'http://127.0.0.1:8080'

/** 解析 uni.request 返回体（兼容字符串 JSON） */
function parseBody(res) {
	let body = res.data
	if (typeof body === 'string') {
		try {
			body = JSON.parse(body)
		} catch (e) {
			return null
		}
	}
	return body
}

/**
 * 统一公告字段（兼容驼峰与下划线；避免标题为空导致首页只显示圆点）
 */
export function normalizeNoticeRow(raw) {
	if (!raw || typeof raw !== 'object') return null
	const id = raw.noticeId ?? raw.notice_id ?? null
	const title = String(raw.noticeTitle ?? raw.notice_title ?? '').trim()
	const summary = String(raw.noticeSummary ?? raw.notice_summary ?? '').trim()
	const text = summary || title || '系统公告'
	return {
		noticeId: id,
		text,
		noticeTitle: title || '系统公告',
		noticeSummary: summary,
		createTime: raw.createTime ?? raw.create_time ?? ''
	}
}

export function normalizeNoticeDetail(raw) {
	if (!raw || typeof raw !== 'object') return null
	const n = normalizeNoticeRow(raw)
	return {
		...n,
		noticeContent: String(raw.noticeContent ?? raw.notice_content ?? ''),
		createTime: raw.createTime ?? raw.create_time ?? ''
	}
}

export function getNoticeList(limit = 100) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/notice/list`,
			method: 'GET',
			data: { limit },
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '请求失败' })
					return
				}
				let list = body.data
				if (typeof list === 'string') {
					try {
						list = JSON.parse(list)
					} catch (e) {
						list = []
					}
				}
				if (!Array.isArray(list)) {
					list = []
				}
				resolve(list.map(normalizeNoticeRow).filter((x) => x && x.noticeId != null))
			},
			fail: (err) => {
				reject(err || { msg: '网络错误' })
			}
		})
	})
}

export function getNoticeDetail(noticeId) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/notice/detail/${noticeId}`,
			method: 'GET',
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '请求失败' })
					return
				}
				let d = body.data
				if (typeof d === 'string') {
					try {
						d = JSON.parse(d)
					} catch (e) {
						d = null
					}
				}
				const detail = normalizeNoticeDetail(d)
				if (!detail) {
					reject({ msg: '数据异常' })
					return
				}
				resolve(detail)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

/** 本地存储的小程序档案主键 */
export const STORAGE_MINI_PROFILE_ID = 'MINI_HEALTH_PROFILE_ID'

export function normalizeProfileRow(raw) {
	if (!raw || typeof raw !== 'object') return null
	const profileId = raw.profileId ?? raw.profile_id ?? null
	const sex = String(raw.sex ?? '0').trim()
	return {
		profileId: profileId != null ? Number(profileId) : null,
		nickName: String(raw.nickName ?? raw.nick_name ?? '').trim(),
		age: raw.age != null && raw.age !== '' ? Number(raw.age) : null,
		sex,
		phonenumber: String(raw.phonenumber ?? raw.phone_number ?? '').trim(),
		userId: raw.userId ?? raw.user_id ?? null
	}
}

function profileFromBody(body) {
	if (!body || body.code !== 200) return null
	let d = body.data
	if (typeof d === 'string') {
		try {
			d = JSON.parse(d)
		} catch (e) {
			return null
		}
	}
	return normalizeProfileRow(d)
}

/** 首次进入创建档案 */
export function initMiniProfile() {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/profile/init`,
			method: 'POST',
			header: { 'Content-Type': 'application/json' },
			data: {},
			success: (res) => {
				const row = profileFromBody(parseBody(res))
				if (!row || row.profileId == null) {
					reject(parseBody(res) || { msg: '创建失败' })
					return
				}
				resolve(row)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function getMiniProfile(profileId) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/profile/${profileId}`,
			method: 'GET',
			success: (res) => {
				const row = profileFromBody(parseBody(res))
				if (!row || row.profileId == null) {
					reject(parseBody(res) || { msg: '请求失败' })
					return
				}
				resolve(row)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function updateMiniProfile(payload) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/profile`,
			method: 'PUT',
			header: { 'Content-Type': 'application/json' },
			data: payload,
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '保存失败' })
					return
				}
				resolve(body)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function changeMiniProfilePassword(payload) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/profile/password`,
			method: 'PUT',
			header: { 'Content-Type': 'application/json' },
			data: payload,
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '修改失败' })
					return
				}
				resolve(body)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

/** 确保本地已有档案 ID（无则创建并写入缓存） */
export async function ensureMiniProfileId() {
	let id = uni.getStorageSync(STORAGE_MINI_PROFILE_ID)
	if (id) return id
	const row = await initMiniProfile()
	id = row.profileId
	uni.setStorageSync(STORAGE_MINI_PROFILE_ID, id)
	return id
}

export function normalizeHealthDataRow(raw) {
	if (!raw || typeof raw !== 'object') return null
	const dataId = raw.dataId ?? raw.data_id ?? null
	const profileId = raw.profileId ?? raw.profile_id ?? null
	let weight = raw.weight
	if (weight != null && weight !== '') weight = Number(weight)
	else weight = null
	const bpHigh = raw.bpHigh != null ? Number(raw.bpHigh) : (raw.bp_high != null ? Number(raw.bp_high) : null)
	const bpLow = raw.bpLow != null ? Number(raw.bpLow) : (raw.bp_low != null ? Number(raw.bp_low) : null)
	const recordDate = raw.recordDate ?? raw.record_date ?? ''
	return {
		dataId: dataId != null ? Number(dataId) : null,
		profileId: profileId != null ? Number(profileId) : null,
		recordDate: String(recordDate).slice(0, 10),
		weight,
		bpHigh: bpHigh != null && !Number.isNaN(bpHigh) ? bpHigh : null,
		bpLow: bpLow != null && !Number.isNaN(bpLow) ? bpLow : null,
		remark: String(raw.remark ?? '').trim()
	}
}

function healthDataListFromBody(body) {
	if (!body || body.code !== 200) return null
	let list = body.data
	if (typeof list === 'string') {
		try {
			list = JSON.parse(list)
		} catch (e) {
			return null
		}
	}
	if (!Array.isArray(list)) return null
	return list.map(normalizeHealthDataRow).filter((x) => x && x.dataId != null)
}

export function listMiniHealthData(profileId, limit = 200) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/healthData/list`,
			method: 'GET',
			data: { profileId, limit },
			success: (res) => {
				const list = healthDataListFromBody(parseBody(res))
				if (!list) {
					reject(parseBody(res) || { msg: '请求失败' })
					return
				}
				resolve(list)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function addMiniHealthData(payload) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/healthData`,
			method: 'POST',
			header: { 'Content-Type': 'application/json' },
			data: payload,
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '新增失败' })
					return
				}
				let d = body.data
				if (typeof d === 'string') {
					try {
						d = JSON.parse(d)
					} catch (e) {
						d = null
					}
				}
				const row = normalizeHealthDataRow(d)
				if (!row || row.dataId == null) {
					reject({ msg: '返回数据异常' })
					return
				}
				resolve(row)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function updateMiniHealthData(payload) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/healthData`,
			method: 'PUT',
			header: { 'Content-Type': 'application/json' },
			data: payload,
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '保存失败' })
					return
				}
				resolve(body)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function deleteMiniHealthData(dataId, profileId) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/healthData/${dataId}?profileId=${profileId}`,
			method: 'DELETE',
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '删除失败' })
					return
				}
				resolve(body)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function listMiniAssessmentMethods() {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/assessment/methods`,
			method: 'GET',
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '请求失败' })
					return
				}
				let list = body.data
				if (typeof list === 'string') {
					try {
						list = JSON.parse(list)
					} catch (e) {
						list = []
					}
				}
				resolve(Array.isArray(list) ? list : [])
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function runMiniAssessment(profileId) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/assessment/run`,
			method: 'POST',
			header: { 'Content-Type': 'application/json' },
			data: { profileId },
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '评估失败' })
					return
				}
				let d = body.data
				if (typeof d === 'string') {
					try {
						d = JSON.parse(d)
					} catch (e) {
						d = null
					}
				}
				if (!d || typeof d !== 'object') {
					reject({ msg: '数据异常' })
					return
				}
				resolve(d)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function listMiniAssessmentHistory(profileId, limit = 30) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/assessment/history`,
			method: 'GET',
			data: { profileId, limit },
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '请求失败' })
					return
				}
				let list = body.data
				if (typeof list === 'string') {
					try {
						list = JSON.parse(list)
					} catch (e) {
						list = []
					}
				}
				resolve(Array.isArray(list) ? list : [])
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

/** 个性化建议类型中文名 */
export const RECOMMEND_TYPE_LABEL = {
	DIET: '饮食',
	SPORT: '运动',
	REST: '作息',
	GENERAL: '综合'
}

export function normalizeRecommendationRow(raw) {
	if (!raw || typeof raw !== 'object') return null
	const recId = raw.recId ?? raw.rec_id ?? null
	const recType = String(raw.recType ?? raw.rec_type ?? 'GENERAL').toUpperCase()
	return {
		recId: recId != null ? Number(recId) : null,
		recTitle: String(raw.recTitle ?? raw.rec_title ?? '').trim(),
		recSummary: String(raw.recSummary ?? raw.rec_summary ?? '').trim(),
		recContent: String(raw.recContent ?? raw.rec_content ?? '').trim(),
		recType,
		typeLabel: RECOMMEND_TYPE_LABEL[recType] || '综合',
		sortNum: raw.sortNum ?? raw.sort_num,
		createTime: raw.createTime ?? raw.create_time ?? ''
	}
}

function recommendationListFromBody(body) {
	if (!body || body.code !== 200) return null
	let list = body.data
	if (typeof list === 'string') {
		try {
			list = JSON.parse(list)
		} catch (e) {
			return null
		}
	}
	if (!Array.isArray(list)) return null
	return list.map(normalizeRecommendationRow).filter((x) => x && x.recId != null)
}

export function listMiniRecommendation(params = {}) {
	const { recType, keyword, limit = 120 } = params
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/recommendation/list`,
			method: 'GET',
			data: {
				recType: recType && recType !== 'ALL' ? recType : undefined,
				keyword: keyword ? String(keyword).trim() : undefined,
				limit
			},
			success: (res) => {
				const list = recommendationListFromBody(parseBody(res))
				if (!list) {
					reject(parseBody(res) || { msg: '请求失败' })
					return
				}
				resolve(list)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function getMiniRecommendationDetail(recId) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/recommendation/detail/${recId}`,
			method: 'GET',
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '请求失败' })
					return
				}
				let d = body.data
				if (typeof d === 'string') {
					try {
						d = JSON.parse(d)
					} catch (e) {
						d = null
					}
				}
				const row = normalizeRecommendationRow(d)
				if (!row || row.recId == null) {
					reject({ msg: '数据异常' })
					return
				}
				resolve({
					...row,
					recContent: String(d.recContent ?? d.rec_content ?? row.recContent ?? '')
				})
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

/** 运动项目（小程序目录） */
export function normalizeExerciseRow(raw) {
	if (!raw || typeof raw !== 'object') return null
	const exerciseId = raw.exerciseId ?? raw.exercise_id ?? null
	return {
		exerciseId: exerciseId != null ? Number(exerciseId) : null,
		exerciseName: String(raw.exerciseName ?? raw.exercise_name ?? '').trim(),
		category: String(raw.category ?? 'LEISURE').trim(),
		iconTag: String(raw.iconTag ?? raw.icon_tag ?? '🏃').trim() || '🏃',
		kcalPerMin:
			raw.kcalPerMin != null && raw.kcalPerMin !== ''
				? Number(raw.kcalPerMin)
				: raw.kcal_per_min != null
					? Number(raw.kcal_per_min)
					: 0.08,
		defaultMin:
			raw.defaultMin != null
				? Number(raw.defaultMin)
				: raw.default_min != null
					? Number(raw.default_min)
					: 30,
		tips: String(raw.tips ?? '').trim(),
		status: String(raw.status ?? '0')
	}
}

export function normalizeExerciseLogRow(raw) {
	if (!raw || typeof raw !== 'object') return null
	const logId = raw.logId ?? raw.log_id ?? null
	const profileId = raw.profileId ?? raw.profile_id ?? null
	const exerciseId = raw.exerciseId ?? raw.exercise_id ?? null
	const logDate = raw.logDate ?? raw.log_date ?? ''
	let kcal = raw.kcalEstimated ?? raw.kcal_estimated
	if (kcal != null && kcal !== '') kcal = Number(kcal)
	else kcal = null
	return {
		logId: logId != null ? Number(logId) : null,
		profileId: profileId != null ? Number(profileId) : null,
		exerciseId: exerciseId != null ? Number(exerciseId) : null,
		logDate: String(logDate).slice(0, 10),
		durationMin:
			raw.durationMin != null
				? Number(raw.durationMin)
				: raw.duration_min != null
					? Number(raw.duration_min)
					: null,
		kcalEstimated: kcal,
		note: String(raw.note ?? '').trim(),
		exerciseName: String(raw.exerciseName ?? raw.exercise_name ?? '').trim(),
		category: String(raw.category ?? '').trim(),
		iconTag: String(raw.iconTag ?? raw.icon_tag ?? '').trim()
	}
}

function exerciseListFromBody(body) {
	if (!body || body.code !== 200) return null
	let list = body.data
	if (typeof list === 'string') {
		try {
			list = JSON.parse(list)
		} catch (e) {
			return null
		}
	}
	if (!Array.isArray(list)) return null
	return list.map(normalizeExerciseRow).filter((x) => x && x.exerciseId != null)
}

function exerciseLogListFromBody(body) {
	if (!body || body.code !== 200) return null
	let list = body.data
	if (typeof list === 'string') {
		try {
			list = JSON.parse(list)
		} catch (e) {
			return null
		}
	}
	if (!Array.isArray(list)) return null
	return list.map(normalizeExerciseLogRow).filter((x) => x && x.logId != null)
}

export function listMiniExerciseCatalog(category, limit = 250) {
	return new Promise((resolve, reject) => {
		const data = { limit }
		if (category && category !== 'ALL') data.category = category
		uni.request({
			url: `${API_BASE_URL}/mini/exercise/catalog`,
			method: 'GET',
			data,
			success: (res) => {
				const list = exerciseListFromBody(parseBody(res))
				if (!list) {
					reject(parseBody(res) || { msg: '请求失败' })
					return
				}
				resolve(list)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function listMiniExerciseLogs(profileId, limit = 100) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/exercise/logs`,
			method: 'GET',
			data: { profileId, limit },
			success: (res) => {
				const list = exerciseLogListFromBody(parseBody(res))
				if (!list) {
					reject(parseBody(res) || { msg: '请求失败' })
					return
				}
				resolve(list)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function getMiniExerciseStats(profileId) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/exercise/stats`,
			method: 'GET',
			data: { profileId },
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '请求失败' })
					return
				}
				let d = body.data
				if (typeof d === 'string') {
					try {
						d = JSON.parse(d)
					} catch (e) {
						d = {}
					}
				}
				if (!d || typeof d !== 'object') d = {}
				resolve({
					weekMinutes: Number(d.weekMinutes ?? d.week_minutes ?? 0) || 0,
					monthMinutes: Number(d.monthMinutes ?? d.month_minutes ?? 0) || 0,
					weekKcalEstimated: Number(d.weekKcalEstimated ?? d.week_kcal_estimated ?? 0) || 0,
					logCount7d: Number(d.logCount7d ?? d.log_count_7d ?? 0) || 0
				})
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function addMiniExerciseLog(payload) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/exercise/log`,
			method: 'POST',
			header: { 'Content-Type': 'application/json' },
			data: payload,
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '保存失败' })
					return
				}
				resolve(body)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function deleteMiniExerciseLog(logId, profileId) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/exercise/log/${logId}?profileId=${profileId}`,
			method: 'DELETE',
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '删除失败' })
					return
				}
				resolve(body)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

// ---------- 饮食管理 ----------

export function normalizeDietFoodRow(raw) {
	if (!raw || typeof raw !== 'object') return null
	const foodId = raw.foodId ?? raw.food_id ?? null
	return {
		foodId: foodId != null ? Number(foodId) : null,
		foodName: String(raw.foodName ?? raw.food_name ?? '').trim(),
		category: String(raw.category ?? 'OTHER').trim(),
		iconTag: String(raw.iconTag ?? raw.icon_tag ?? '🍽').trim() || '🍽',
		kcalPer100g: Number(raw.kcalPer100g ?? raw.kcal_per_100g ?? 0),
		proteinPer100g: Number(raw.proteinPer100g ?? raw.protein_per_100g ?? 0),
		fatPer100g: Number(raw.fatPer100g ?? raw.fat_per_100g ?? 0),
		carbPer100g: Number(raw.carbPer100g ?? raw.carb_per_100g ?? 0),
		defaultPortionG: Number(raw.defaultPortionG ?? raw.default_portion_g ?? 100),
		tips: String(raw.tips ?? '').trim()
	}
}

export function normalizeDietLogRow(raw) {
	if (!raw || typeof raw !== 'object') return null
	const logId = raw.logId ?? raw.log_id ?? null
	const logDate = raw.logDate ?? raw.log_date ?? ''
	return {
		logId: logId != null ? Number(logId) : null,
		profileId: raw.profileId != null ? Number(raw.profileId) : (raw.profile_id != null ? Number(raw.profile_id) : null),
		logDate: String(logDate).slice(0, 10),
		mealType: String(raw.mealType ?? raw.meal_type ?? 'SNACK').trim(),
		foodId: raw.foodId != null ? Number(raw.foodId) : (raw.food_id != null ? Number(raw.food_id) : null),
		foodName: String(raw.foodName ?? raw.food_name ?? '').trim(),
		amountG: Number(raw.amountG ?? raw.amount_g ?? 0),
		kcal: Number(raw.kcal ?? 0),
		proteinG: Number(raw.proteinG ?? raw.protein_g ?? 0),
		fatG: Number(raw.fatG ?? raw.fat_g ?? 0),
		carbG: Number(raw.carbG ?? raw.carb_g ?? 0),
		photoUrl: String(raw.photoUrl ?? raw.photo_url ?? '').trim(),
		inputSource: String(raw.inputSource ?? raw.input_source ?? '').trim(),
		note: String(raw.note ?? '').trim()
	}
}

function dietFoodListFromBody(body) {
	if (!body || body.code !== 200) return null
	let list = body.data
	if (typeof list === 'string') {
		try {
			list = JSON.parse(list)
		} catch (e) {
			return null
		}
	}
	if (!Array.isArray(list)) return null
	return list.map(normalizeDietFoodRow).filter((x) => x && x.foodId != null)
}

function dietLogListFromBody(body) {
	if (!body || body.code !== 200) return null
	let list = body.data
	if (typeof list === 'string') {
		try {
			list = JSON.parse(list)
		} catch (e) {
			return null
		}
	}
	if (!Array.isArray(list)) return null
	return list.map(normalizeDietLogRow).filter((x) => x && x.logId != null)
}

export function listMiniDietFoods(category, limit = 320) {
	return new Promise((resolve, reject) => {
		const data = { limit }
		if (category && category !== 'ALL') data.category = category
		uni.request({
			url: `${API_BASE_URL}/mini/diet/foods`,
			method: 'GET',
			data,
			success: (res) => {
				const list = dietFoodListFromBody(parseBody(res))
				if (!list) {
					reject(parseBody(res) || { msg: '请求失败' })
					return
				}
				resolve(list)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function listMiniDietLogs(profileId, logDate, limit = 80) {
	return new Promise((resolve, reject) => {
		const data = { profileId, limit }
		if (logDate) data.logDate = logDate
		uni.request({
			url: `${API_BASE_URL}/mini/diet/logs`,
			method: 'GET',
			data,
			success: (res) => {
				const list = dietLogListFromBody(parseBody(res))
				if (!list) {
					reject(parseBody(res) || { msg: '请求失败' })
					return
				}
				resolve(list)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function getMiniDietDaySummary(profileId, logDate) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/diet/daySummary`,
			method: 'GET',
			data: { profileId, logDate },
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '请求失败' })
					return
				}
				resolve(body.data)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function getMiniDietTrend(profileId, days = 7) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/diet/trend`,
			method: 'GET',
			data: { profileId, days },
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '请求失败' })
					return
				}
				resolve(body.data || {})
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function addMiniDietLog(payload) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/diet/log`,
			method: 'POST',
			header: { 'Content-Type': 'application/json' },
			data: payload,
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '保存失败' })
					return
				}
				resolve(body)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function updateMiniDietLog(payload) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/diet/log`,
			method: 'PUT',
			header: { 'Content-Type': 'application/json' },
			data: payload,
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '保存失败' })
					return
				}
				resolve(body)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function deleteMiniDietLog(logId, profileId) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/diet/log/${logId}?profileId=${profileId}`,
			method: 'DELETE',
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '删除失败' })
					return
				}
				resolve(body)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function getMiniDietGoal(profileId) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/diet/goal`,
			method: 'GET',
			data: { profileId },
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '请求失败' })
					return
				}
				resolve(body.data || {})
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function saveMiniDietGoal(payload) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/diet/goal`,
			method: 'PUT',
			header: { 'Content-Type': 'application/json' },
			data: payload,
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '保存失败' })
					return
				}
				resolve(body)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function listMiniDietRecommendations(limit = 20) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/diet/recommendations`,
			method: 'GET',
			data: { limit },
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '请求失败' })
					return
				}
				let list = body.data
				if (typeof list === 'string') {
					try {
						list = JSON.parse(list)
					} catch (e) {
						list = []
					}
				}
				resolve(Array.isArray(list) ? list : [])
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function listMiniDietReports(profileId, limit = 30) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/diet/reports`,
			method: 'GET',
			data: { profileId, limit },
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '请求失败' })
					return
				}
				let list = body.data
				if (typeof list === 'string') {
					try {
						list = JSON.parse(list)
					} catch (e) {
						list = []
					}
				}
				resolve(Array.isArray(list) ? list : [])
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function saveMiniDietReport(payload) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/diet/report`,
			method: 'POST',
			header: { 'Content-Type': 'application/json' },
			data: payload,
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '保存失败' })
					return
				}
				resolve(body)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function deleteMiniDietReport(reportId, profileId) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/diet/report/${reportId}?profileId=${profileId}`,
			method: 'DELETE',
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '删除失败' })
					return
				}
				resolve(body)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function uploadMiniDietPhoto(filePath) {
	return new Promise((resolve, reject) => {
		uni.uploadFile({
			url: `${API_BASE_URL}/mini/diet/upload`,
			filePath,
			name: 'file',
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '上传失败' })
					return
				}
				const url = body.url || body.data?.url
				if (!url) {
					reject({ msg: '未返回图片地址' })
					return
				}
				resolve(String(url))
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function recognizeMiniDietPhoto(filePath) {
	return new Promise((resolve, reject) => {
		if (!filePath) {
			reject({ msg: '请先选择图片' })
			return
		}
		uni.uploadFile({
			url: `${API_BASE_URL}/mini/diet/recognize`,
			filePath,
			name: 'file',
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '识别请求失败' })
					return
				}
				resolve(body.data || {})
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export const STORAGE_REC_FAV_IDS = 'MINI_REC_FAV_IDS'

/** 咨询知识库分类 */
export const CONSULT_KB_CAT_LABEL = {
	GENERAL: '综合',
	NUTRITION: '营养',
	DISEASE: '慢病',
	LIFESTYLE: '生活方式'
}

export function normalizeConsultKnowledgeRow(raw) {
	if (!raw || typeof raw !== 'object') return null
	const kbId = raw.kbId ?? raw.kb_id ?? null
	const cat = String(raw.kbCategory ?? raw.kb_category ?? 'GENERAL').toUpperCase()
	return {
		kbId: kbId != null ? Number(kbId) : null,
		kbTitle: String(raw.kbTitle ?? raw.kb_title ?? '').trim(),
		kbSummary: String(raw.kbSummary ?? raw.kb_summary ?? '').trim(),
		kbContent: String(raw.kbContent ?? raw.kb_content ?? '').trim(),
		kbCategory: cat,
		catLabel: CONSULT_KB_CAT_LABEL[cat] || '综合',
		sortNum: raw.sortNum ?? raw.sort_num,
		createTime: raw.createTime ?? raw.create_time ?? ''
	}
}

function consultKbListFromBody(body) {
	if (!body || body.code !== 200) return null
	let list = body.data
	if (typeof list === 'string') {
		try {
			list = JSON.parse(list)
		} catch (e) {
			return null
		}
	}
	if (!Array.isArray(list)) return null
	return list.map(normalizeConsultKnowledgeRow).filter((x) => x && x.kbId != null)
}

export function listMiniConsultKnowledge(params = {}) {
	const { kbCategory, keyword, limit = 120 } = params
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/consult/knowledge/list`,
			method: 'GET',
			data: {
				kbCategory: kbCategory && kbCategory !== 'ALL' ? kbCategory : undefined,
				keyword: keyword ? String(keyword).trim() : undefined,
				limit
			},
			success: (res) => {
				const list = consultKbListFromBody(parseBody(res))
				if (!list) {
					reject(parseBody(res) || { msg: '请求失败' })
					return
				}
				resolve(list)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function getMiniConsultKnowledgeDetail(kbId) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/consult/knowledge/detail/${kbId}`,
			method: 'GET',
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '请求失败' })
					return
				}
				let d = body.data
				if (typeof d === 'string') {
					try {
						d = JSON.parse(d)
					} catch (e) {
						d = null
					}
				}
				const row = normalizeConsultKnowledgeRow(d)
				if (!row || row.kbId == null) {
					reject({ msg: '数据异常' })
					return
				}
				resolve({
					...row,
					kbContent: String(d.kbContent ?? d.kb_content ?? row.kbContent ?? '')
				})
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function normalizeConsultRecordRow(raw) {
	if (!raw || typeof raw !== 'object') return null
	const recordId = raw.recordId ?? raw.record_id ?? null
	const profileId = raw.profileId ?? raw.profile_id ?? null
	const st = String(raw.status ?? '0')
	return {
		recordId: recordId != null ? Number(recordId) : null,
		profileId: profileId != null ? Number(profileId) : null,
		questionTitle: String(raw.questionTitle ?? raw.question_title ?? '').trim(),
		questionContent: String(raw.questionContent ?? raw.question_content ?? '').trim(),
		imageUrl: String(raw.imageUrl ?? raw.image_url ?? '').trim(),
		status: st,
		statusLabel: st === '1' ? '已回复' : '待回复',
		answerContent: String(raw.answerContent ?? raw.answer_content ?? '').trim(),
		answerBy: String(raw.answerBy ?? raw.answer_by ?? '').trim(),
		answerTime: raw.answerTime ?? raw.answer_time ?? '',
		createTime: raw.createTime ?? raw.create_time ?? ''
	}
}

function consultRecordListFromBody(body) {
	if (!body || body.code !== 200) return null
	let list = body.data
	if (typeof list === 'string') {
		try {
			list = JSON.parse(list)
		} catch (e) {
			return null
		}
	}
	if (!Array.isArray(list)) return null
	return list.map(normalizeConsultRecordRow).filter((x) => x && x.recordId != null)
}

export function listMiniConsultRecord(profileId, limit = 50) {
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/consult/record/list`,
			method: 'GET',
			data: { profileId, limit },
			success: (res) => {
				const list = consultRecordListFromBody(parseBody(res))
				if (!list) {
					reject(parseBody(res) || { msg: '请求失败' })
					return
				}
				resolve(list)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function submitMiniConsultRecord(payload) {
	const { profileId, questionTitle, questionContent, imageUrl } = payload
	return new Promise((resolve, reject) => {
		uni.request({
			url: `${API_BASE_URL}/mini/consult/record`,
			method: 'POST',
			header: { 'Content-Type': 'application/json' },
			data: {
				profileId,
				questionTitle,
				questionContent,
				imageUrl: imageUrl || undefined
			},
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '提交失败' })
					return
				}
				let d = body.data
				if (typeof d === 'string') {
					try {
						d = JSON.parse(d)
					} catch (e) {
						d = null
					}
				}
				const row = normalizeConsultRecordRow(d)
				if (!row) {
					reject({ msg: '数据异常' })
					return
				}
				resolve(row)
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}

export function uploadMiniConsultPhoto(filePath) {
	return new Promise((resolve, reject) => {
		uni.uploadFile({
			url: `${API_BASE_URL}/mini/consult/upload`,
			filePath,
			name: 'file',
			success: (res) => {
				const body = parseBody(res)
				if (!body || body.code !== 200) {
					reject(body || { msg: '上传失败' })
					return
				}
				const url = body.url || body.data?.url
				if (!url) {
					reject({ msg: '未返回图片地址' })
					return
				}
				resolve(String(url))
			},
			fail: (err) => reject(err || { msg: '网络错误' })
		})
	})
}
