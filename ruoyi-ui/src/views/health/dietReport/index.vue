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
      <el-form-item label="保存时间" prop="dateRange">
        <el-date-picker
          v-model="dateRange"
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
      <el-col :span="1.5">
        <el-button v-hasPermi="['health:dietReport:remove']" type="danger" plain icon="el-icon-delete" size="mini" :disabled="multiple" @click="handleDelete()">删除</el-button>
      </el-col>
      <right-toolbar :show-search.sync="showSearch" @queryTable="getList" />
    </el-row>

    <el-table v-loading="loading" :data="reportList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="报表ID" prop="reportId" width="88" />
      <el-table-column label="昵称" prop="profileNickName" min-width="100" show-overflow-tooltip />
      <el-table-column label="手机号" prop="profilePhonenumber" width="120" show-overflow-tooltip />
      <el-table-column label="标题" prop="reportTitle" min-width="140" show-overflow-tooltip />
      <el-table-column label="区间" min-width="200">
        <template slot-scope="scope">
          <span>{{ scope.row.periodStart }} ~ {{ scope.row.periodEnd }}</span>
        </template>
      </el-table-column>
      <el-table-column label="保存时间" prop="createTime" width="165" />
      <el-table-column label="操作" align="center" width="120">
        <template slot-scope="scope">
          <el-button v-hasPermi="['health:dietReport:query']" size="mini" type="text" icon="el-icon-view" @click="handleView(scope.row)">详情</el-button>
          <el-button v-hasPermi="['health:dietReport:remove']" size="mini" type="text" icon="el-icon-delete" @click="handleDelete(scope.row)">删除</el-button>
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

    <el-dialog title="报表详情" :visible.sync="detailOpen" width="720px" append-to-body>
      <template v-if="detail">
        <el-descriptions :column="1" border size="small">
          <el-descriptions-item label="报表ID">{{ detail.reportId }}</el-descriptions-item>
          <el-descriptions-item label="用户">{{ detail.profileNickName || '—' }} / {{ detail.profilePhonenumber || '—' }}</el-descriptions-item>
          <el-descriptions-item label="标题">{{ detail.reportTitle }}</el-descriptions-item>
          <el-descriptions-item label="统计区间">{{ detail.periodStart }} ~ {{ detail.periodEnd }}</el-descriptions-item>
          <el-descriptions-item label="保存时间">{{ detail.createTime }}</el-descriptions-item>
        </el-descriptions>
        <div class="summary-block">
          <pre class="summary-pre">{{ detail.summaryText || '无摘要' }}</pre>
        </div>
      </template>
      <div slot="footer" class="dialog-footer">
        <el-button @click="detailOpen = false">关 闭</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listHealthDietReport, getHealthDietReport, delHealthDietReport } from '@/api/health/dietReport'

export default {
  name: 'HealthDietReportAdmin',
  data() {
    return {
      loading: true,
      ids: [],
      single: true,
      multiple: true,
      showSearch: true,
      total: 0,
      reportList: [],
      dateRange: [],
      detailOpen: false,
      detail: null,
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        profileId: null,
        profileNickName: undefined,
        profilePhonenumber: undefined,
        beginCreateTime: undefined,
        endCreateTime: undefined
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    syncRange() {
      if (this.dateRange && this.dateRange.length === 2) {
        this.queryParams.beginCreateTime = this.dateRange[0]
        this.queryParams.endCreateTime = this.dateRange[1]
      } else {
        this.queryParams.beginCreateTime = undefined
        this.queryParams.endCreateTime = undefined
      }
    },
    getList() {
      this.syncRange()
      this.loading = true
      listHealthDietReport(this.queryParams).then(res => {
        this.reportList = res.rows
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
      this.queryParams.beginCreateTime = undefined
      this.queryParams.endCreateTime = undefined
      this.resetForm('queryForm')
      this.handleQuery()
    },
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.reportId)
      this.single = selection.length !== 1
      this.multiple = !selection.length
    },
    handleView(row) {
      getHealthDietReport(row.reportId).then(res => {
        this.detail = res.data
        this.detailOpen = true
      })
    },
    handleDelete(row) {
      const reportIds = row && row.reportId ? row.reportId : this.ids
      this.$modal.confirm('是否确认删除报表？').then(() => delHealthDietReport(reportIds)).then(() => {
        this.getList()
        this.$modal.msgSuccess('删除成功')
      }).catch(() => {})
    }
  }
}
</script>

<style scoped>
.summary-block { margin-top: 16px; max-height: 400px; overflow: auto; }
.summary-pre {
  white-space: pre-wrap;
  word-break: break-word;
  font-size: 13px;
  line-height: 1.6;
  margin: 0;
  padding: 12px;
  background: #f8f9fb;
  border-radius: 6px;
}
</style>
