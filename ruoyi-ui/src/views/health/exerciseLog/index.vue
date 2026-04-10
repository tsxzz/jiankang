<template>
  <div class="app-container">
    <el-form v-show="showSearch" ref="queryForm" :model="queryParams" size="small" :inline="true" label-width="96px">
      <el-form-item label="用户昵称" prop="profileNickName">
        <el-input v-model="queryParams.profileNickName" placeholder="模糊" clearable style="width: 200px" @keyup.enter.native="handleQuery" />
      </el-form-item>
      <el-form-item label="手机号" prop="profilePhonenumber">
        <el-input v-model="queryParams.profilePhonenumber" placeholder="模糊" clearable style="width: 160px" @keyup.enter.native="handleQuery" />
      </el-form-item>
      <el-form-item label="档案ID" prop="profileId">
        <el-input-number v-model="queryParams.profileId" :min="1" :controls="false" placeholder="可选" style="width: 140px" />
      </el-form-item>
      <el-form-item label="项目ID" prop="exerciseId">
        <el-input-number v-model="queryParams.exerciseId" :min="1" :controls="false" placeholder="可选" style="width: 140px" />
      </el-form-item>
      <el-form-item label="运动日期" prop="dateRange">
        <el-date-picker
          v-model="dateRange"
          type="daterange"
          value-format="yyyy-MM-dd"
          range-separator="-"
          start-placeholder="开始"
          end-placeholder="结束"
          size="small"
        />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button v-hasPermi="['health:exerciseLog:remove']" type="danger" plain icon="el-icon-delete" size="mini" :disabled="multiple" @click="handleDelete()">删除</el-button>
      </el-col>
      <right-toolbar :show-search.sync="showSearch" @queryTable="getList" />
    </el-row>

    <el-table v-loading="loading" :data="logList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="记录ID" prop="logId" width="88" />
      <el-table-column label="昵称" prop="profileNickName" min-width="100" show-overflow-tooltip />
      <el-table-column label="手机号" prop="profilePhonenumber" width="120" show-overflow-tooltip />
      <el-table-column label="档案ID" prop="profileId" width="88" />
      <el-table-column label="运动" prop="exerciseName" min-width="110" show-overflow-tooltip />
      <el-table-column label="分类" prop="category" width="88">
        <template slot-scope="scope">
          <span>{{ catLabel(scope.row.category) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="日期" prop="logDate" width="110" />
      <el-table-column label="时长(分)" prop="durationMin" width="88" />
      <el-table-column label="估算千卡" prop="kcalEstimated" width="92" />
      <el-table-column label="备注" prop="note" min-width="100" show-overflow-tooltip />
      <el-table-column label="操作" align="center" width="120" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button v-hasPermi="['health:exerciseLog:query']" size="mini" type="text" icon="el-icon-view" @click="handleView(scope.row)">详情</el-button>
          <el-button v-hasPermi="['health:exerciseLog:remove']" size="mini" type="text" icon="el-icon-delete" @click="handleDelete(scope.row)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination
      v-show="total > 0"
      :total="total"
      :page.sync="queryParams.pageNum"
      :limit.sync="queryParams.pageSize"
      @pagination="getList"
    />

    <el-dialog title="打卡详情" :visible.sync="detailOpen" width="560px" append-to-body>
      <el-descriptions v-if="detail" :column="1" border size="small">
        <el-descriptions-item label="记录ID">{{ detail.logId }}</el-descriptions-item>
        <el-descriptions-item label="用户">{{ detail.profileNickName || '—' }} / {{ detail.profilePhonenumber || '—' }}</el-descriptions-item>
        <el-descriptions-item label="档案ID">{{ detail.profileId }}</el-descriptions-item>
        <el-descriptions-item label="运动">{{ (detail.iconTag || '') + ' ' + (detail.exerciseName || '') }}</el-descriptions-item>
        <el-descriptions-item label="日期">{{ detail.logDate }}</el-descriptions-item>
        <el-descriptions-item label="时长">{{ detail.durationMin }} 分钟</el-descriptions-item>
        <el-descriptions-item label="估算消耗">{{ detail.kcalEstimated != null ? detail.kcalEstimated : '—' }} 千卡</el-descriptions-item>
        <el-descriptions-item label="备注">{{ detail.note || '—' }}</el-descriptions-item>
        <el-descriptions-item label="创建时间">{{ detail.createTime || '—' }}</el-descriptions-item>
      </el-descriptions>
      <div slot="footer" class="dialog-footer">
        <el-button @click="detailOpen = false">关 闭</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listHealthExerciseLog, getHealthExerciseLog, delHealthExerciseLog } from '@/api/health/exerciseLog'

export default {
  name: 'HealthExerciseLogAdmin',
  data() {
    return {
      loading: true,
      ids: [],
      single: true,
      multiple: true,
      showSearch: true,
      total: 0,
      logList: [],
      dateRange: [],
      detailOpen: false,
      detail: null,
      catOptions: [
        { label: '有氧', value: 'AEROBIC' },
        { label: '力量', value: 'STRENGTH' },
        { label: '柔韧', value: 'FLEX' },
        { label: '球类', value: 'BALL' },
        { label: '休闲', value: 'LEISURE' }
      ],
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        profileId: null,
        exerciseId: null,
        profileNickName: undefined,
        profilePhonenumber: undefined,
        beginLogDate: undefined,
        endLogDate: undefined
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    catLabel(v) {
      const o = this.catOptions.find(x => x.value === v)
      return o ? o.label : v
    },
    syncDateRange() {
      if (this.dateRange && this.dateRange.length === 2) {
        this.queryParams.beginLogDate = this.dateRange[0]
        this.queryParams.endLogDate = this.dateRange[1]
      } else {
        this.queryParams.beginLogDate = undefined
        this.queryParams.endLogDate = undefined
      }
    },
    getList() {
      this.syncDateRange()
      this.loading = true
      listHealthExerciseLog(this.queryParams).then(res => {
        this.logList = res.rows
        this.total = res.total
        this.loading = false
      })
    },
    handleQuery() {
      this.queryParams.pageNum = 1
      this.getList()
    },
    resetQuery() {
      this.dateRange = []
      this.queryParams.profileNickName = undefined
      this.queryParams.profilePhonenumber = undefined
      this.queryParams.profileId = null
      this.queryParams.exerciseId = null
      this.queryParams.beginLogDate = undefined
      this.queryParams.endLogDate = undefined
      this.resetForm('queryForm')
      this.handleQuery()
    },
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.logId)
      this.single = selection.length !== 1
      this.multiple = !selection.length
    },
    handleView(row) {
      getHealthExerciseLog(row.logId).then(res => {
        this.detail = res.data
        this.detailOpen = true
      })
    },
    handleDelete(row) {
      const logIds = row && row.logId ? row.logId : this.ids
      this.$modal.confirm('是否确认删除运动打卡记录？').then(() => delHealthExerciseLog(logIds)).then(() => {
        this.getList()
        this.$modal.msgSuccess('删除成功')
      }).catch(() => {})
    }
  }
}
</script>
