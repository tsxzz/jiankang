<template>
	<view class="page">
		<view class="hero">
			<view class="hero-inner">
				<text class="hero-title">饮食与营养</text>
				<text class="hero-sub">记录每一餐 · 对照目标 · 均衡搭配</text>
				<view class="date-row">
					<text class="date-label">查看日期</text>
					<picker mode="date" :value="selectedDate" @change="onDateChange">
						<view class="date-pill">{{ selectedDate }}</view>
					</picker>
					<text class="link" @click="setToday">今天</text>
				</view>
			</view>
		</view>

		<view v-if="booting" class="card load-card">
			<text class="muted">加载中…</text>
		</view>
		<template v-else>
			<view class="sync-banner">
				<text class="sync-title">数据与后台管理系统联动</text>
				<text class="sync-line">· 食物列表 → 后台「饮食食物库」上架数据</text>
				<text class="sync-line">· 三餐记录 / 营养汇总 → 后台「饮食打卡记录」可查询</text>
				<text class="sync-line">· 每日目标 → 与「饮食每日目标」同一档案记录</text>
				<text class="sync-line">· 保存的报表 → 「饮食报表快照」；饮食卡片 → 「个性建议」饮食类</text>
			</view>

			<view class="summary-card">
				<view class="ring-wrap">
					<view class="ring" :style="ringStyle">
						<view class="ring-center">
							<text class="ring-kcal">{{ dayTotalKcal }}</text>
							<text class="ring-sub">千卡 / {{ goal.targetKcal || '—' }} 目标</text>
						</view>
					</view>
				</view>
				<view class="macro-block">
					<view v-for="m in macroList" :key="m.key" class="macro-row">
						<text class="macro-name">{{ m.label }}</text>
						<view class="macro-track">
							<view class="macro-fill" :style="{ width: m.pct + '%', background: m.color }" />
						</view>
						<text class="macro-num">{{ m.cur }} / {{ m.tgt }}{{ m.unit }}</text>
					</view>
				</view>
			</view>

			<scroll-view class="tabs-scroll" scroll-x enable-flex>
				<view
					v-for="t in foodTabs"
					:key="t.key"
					:class="['tab-chip', foodCat === t.key ? 'tab-on' : '']"
					@click="foodCat = t.key"
				>
					<text>{{ t.label }}</text>
				</view>
			</scroll-view>

			<view class="search-wrap">
				<text class="search-icon">🔍</text>
				<input class="search-input" v-model="foodKeyword" placeholder="搜索食物" />
			</view>

			<view class="section-head">
				<view class="section-titles">
					<text class="section-title">食物库</text>
					<text class="section-desc">与后台「饮食食物库」同步，管理员维护营养参数</text>
				</view>
				<view class="section-actions">
					<text class="mini-link" @click="openManual">手动录入</text>
					<text class="mini-link" @click="openGoal">每日目标</text>
				</view>
			</view>
			<view class="grid">
				<view
					v-for="f in filteredFoods"
					:key="f.foodId"
					class="food-card"
					:style="{ borderLeftColor: foodCatColor(f.category) }"
					@click="openFoodLog(f)"
				>
					<text class="f-emoji">{{ f.iconTag }}</text>
					<view class="f-meta">
						<text class="f-name">{{ f.foodName }}</text>
						<text class="f-sub">{{ f.kcalPer100g }} kcal/100g · 默认{{ f.defaultPortionG }}g</text>
					</view>
				</view>
			</view>

			<view class="section-head">
				<text class="section-title">快捷操作</text>
			</view>
			<view class="quick-row">
				<button class="q-btn photo" @click="runPhotoRecognize">📷 拍照识别</button>
				<button class="q-btn report" @click="saveCurrentReport">保存本页报表</button>
			</view>
			<text v-if="photoHint" class="photo-hint">{{ photoHint }}</text>

			<view class="section-head">
				<view class="section-titles">
					<text class="section-title">今日三餐记录</text>
					<text class="section-desc">点击记录可修改，后台「饮食打卡记录」可审计</text>
				</view>
				<text class="section-hint">{{ dayLogs.length }} 条</text>
			</view>
			<view v-if="!dayLogs.length" class="empty soft">该日暂无记录</view>
			<view v-else class="log-list">
				<view v-for="log in dayLogs" :key="log.logId" class="log-card" @click="openEditLog(log)">
					<view class="log-left">
						<view class="log-tags">
							<text class="meal-tag">{{ mealLabel(log.mealType) }}</text>
							<text v-if="sourceLabel(log.inputSource)" class="src-tag">{{ sourceLabel(log.inputSource) }}</text>
						</view>
						<text class="log-title">{{ log.foodName }}</text>
						<text class="log-sub">{{ log.kcal }} kcal · {{ log.amountG }}g · 点击修改</text>
					</view>
					<text class="log-del" @click.stop="removeLog(log)">删</text>
				</view>
			</view>

			<view class="section-head">
				<text class="section-title">近{{ trendDays }}日热量</text>
				<text class="section-hint">均 {{ trendAvg }} kcal</text>
			</view>
			<view class="trend">
				<view v-for="(b, idx) in trendBars" :key="idx" class="trend-col">
					<view class="trend-bar" :style="{ height: b.h + 'rpx', background: b.color }" />
					<text class="trend-d">{{ b.label }}</text>
				</view>
			</view>

			<view class="section-head">
				<view class="section-titles">
					<text class="section-title">健康饮食建议</text>
					<text class="section-desc">后台「小程序个性建议」中 DIET 类型，运营可编辑</text>
				</view>
			</view>
			<scroll-view class="rec-scroll" scroll-x enable-flex>
				<view v-for="r in recs" :key="r.recId" class="rec-card" @click="goRec(r.recId)">
					<text class="rec-title">{{ r.recTitle }}</text>
					<text class="rec-sum">{{ r.recSummary || '点击查看' }}</text>
				</view>
			</scroll-view>

			<view class="section-head">
				<view class="section-titles">
					<text class="section-title">已存报表</text>
					<text class="section-desc">与后台「饮食报表快照」一致，点击查看全文</text>
				</view>
			</view>
			<view v-if="!reports.length" class="empty soft">尚无保存的报表</view>
			<view v-else class="rep-list">
				<view v-for="r in reports" :key="r.reportId" class="rep-card">
					<view class="rep-main" @click="openReportDetail(r)">
						<text class="rep-t">{{ r.reportTitle }}</text>
						<text class="rep-d">{{ r.periodStart }} ~ {{ r.periodEnd }}</text>
					</view>
					<text class="rep-del" @click.stop="removeReport(r)">删</text>
				</view>
			</view>
		</template>

		<!-- 食物打卡 -->
		<view v-if="sheet.show && sheet.mode === 'food'" class="mask" @click="closeSheet" />
		<view v-if="sheet.show && sheet.mode === 'food'" class="sheet">
			<text class="sheet-title">{{ sheet.food ? sheet.food.foodName : '' }}</text>
			<view class="field">
				<text class="field-lbl">餐次</text>
				<view class="meal-pick">
					<text
						v-for="m in meals"
						:key="m.key"
						:class="['meal-chip', sheet.mealType === m.key ? 'meal-on' : '']"
						@click="sheet.mealType = m.key"
					>
						{{ m.label }}
					</text>
				</view>
			</view>
			<view class="field">
				<text class="field-lbl">份量（克）</text>
				<slider :value="sheet.amountG" min="10" max="500" step="5" show-value activeColor="#0d9488" @change="onAmtChange" />
			</view>
			<input class="sheet-note" v-model="sheet.note" placeholder="备注（可选）" />
			<button class="sheet-btn primary" :disabled="sheetBusy" @click="submitFoodSheet">保存</button>
		</view>

		<!-- 手动录入 -->
		<view v-if="sheet.show && sheet.mode === 'manual'" class="mask" @click="closeSheet" />
		<view v-if="sheet.show && sheet.mode === 'manual'" class="sheet">
			<text class="sheet-title">手动录入</text>
			<view class="meal-pick">
				<text
					v-for="m in meals"
					:key="m.key"
					:class="['meal-chip', sheet.mealType === m.key ? 'meal-on' : '']"
					@click="sheet.mealType = m.key"
				>
					{{ m.label }}
				</text>
			</view>
			<input class="sheet-in" v-model="sheet.manualName" placeholder="食物名称" />
			<input class="sheet-in" v-model="sheet.manualKcal" type="digit" placeholder="热量 kcal（必填）" />
			<input class="sheet-in" v-model="sheet.manualP" type="digit" placeholder="蛋白质g（可选）" />
			<input class="sheet-in" v-model="sheet.manualF" type="digit" placeholder="脂肪g（可选）" />
			<input class="sheet-in" v-model="sheet.manualC" type="digit" placeholder="碳水g（可选）" />
			<input class="sheet-in" v-model="sheet.manualAmt" type="digit" placeholder="份量g，默认100" />
			<input class="sheet-note" v-model="sheet.note" placeholder="备注" />
			<button class="sheet-btn primary" :disabled="sheetBusy" @click="submitManual">保存</button>
		</view>

		<!-- 识别候选 -->
		<view v-if="sheet.show && sheet.mode === 'recognize'" class="mask" @click="closeSheet" />
		<view v-if="sheet.show && sheet.mode === 'recognize'" class="sheet tall">
			<text class="sheet-title">识别结果（演示）</text>
			<text class="hint-block">{{ sheet.recHint }}</text>
			<view v-for="c in sheet.candidates" :key="c.foodId" class="cand" @click="pickCandidate(c)">
				<text class="cand-ico">{{ c.iconTag }}</text>
				<view class="cand-meta">
					<text class="cand-name">{{ c.foodName }}</text>
					<text class="cand-sub">点选后按默认份量添加，可在记录中删除重录</text>
				</view>
			</view>
			<button class="sheet-btn ghost" @click="closeSheet">关闭</button>
		</view>

		<!-- 修改记录 -->
		<view v-if="sheet.show && sheet.mode === 'edit'" class="mask" @click="closeSheet" />
		<view v-if="sheet.show && sheet.mode === 'edit'" class="sheet">
			<text class="sheet-title">修改饮食记录</text>
			<view v-if="sheet.editHasFood">
				<text class="hint-block">「{{ sheet.editFoodName }}」来自食物库，修改份量将按营养公式重算。</text>
				<view class="meal-pick">
					<text
						v-for="m in meals"
						:key="m.key"
						:class="['meal-chip', sheet.mealType === m.key ? 'meal-on' : '']"
						@click="sheet.mealType = m.key"
					>
						{{ m.label }}
					</text>
				</view>
				<view class="field">
					<text class="field-lbl">份量（克）</text>
					<slider :value="sheet.amountG" min="10" max="500" step="5" show-value activeColor="#0d9488" @change="onAmtChange" />
				</view>
				<input class="sheet-note" v-model="sheet.note" placeholder="备注（可选）" />
				<button class="sheet-btn primary" :disabled="sheetBusy" @click="submitEditLog(true)">保存修改</button>
			</view>
			<view v-else>
				<text class="hint-block">手动录入的记录，可改名称、热量、三大营养素与份量。</text>
				<view class="meal-pick">
					<text
						v-for="m in meals"
						:key="m.key"
						:class="['meal-chip', sheet.mealType === m.key ? 'meal-on' : '']"
						@click="sheet.mealType = m.key"
					>
						{{ m.label }}
					</text>
				</view>
				<input class="sheet-in" v-model="sheet.manualName" placeholder="食物名称" />
				<input class="sheet-in" v-model="sheet.manualKcal" type="digit" placeholder="热量 kcal" />
				<input class="sheet-in" v-model="sheet.manualP" type="digit" placeholder="蛋白质g" />
				<input class="sheet-in" v-model="sheet.manualF" type="digit" placeholder="脂肪g" />
				<input class="sheet-in" v-model="sheet.manualC" type="digit" placeholder="碳水g" />
				<input class="sheet-in" v-model="sheet.manualAmt" type="digit" placeholder="份量g" />
				<input class="sheet-note" v-model="sheet.note" placeholder="备注" />
				<button class="sheet-btn primary" :disabled="sheetBusy" @click="submitEditLog(false)">保存修改</button>
			</view>
		</view>

		<!-- 报表全文 -->
		<view v-if="reportDetail" class="mask" @click="closeReportDetail" />
		<view v-if="reportDetail" class="sheet tall">
			<text class="sheet-title">{{ reportDetail.reportTitle }}</text>
			<text class="rep-detail-meta">{{ reportDetail.periodStart }} ~ {{ reportDetail.periodEnd }}</text>
			<scroll-view scroll-y class="rep-detail-scroll">
				<text class="rep-detail-text">{{ reportDetail.summaryText || '无正文' }}</text>
			</scroll-view>
			<button class="sheet-btn ghost" @click="closeReportDetail">关闭</button>
		</view>

		<!-- 每日目标 -->
		<view v-if="goalSheet" class="mask" @click="goalSheet = false" />
		<view v-if="goalSheet" class="sheet">
			<text class="sheet-title">每日营养目标</text>
			<text class="hint-block">与管理系统「饮食每日目标」为同一条档案数据，运营可在后台协助修改。</text>
			<view class="field"><text class="field-lbl">热量 kcal</text><input class="sheet-in" type="number" v-model.number="goalForm.targetKcal" /></view>
			<view class="field"><text class="field-lbl">蛋白质 g</text><input class="sheet-in" type="digit" v-model="goalForm.targetProteinG" /></view>
			<view class="field"><text class="field-lbl">脂肪 g</text><input class="sheet-in" type="digit" v-model="goalForm.targetFatG" /></view>
			<view class="field"><text class="field-lbl">碳水 g</text><input class="sheet-in" type="digit" v-model="goalForm.targetCarbG" /></view>
			<view class="field"><text class="field-lbl">饮水 ml</text><input class="sheet-in" type="number" v-model.number="goalForm.targetWaterMl" /></view>
			<button class="sheet-btn primary" :disabled="goalBusy" @click="submitGoal">保存目标</button>
		</view>
	</view>
</template>

<script setup>
import { computed, reactive, ref } from 'vue'
import { onShow } from '@dcloudio/uni-app'
import {
	ensureMiniProfileId,
	listMiniDietFoods,
	listMiniDietLogs,
	getMiniDietDaySummary,
	getMiniDietTrend,
	addMiniDietLog,
	updateMiniDietLog,
	deleteMiniDietLog,
	getMiniDietGoal,
	saveMiniDietGoal,
	listMiniDietRecommendations,
	listMiniDietReports,
	saveMiniDietReport,
	deleteMiniDietReport,
	recognizeMiniDietPhoto,
	normalizeDietFoodRow
} from '../../utils/api.js'

function todayStr() {
	const d = new Date()
	const p = (n) => (n < 10 ? '0' + n : '' + n)
	return `${d.getFullYear()}-${p(d.getMonth() + 1)}-${p(d.getDate())}`
}

const foodTabs = [
	{ key: 'ALL', label: '全部' },
	{ key: 'GRAIN', label: '主食' },
	{ key: 'VEG', label: '蔬菜' },
	{ key: 'FRUIT', label: '水果' },
	{ key: 'MEAT', label: '肉蛋' },
	{ key: 'DAIRY', label: '奶类' },
	{ key: 'SOY', label: '豆制品' },
	{ key: 'NUT', label: '坚果' },
	{ key: 'OTHER', label: '其他' }
]

const meals = [
	{ key: 'BREAKFAST', label: '早' },
	{ key: 'LUNCH', label: '午' },
	{ key: 'DINNER', label: '晚' },
	{ key: 'SNACK', label: '加餐' }
]

const booting = ref(true)
const profileId = ref(null)
const selectedDate = ref(todayStr())
const foods = ref([])
const foodCat = ref('ALL')
const foodKeyword = ref('')
const dayLogs = ref([])
const summary = ref(null)
const goal = ref({ targetKcal: 2000, targetProteinG: 65, targetFatG: 60, targetCarbG: 250, targetWaterMl: 1700 })
const trend = ref({ series: [], avgKcal: 0, days: 7 })
const recs = ref([])
const reports = ref([])
const photoHint = ref('')

const sheet = reactive({
	show: false,
	mode: 'food',
	food: null,
	mealType: 'LUNCH',
	amountG: 100,
	note: '',
	candidates: [],
	recHint: '',
	manualName: '',
	manualKcal: '',
	manualP: '',
	manualF: '',
	manualC: '',
	manualAmt: '100',
	editLogId: null,
	editHasFood: false,
	editFoodName: '',
	editFoodId: null
})
const sheetBusy = ref(false)

const reportDetail = ref(null)

const goalSheet = ref(false)
const goalBusy = ref(false)
const goalForm = reactive({
	targetKcal: 2000,
	targetProteinG: '65',
	targetFatG: '60',
	targetCarbG: '250',
	targetWaterMl: 1700
})

const filteredFoods = computed(() => {
	let list = foods.value
	if (foodCat.value !== 'ALL') {
		list = list.filter((x) => x.category === foodCat.value)
	}
	const k = foodKeyword.value.trim().toLowerCase()
	if (k) list = list.filter((x) => x.foodName.toLowerCase().includes(k))
	return list
})

const dayTotalKcal = computed(() => {
	const s = summary.value
	if (!s) return 0
	const x = s.totalKcal
	return typeof x === 'number' ? Math.round(x) : Math.round(Number(x) || 0)
})

const ringStyle = computed(() => {
	const g = goal.value?.targetKcal || 2000
	const p = g > 0 ? Math.min(100, Math.round((dayTotalKcal.value / g) * 100)) : 0
	const deg = Math.round((p / 100) * 360)
	return {
		background: `conic-gradient(#0d9488 ${deg}deg, #e2e8f0 0deg)`
	}
})

function clampPct(cur, tgt) {
	if (!tgt || tgt <= 0) return 0
	return Math.min(100, Math.round((Number(cur) / Number(tgt)) * 100))
}

const macroList = computed(() => {
	const s = summary.value
	if (!s) {
		return [
			{ key: 'p', label: '蛋白质', cur: 0, tgt: goal.value.targetProteinG, unit: 'g', pct: 0, color: '#14b8a6' },
			{ key: 'f', label: '脂肪', cur: 0, tgt: goal.value.targetFatG, unit: 'g', pct: 0, color: '#f59e0b' },
			{ key: 'c', label: '碳水', cur: 0, tgt: goal.value.targetCarbG, unit: 'g', pct: 0, color: '#6366f1' }
		]
	}
	const pk = Number(s.totalProteinG ?? 0)
	const fk = Number(s.totalFatG ?? 0)
	const ckE = Number(s.totalCarbG ?? 0)
	const gk = goal.value || {}
	return [
		{
			key: 'p',
			label: '蛋白质',
			cur: pk.toFixed(1),
			tgt: gk.targetProteinG,
			unit: 'g',
			pct: clampPct(pk, gk.targetProteinG),
			color: '#14b8a6'
		},
		{
			key: 'f',
			label: '脂肪',
			cur: fk.toFixed(1),
			tgt: gk.targetFatG,
			unit: 'g',
			pct: clampPct(fk, gk.targetFatG),
			color: '#f59e0b'
		},
		{
			key: 'c',
			label: '碳水',
			cur: ckE.toFixed(1),
			tgt: gk.targetCarbG,
			unit: 'g',
			pct: clampPct(ckE, gk.targetCarbG),
			color: '#6366f1'
		}
	]
})

const trendDays = computed(() => trend.value.days || 7)
const trendAvg = computed(() => {
	const a = trend.value.avgKcal
	return typeof a === 'number' ? Math.round(a) : Math.round(Number(a) || 0)
})

const trendBars = computed(() => {
	const series = trend.value.series || []
	let max = 1
	for (const row of series) {
		const v = Number(row.kcal ?? 0)
		if (v > max) max = v
	}
	return series.map((row, idx) => {
		const v = Number(row.kcal ?? 0)
		const h = Math.max(8, Math.round((v / max) * 120))
		const label = String(row.logDate || '').slice(5)
		const color = idx % 2 === 0 ? '#0d9488' : '#5eead4'
		return { h, label, color }
	})
})

function mealLabel(k) {
	const m = meals.find((x) => x.key === k)
	return m ? m.label : k
}

function normalizeReportRow(raw) {
	if (!raw || typeof raw !== 'object') return null
	const reportId = raw.reportId ?? raw.report_id
	if (reportId == null) return null
	return {
		reportId: Number(reportId),
		reportTitle: String(raw.reportTitle ?? raw.report_title ?? ''),
		periodStart: String(raw.periodStart ?? raw.period_start ?? '').slice(0, 10),
		periodEnd: String(raw.periodEnd ?? raw.period_end ?? '').slice(0, 10),
		summaryText: String(raw.summaryText ?? raw.summary_text ?? ''),
		createTime: raw.createTime ?? raw.create_time ?? ''
	}
}

function sourceLabel(src) {
	const m = { LIBRARY: '食物库', MANUAL: '手填', PHOTO: '拍照' }
	return m[src] || ''
}

function foodCatColor(c) {
	const m = {
		GRAIN: '#ca8a04',
		VEG: '#16a34a',
		FRUIT: '#ea580c',
		MEAT: '#dc2626',
		DAIRY: '#0284c7',
		SOY: '#65a30d',
		NUT: '#9333ea',
		SNACK: '#db2777',
		OTHER: '#64748b'
	}
	return m[c] || '#0d9488'
}

async function reload() {
	const pid = await ensureMiniProfileId()
	profileId.value = pid
	const [fd, g, rc, rp, tr] = await Promise.all([
		listMiniDietFoods('ALL', 350),
		getMiniDietGoal(pid),
		listMiniDietRecommendations(12),
		listMiniDietReports(pid, 25),
		getMiniDietTrend(pid, 7)
	])
	foods.value = fd
	goal.value = { ...goal.value, ...g }
	recs.value = rc.map((x) => ({
		recId: x.recId ?? x.rec_id,
		recTitle: x.recTitle ?? x.rec_title ?? '',
		recSummary: x.recSummary ?? x.rec_summary ?? ''
	}))
	reports.value = (rp || []).map(normalizeReportRow).filter(Boolean)
	trend.value = tr || { series: [], avgKcal: 0 }
	await refreshDay()
}

async function refreshDay() {
	if (!profileId.value) return
	const pid = profileId.value
	const d = selectedDate.value
	const [lg, sm] = await Promise.all([listMiniDietLogs(pid, d, 80), getMiniDietDaySummary(pid, d)])
	dayLogs.value = lg
	summary.value = sm
}

onShow(async () => {
	booting.value = true
	try {
		await reload()
	} catch (e) {
		uni.showToast({ title: (e && e.msg) || '加载失败', icon: 'none' })
	} finally {
		booting.value = false
	}
})

function onDateChange(e) {
	selectedDate.value = e.detail.value || todayStr()
	refreshDay()
}

function setToday() {
	selectedDate.value = todayStr()
	refreshDay()
}

function openFoodLog(f) {
	sheet.mode = 'food'
	sheet.food = f
	sheet.mealType = inferMeal()
	sheet.amountG = f.defaultPortionG || 100
	sheet.note = ''
	sheet.show = true
}

function inferMeal() {
	const h = new Date().getHours()
	if (h < 10) return 'BREAKFAST'
	if (h < 14) return 'LUNCH'
	if (h < 21) return 'DINNER'
	return 'SNACK'
}

function onAmtChange(e) {
	sheet.amountG = Number(e.detail.value) || 100
}

function closeSheet() {
	sheet.show = false
}

async function submitFoodSheet() {
	const f = sheet.food
	if (!f || !profileId.value) return
	sheetBusy.value = true
	try {
		await addMiniDietLog({
			profileId: profileId.value,
			logDate: selectedDate.value,
			mealType: sheet.mealType,
			foodId: f.foodId,
			amountG: sheet.amountG,
			note: sheet.note.trim() || undefined,
			inputSource: 'LIBRARY'
		})
		uni.showToast({ title: '已记录', icon: 'success' })
		sheet.show = false
		await refreshDay()
		await reloadTrendOnly()
	} catch (err) {
		uni.showToast({ title: (err && err.msg) || '失败', icon: 'none' })
	} finally {
		sheetBusy.value = false
	}
}

function openManual() {
	sheet.mode = 'manual'
	sheet.mealType = inferMeal()
	sheet.manualName = ''
	sheet.manualKcal = ''
	sheet.manualP = ''
	sheet.manualF = ''
	sheet.manualC = ''
	sheet.manualAmt = '100'
	sheet.note = ''
	sheet.show = true
}

async function submitManual() {
	if (!profileId.value) return
	const k = parseFloat(sheet.manualKcal)
	if (!sheet.manualName.trim() || Number.isNaN(k)) {
		uni.showToast({ title: '请填写名称与热量', icon: 'none' })
		return
	}
	const amt = parseFloat(sheet.manualAmt) || 100
	sheetBusy.value = true
	try {
		const payload = {
			profileId: profileId.value,
			logDate: selectedDate.value,
			mealType: sheet.mealType,
			foodName: sheet.manualName.trim(),
			amountG: amt,
			kcal: k,
			proteinG: sheet.manualP ? parseFloat(sheet.manualP) : 0,
			fatG: sheet.manualF ? parseFloat(sheet.manualF) : 0,
			carbG: sheet.manualC ? parseFloat(sheet.manualC) : 0,
			note: sheet.note.trim() || undefined,
			inputSource: 'MANUAL'
		}
		await addMiniDietLog(payload)
		uni.showToast({ title: '已记录', icon: 'success' })
		sheet.show = false
		await refreshDay()
		await reloadTrendOnly()
	} catch (err) {
		uni.showToast({ title: (err && err.msg) || '失败', icon: 'none' })
	} finally {
		sheetBusy.value = false
	}
}

async function reloadTrendOnly() {
	if (!profileId.value) return
	trend.value = await getMiniDietTrend(profileId.value, 7)
}

function runPhotoRecognize() {
	photoHint.value = ''
	uni.chooseImage({
		count: 1,
		sizeType: ['compressed'],
		success: async (r) => {
			const path = r.tempFilePaths[0]
			try {
				uni.showLoading({ title: '识别中…' })
				const data = await recognizeMiniDietPhoto(path)
				photoHint.value = data.hint || ''
				const rawList = data.candidates || []
				sheet.candidates = rawList.map(normalizeDietFoodRow).filter((x) => x && x.foodId)
				sheet.recHint = data.hint || ''
				sheet.mode = 'recognize'
				sheet.show = true
			} catch (e) {
				uni.showToast({ title: (e && e.msg) || '识别失败', icon: 'none' })
			} finally {
				uni.hideLoading()
			}
		}
	})
}

function pickCandidate(f) {
	sheet.show = false
	openFoodLog(f)
}

function openEditLog(log) {
	if (!log || !log.logId) return
	sheet.mode = 'edit'
	sheet.editLogId = log.logId
	sheet.editFoodId = log.foodId
	sheet.editHasFood = !!(log.foodId)
	sheet.editFoodName = log.foodName || ''
	sheet.mealType = log.mealType || 'LUNCH'
	sheet.amountG = Math.round(Number(log.amountG)) || 100
	sheet.note = log.note || ''
	if (!sheet.editHasFood) {
		sheet.manualName = log.foodName || ''
		sheet.manualKcal = String(log.kcal ?? '')
		sheet.manualP = log.proteinG != null && log.proteinG !== '' ? String(log.proteinG) : ''
		sheet.manualF = log.fatG != null && log.fatG !== '' ? String(log.fatG) : ''
		sheet.manualC = log.carbG != null && log.carbG !== '' ? String(log.carbG) : ''
		sheet.manualAmt = String(log.amountG ?? '100')
	}
	sheet.show = true
}

async function submitEditLog(isLibrary) {
	if (!profileId.value || !sheet.editLogId) return
	sheetBusy.value = true
	try {
		if (isLibrary && sheet.editFoodId) {
			await updateMiniDietLog({
				logId: sheet.editLogId,
				profileId: profileId.value,
				logDate: selectedDate.value,
				mealType: sheet.mealType,
				foodId: sheet.editFoodId,
				amountG: sheet.amountG,
				note: sheet.note.trim() || undefined
			})
		} else {
			const k = parseFloat(sheet.manualKcal)
			if (!sheet.manualName.trim() || Number.isNaN(k)) {
				uni.showToast({ title: '请填写名称与热量', icon: 'none' })
				sheetBusy.value = false
				return
			}
			await updateMiniDietLog({
				logId: sheet.editLogId,
				profileId: profileId.value,
				logDate: selectedDate.value,
				mealType: sheet.mealType,
				foodId: null,
				foodName: sheet.manualName.trim(),
				kcal: k,
				proteinG: sheet.manualP ? parseFloat(sheet.manualP) : 0,
				fatG: sheet.manualF ? parseFloat(sheet.manualF) : 0,
				carbG: sheet.manualC ? parseFloat(sheet.manualC) : 0,
				amountG: parseFloat(sheet.manualAmt) || 100,
				note: sheet.note.trim() || undefined
			})
		}
		uni.showToast({ title: '已更新', icon: 'success' })
		sheet.show = false
		await refreshDay()
		await reloadTrendOnly()
	} catch (err) {
		uni.showToast({ title: (err && err.msg) || '失败', icon: 'none' })
	} finally {
		sheetBusy.value = false
	}
}

function openReportDetail(r) {
	reportDetail.value = r
}

function closeReportDetail() {
	reportDetail.value = null
}

async function removeLog(log) {
	uni.showModal({
		title: '删除记录',
		content: '确认删除？',
		success: async (res) => {
			if (!res.confirm || !profileId.value) return
			try {
				await deleteMiniDietLog(log.logId, profileId.value)
				await refreshDay()
				await reloadTrendOnly()
			} catch (e) {
				uni.showToast({ title: (e && e.msg) || '删除失败', icon: 'none' })
			}
		}
	})
}

function openGoal() {
	const g = goal.value
	goalForm.targetKcal = g.targetKcal ?? 2000
	goalForm.targetProteinG = String(g.targetProteinG ?? 65)
	goalForm.targetFatG = String(g.targetFatG ?? 60)
	goalForm.targetCarbG = String(g.targetCarbG ?? 250)
	goalForm.targetWaterMl = g.targetWaterMl ?? 1700
	goalSheet.value = true
}

async function submitGoal() {
	if (!profileId.value) return
	goalBusy.value = true
	try {
		await saveMiniDietGoal({
			profileId: profileId.value,
			targetKcal: Number(goalForm.targetKcal),
			targetProteinG: parseFloat(goalForm.targetProteinG),
			targetFatG: parseFloat(goalForm.targetFatG),
			targetCarbG: parseFloat(goalForm.targetCarbG),
			targetWaterMl: Number(goalForm.targetWaterMl)
		})
		uni.showToast({ title: '已保存', icon: 'success' })
		goalSheet.value = false
		goal.value = await getMiniDietGoal(profileId.value)
		await refreshDay()
	} catch (e) {
		uni.showToast({ title: (e && e.msg) || '失败', icon: 'none' })
	} finally {
		goalBusy.value = false
	}
}

async function saveCurrentReport() {
	if (!profileId.value || !summary.value) return
	const s = summary.value
	const title = `饮食报表 ${selectedDate.value}`
	const lines = [
		title,
		`当日热量 ${dayTotalKcal.value} kcal（目标 ${goal.value.targetKcal || '—'}）`,
		`蛋白质 ${s.totalProteinG ?? 0}g · 脂肪 ${s.totalFatG ?? 0}g · 碳水 ${s.totalCarbG ?? 0}g`,
		`近${trendDays.value}日均热量约 ${trendAvg.value} kcal`,
		'——',
		'由小程序自动生成，仅供参考，请结合自身情况与医嘱调整饮食。'
	]
	try {
		await saveMiniDietReport({
			profileId: profileId.value,
			periodStart: selectedDate.value,
			periodEnd: selectedDate.value,
			reportTitle: title,
			summaryText: lines.join('\n')
		})
		uni.showToast({ title: '报表已保存', icon: 'success' })
		reports.value = (await listMiniDietReports(profileId.value, 25)).map(normalizeReportRow).filter(Boolean)
	} catch (e) {
		uni.showToast({ title: (e && e.msg) || '保存失败', icon: 'none' })
	}
}

function goRec(recId) {
	if (!recId) return
	uni.navigateTo({ url: `/pages/recommendation/detail?id=${recId}` })
}

async function removeReport(r) {
	if (!profileId.value) return
	uni.showModal({
		title: '删除报表',
		content: '确认删除该快照？',
		success: async (res) => {
			if (!res.confirm) return
			try {
				await deleteMiniDietReport(r.reportId, profileId.value)
				reports.value = (await listMiniDietReports(profileId.value, 25)).map(normalizeReportRow).filter(Boolean)
			} catch (e) {
				uni.showToast({ title: (e && e.msg) || '失败', icon: 'none' })
			}
		}
	})
}
</script>

<style scoped>
.page {
	min-height: 100vh;
	padding-bottom: 40rpx;
	background: linear-gradient(180deg, #ecfdf5 0%, #f8fafc 35%, #f1f5f9 100%);
}
.hero {
	padding: 24rpx 24rpx 0;
}
.hero-inner {
	border-radius: 28rpx;
	padding: 32rpx 28rpx;
	background: linear-gradient(135deg, #0f766e 0%, #0d9488 45%, #14b8a6 100%);
	box-shadow: 0 20rpx 48rpx rgba(13, 148, 136, 0.35);
}
.hero-title {
	display: block;
	font-size: 42rpx;
	font-weight: 700;
	color: #fff;
}
.hero-sub {
	display: block;
	margin-top: 10rpx;
	font-size: 26rpx;
	color: rgba(255, 255, 255, 0.9);
}
.date-row {
	display: flex;
	align-items: center;
	gap: 16rpx;
	margin-top: 22rpx;
	flex-wrap: wrap;
}
.date-label {
	font-size: 24rpx;
	color: rgba(255, 255, 255, 0.9);
}
.date-pill {
	background: rgba(255, 255, 255, 0.22);
	padding: 12rpx 28rpx;
	border-radius: 999rpx;
	color: #fff;
	font-size: 26rpx;
}
.link {
	font-size: 26rpx;
	color: #fef9c3;
	text-decoration: underline;
}
.sync-banner {
	margin: 16rpx 24rpx 0;
	padding: 24rpx;
	background: rgba(255, 255, 255, 0.92);
	border-radius: 20rpx;
	border: 1rpx solid rgba(13, 148, 136, 0.2);
	box-shadow: 0 8rpx 28rpx rgba(15, 23, 42, 0.06);
}
.sync-title {
	display: block;
	font-size: 28rpx;
	font-weight: 700;
	color: #0f766e;
	margin-bottom: 12rpx;
}
.sync-line {
	display: block;
	font-size: 22rpx;
	color: #475569;
	line-height: 1.55;
	margin-top: 4rpx;
}
.load-card {
	margin: 20rpx 24rpx;
}
.muted {
	color: #64748b;
}
.summary-card {
	margin: 20rpx 24rpx;
	background: #fff;
	border-radius: 24rpx;
	padding: 28rpx;
	box-shadow: 0 12rpx 40rpx rgba(15, 23, 42, 0.08);
	display: flex;
	gap: 20rpx;
	align-items: center;
}
.ring-wrap {
	flex-shrink: 0;
}
.ring {
	width: 200rpx;
	height: 200rpx;
	border-radius: 50%;
	padding: 12rpx;
}
.ring-center {
	width: 100%;
	height: 100%;
	border-radius: 50%;
	background: #fff;
	display: flex;
	flex-direction: column;
	align-items: center;
	justify-content: center;
}
.ring-kcal {
	font-size: 40rpx;
	font-weight: 800;
	color: #0f172a;
}
.ring-sub {
	font-size: 20rpx;
	color: #64748b;
	margin-top: 6rpx;
}
.macro-block {
	flex: 1;
	min-width: 0;
}
.macro-row {
	margin-bottom: 16rpx;
}
.macro-name {
	font-size: 22rpx;
	color: #475569;
}
.macro-track {
	height: 12rpx;
	background: #e2e8f0;
	border-radius: 999rpx;
	margin: 6rpx 0;
	overflow: hidden;
}
.macro-fill {
	height: 100%;
	border-radius: 999rpx;
}
.macro-num {
	font-size: 20rpx;
	color: #64748b;
}
.tabs-scroll {
	white-space: nowrap;
	margin: 16rpx 0 8rpx;
	padding: 0 16rpx;
}
.tab-chip {
	display: inline-flex;
	padding: 12rpx 26rpx;
	margin: 0 8rpx;
	border-radius: 999rpx;
	background: #fff;
	font-size: 24rpx;
	color: #475569;
	box-shadow: 0 4rpx 14rpx rgba(15, 23, 42, 0.05);
}
.tab-on {
	background: linear-gradient(90deg, #0d9488, #14b8a6);
	color: #fff;
	font-weight: 600;
}
.search-wrap {
	margin: 8rpx 24rpx 0;
	display: flex;
	align-items: center;
	background: #fff;
	border-radius: 999rpx;
	padding: 0 24rpx;
	box-shadow: 0 6rpx 24rpx rgba(15, 23, 42, 0.06);
}
.search-icon {
	margin-right: 8rpx;
}
.search-input {
	flex: 1;
	height: 80rpx;
	font-size: 26rpx;
}
.section-head {
	display: flex;
	justify-content: space-between;
	align-items: flex-start;
	padding: 28rpx 28rpx 12rpx;
}
.section-title {
	font-size: 30rpx;
	font-weight: 700;
	color: #0f172a;
}
.section-titles {
	flex: 1;
	min-width: 0;
	padding-right: 12rpx;
}
.section-desc {
	display: block;
	font-size: 22rpx;
	color: #64748b;
	margin-top: 6rpx;
	line-height: 1.45;
}
.section-hint,
.mini-link {
	font-size: 24rpx;
	color: #0d9488;
}
.section-actions {
	display: flex;
	gap: 20rpx;
}
.grid {
	display: flex;
	flex-wrap: wrap;
	gap: 18rpx;
	padding: 0 20rpx;
}
.food-card {
	width: calc(50% - 9rpx);
	box-sizing: border-box;
	background: #fff;
	border-radius: 20rpx;
	padding: 20rpx;
	display: flex;
	gap: 12rpx;
	border-left: 8rpx solid #0d9488;
	box-shadow: 0 8rpx 28rpx rgba(15, 23, 42, 0.06);
}
.f-emoji {
	font-size: 40rpx;
}
.f-meta {
	flex: 1;
	min-width: 0;
}
.f-name {
	font-size: 26rpx;
	font-weight: 600;
	color: #0f172a;
}
.f-sub {
	display: block;
	margin-top: 6rpx;
	font-size: 22rpx;
	color: #64748b;
}
.quick-row {
	display: flex;
	gap: 16rpx;
	padding: 0 24rpx;
}
.q-btn {
	flex: 1;
	font-size: 26rpx;
	border-radius: 18rpx;
	border: none;
	padding: 20rpx;
}
.q-btn.photo {
	background: #fff7ed;
	color: #c2410c;
}
.q-btn.report {
	background: #eef2ff;
	color: #4338ca;
}
.photo-hint {
	display: block;
	padding: 12rpx 28rpx;
	font-size: 22rpx;
	color: #64748b;
	line-height: 1.5;
}
.empty {
	text-align: center;
	padding: 28rpx;
	color: #64748b;
	font-size: 26rpx;
}
.empty.soft {
	margin: 0 24rpx;
	background: rgba(255, 255, 255, 0.6);
	border-radius: 16rpx;
}
.log-list {
	padding: 0 24rpx;
}
.log-card {
	display: flex;
	align-items: center;
	background: #fff;
	border-radius: 18rpx;
	padding: 20rpx;
	margin-bottom: 14rpx;
	box-shadow: 0 6rpx 22rpx rgba(15, 23, 42, 0.05);
}
.log-left {
	flex: 1;
	min-width: 0;
}
.log-tags {
	display: flex;
	flex-wrap: wrap;
	align-items: center;
	gap: 8rpx;
	margin-bottom: 6rpx;
}
.meal-tag {
	display: inline-block;
	font-size: 20rpx;
	padding: 4rpx 12rpx;
	border-radius: 8rpx;
	background: #ccfbf1;
	color: #0f766e;
}
.src-tag {
	font-size: 20rpx;
	padding: 4rpx 10rpx;
	border-radius: 8rpx;
	background: #e0e7ff;
	color: #4338ca;
}
.log-title {
	font-size: 28rpx;
	font-weight: 600;
	color: #0f172a;
}
.log-sub {
	display: block;
	margin-top: 6rpx;
	font-size: 22rpx;
	color: #64748b;
}
.log-del {
	color: #ef4444;
	font-size: 24rpx;
	padding: 8rpx;
}
.trend {
	display: flex;
	align-items: flex-end;
	justify-content: space-between;
	padding: 0 32rpx 24rpx;
	gap: 8rpx;
}
.trend-col {
	flex: 1;
	display: flex;
	flex-direction: column;
	align-items: center;
}
.trend-bar {
	width: 100%;
	max-width: 48rpx;
	border-radius: 8rpx 8rpx 0 0;
	min-height: 8rpx;
}
.trend-d {
	font-size: 20rpx;
	color: #64748b;
	margin-top: 8rpx;
}
.rec-scroll {
	white-space: nowrap;
	padding: 0 16rpx 8rpx;
}
.rec-card {
	display: inline-block;
	width: 280rpx;
	margin: 0 10rpx;
	padding: 22rpx;
	background: #fff;
	border-radius: 20rpx;
	box-shadow: 0 8rpx 28rpx rgba(15, 23, 42, 0.06);
	vertical-align: top;
}
.rec-title {
	font-size: 26rpx;
	font-weight: 600;
	color: #0f172a;
}
.rec-sum {
	display: block;
	margin-top: 10rpx;
	font-size: 22rpx;
	color: #64748b;
	line-height: 1.4;
}
.rep-list {
	padding: 0 24rpx 20rpx;
}
.rep-card {
	display: flex;
	align-items: center;
	background: #fff;
	border-radius: 16rpx;
	padding: 20rpx;
	margin-bottom: 12rpx;
}
.rep-main {
	flex: 1;
	min-width: 0;
}
.rep-t {
	font-size: 26rpx;
	font-weight: 600;
	color: #0f172a;
}
.rep-d {
	display: block;
	margin-top: 6rpx;
	font-size: 22rpx;
	color: #64748b;
}
.rep-del {
	color: #ef4444;
	font-size: 24rpx;
}
.rep-detail-meta {
	display: block;
	font-size: 24rpx;
	color: #64748b;
	margin-bottom: 16rpx;
}
.rep-detail-scroll {
	max-height: 50vh;
	margin-bottom: 16rpx;
}
.rep-detail-text {
	font-size: 26rpx;
	color: #334155;
	line-height: 1.65;
	white-space: pre-wrap;
}
.mask {
	position: fixed;
	inset: 0;
	background: rgba(15, 23, 42, 0.45);
	z-index: 200;
}
.sheet {
	position: fixed;
	left: 0;
	right: 0;
	bottom: 0;
	z-index: 201;
	background: #fff;
	border-radius: 28rpx 28rpx 0 0;
	padding: 24rpx 32rpx calc(28rpx + env(safe-area-inset-bottom));
	max-height: 85vh;
	overflow-y: auto;
	box-shadow: 0 -12rpx 40rpx rgba(15, 23, 42, 0.12);
}
.sheet.tall {
	max-height: 88vh;
}
.sheet-title {
	font-size: 32rpx;
	font-weight: 700;
	color: #0f172a;
	margin-bottom: 16rpx;
}
.field {
	margin-bottom: 16rpx;
}
.field-lbl {
	font-size: 24rpx;
	color: #64748b;
	margin-bottom: 8rpx;
}
.meal-pick {
	display: flex;
	flex-wrap: wrap;
	gap: 12rpx;
	margin-bottom: 16rpx;
}
.meal-chip {
	padding: 10rpx 22rpx;
	border-radius: 999rpx;
	background: #f1f5f9;
	font-size: 24rpx;
	color: #475569;
}
.meal-on {
	background: #ccfbf1;
	color: #0f766e;
	font-weight: 600;
}
.sheet-note,
.sheet-in {
	width: 100%;
	box-sizing: border-box;
	padding: 20rpx;
	margin-bottom: 14rpx;
	background: #f8fafc;
	border-radius: 14rpx;
	font-size: 28rpx;
	border: 1rpx solid #e2e8f0;
}
.sheet-btn {
	border: none;
	border-radius: 999rpx;
	padding: 22rpx;
	font-size: 28rpx;
	font-weight: 600;
	margin-top: 8rpx;
}
.sheet-btn.primary {
	background: linear-gradient(90deg, #0f766e, #0d9488);
	color: #fff;
}
.sheet-btn.ghost {
	background: #f1f5f9;
	color: #475569;
}
.hint-block {
	font-size: 24rpx;
	color: #64748b;
	line-height: 1.5;
	margin-bottom: 16rpx;
}
.cand {
	display: flex;
	gap: 14rpx;
	padding: 18rpx;
	background: #f8fafc;
	border-radius: 16rpx;
	margin-bottom: 12rpx;
	align-items: center;
}
.cand-ico {
	font-size: 36rpx;
}
.cand-meta {
	flex: 1;
	min-width: 0;
}
.cand-name {
	font-size: 28rpx;
	font-weight: 600;
}
.cand-sub {
	font-size: 22rpx;
	color: #64748b;
}
.card {
	background: #fff;
	border-radius: 16rpx;
	padding: 24rpx;
}
</style>
