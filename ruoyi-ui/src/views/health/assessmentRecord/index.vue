<template>
  <div class="app-container">
    <el-form v-show="showSearch" ref="queryForm" :model="queryParams" size="small" :inline="true" label-width="96px">
      <el-form-item label="用户昵称" prop="profileNickName">
        <el-input v-model="queryParams.profileNickName" placeholder="模糊" clearable style="width: 160px" @keyup.enter.native="handleQuery" />
      </el-form-item>
      <el-form-item label="手机号" prop="profilePhonenumber">
        <el-input v-model="queryParams.profilePhonenumber" placeholder="模糊" clearable style="width: 140px" @keyup.enter.native="handleQuery" />
      </el-form-item>
      <el-form-item label="档案ID" prop="profileId">
        <el-input-number v-model="queryParams.profileId" :min="1" :controls="false" style="width: 130px" @keyup.enter.native="handleQuery" />
      </el-form-item>
      <el-form-item label="方法名称" prop="methodName">
        <el-input v-model="queryParams.methodName" placeholder="模糊" clearable style="width: 140px" @keyup.enter.native="handleQuery" />
      </el-form-item>
      <el-form-item label="结果等级" prop="resultLevel">
        <el-select v-model="queryParams.resultLevel" placeholder="全部" clearable style="width: 120px">
          <el-option label="正常" value="ok" />
          <el-option label="关注" value="warn" />
          <el-option label="风险" value="risk" />
        </el-select>
      </el-form-item>
      <el-form-item label="评估时间" prop="timeRange">
        <el-date-picker
          v-model="timeRange"
          type="datetimerange"
          value-format="yyyy-MM-dd HH:mm:ss"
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
      <right-toolbar :show-search.sync="showSearch" @queryTable="getList" />
    </el-row>

    <el-table v-loading="loading" :data="list">
      <el-table-column label="记录ID" prop="recordId" width="88" />
      <el-table-column label="用户昵称" prop="profileNickName" min-width="100" show-overflow-tooltip />
      <el-table-column label="手机号" prop="profilePhonenumber" width="118" show-overflow-tooltip />
      <el-table-column label="档案ID" prop="profileId" width="88" />
      <el-table-column label="评估方法" prop="methodName" min-width="120" show-overflow-tooltip />
      <el-table-column label="摘要" prop="summary" min-width="140" show-overflow-tooltip />
      <el-table-column label="等级" prop="resultLevel" width="80">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.resultLevel === 'ok'" type="success" size="small">正常</el-tag>
          <el-tag v-else-if="scope.row.resultLevel === 'warn'" type="warning" size="small">关注</el-tag>
          <el-tag v-else type="danger" size="small">风险</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="评估时间" prop="createTime" width="165" />
      <el-table-column label="操作" width="90" align="center">
        <template slot-scope="scope">
          <el-button v-hasPermi="['health:assessRecord:query']" size="mini" type="text" icon="el-icon-view" @click="showDetail(scope.row)">详情</el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination v-show="total > 0" :total="total" :page.sync="queryParams.pageNum" :limit.sync="queryParams.pageSize" @pagination="getList" />

    <el-dialog title="评估详情" :visible.sync="detailOpen" width="640px" append-to-body>
      <div v-if="detail" class="detail-box">
        <p><b>用户</b>：{{ detail.profileNickName || '-' }} / {{ detail.profilePhonenumber || '-' }}（档案 {{ detail.profileId }}）</p>
        <p><b>方法</b>：{{ detail.methodName }}</p>
        <p><b>摘要</b>：{{ detail.summary }}</p>
        <p><b>详情</b></p>
        <pre class="detail-pre">{{ detail.detail }}</pre>
        <p class="mt8"><b>时间</b>：{{ detail.createTime }}</p>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listAssessmentRecord, getAssessmentRecord } from '@/api/health/assessmentRecord'

export default {
  name: 'HealthAssessmentRecord',
  data() {
    return {
      loading: true,
      showSearch: true,
      total: 0,
      list: [],
      timeRange: [],
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        profileId: null,
        profileNickName: undefined,
        profilePhonenumber: undefined,
        methodName: undefined,
        resultLevel: undefined,
        beginCreateTime: undefined,
        endCreateTime: undefined
      },
      detailOpen: false,
      detail: null
    }
  },
  created() {
    this.getList()
  },
  methods: {
    syncTimeRange() {
      if (this.timeRange && this.timeRange.length === 2) {
        this.queryParams.beginCreateTime = this.timeRange[0]
        this.queryParams.endCreateTime = this.timeRange[1]
      } else {
        this.queryParams.beginCreateTime = undefined
        this.queryParams.endCreateTime = undefined
      }
    },
    getList() {
      this.syncTimeRange()
      this.loading = true
      listAssessmentRecord(this.queryParams).then(res => {
        this.list = res.rows
        this.total = res.total
        this.loading = false
      })
    },
    handleQuery() {
      this.queryParams.pageNum = 1
      this.getList()
    },
    resetQuery() {
      this.timeRange = []
      this.queryParams.profileId = null
      this.queryParams.profileNickName = undefined
      this.queryParams.profilePhonenumber = undefined
      this.queryParams.methodName = undefined
      this.queryParams.resultLevel = undefined
      this.queryParams.beginCreateTime = undefined
      this.queryParams.endCreateTime = undefined
      this.resetForm('queryForm')
      this.handleQuery()
    },
    showDetail(row) {
      getAssessmentRecord(row.recordId).then(res => {
        this.detail = res.data
        this.detailOpen = true
      })
    }
  }
}
</script>

<style scoped>
.detail-box p { margin: 8px 0; line-height: 1.6; color: #606266; }
.mt8 { margin-top: 12px; }
.detail-pre { white-space: pre-wrap; margin: 0; font-family: inherit; font-size: 13px; color: #606266; background: #f5f7fa; padding: 12px; border-radius: 6px; }
</style>
