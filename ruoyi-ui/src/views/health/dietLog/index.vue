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
      <el-form-item label="餐次" prop="mealType">
        <el-select v-model="queryParams.mealType" placeholder="全部" clearable style="width: 130px">
          <el-option v-for="o in mealOptions" :key="o.value" :label="o.label" :value="o.value" />
        </el-select>
      </el-form-item>
      <el-form-item label="用餐日期" prop="dateRange">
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
        <el-button v-hasPermi="['health:dietLog:remove']" type="danger" plain icon="el-icon-delete" size="mini" :disabled="multiple" @click="handleDelete()">删除</el-button>
      </el-col>
      <right-toolbar :show-search.sync="showSearch" @queryTable="getList" />
    </el-row>

    <el-table v-loading="loading" :data="logList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="记录ID" prop="logId" width="88" />
      <el-table-column label="昵称" prop="profileNickName" min-width="100" show-overflow-tooltip />
      <el-table-column label="手机号" prop="profilePhonenumber" width="120" show-overflow-tooltip />
      <el-table-column label="日期" prop="logDate" width="110" />
      <el-table-column label="餐次" prop="mealType" width="96">
        <template slot-scope="scope">
          <span>{{ mealLabel(scope.row.mealType) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="食物" prop="foodName" min-width="110" show-overflow-tooltip />
      <el-table-column label="份量g" prop="amountG" width="80" />
      <el-table-column label="千卡" prop="kcal" width="80" />
      <el-table-column label="来源" prop="inputSource" width="100" />
      <el-table-column label="操作" align="center" width="120">
        <template slot-scope="scope">
          <el-button v-hasPermi="['health:dietLog:query']" size="mini" type="text" icon="el-icon-view" @click="handleView(scope.row)">详情</el-button>
          <el-button v-hasPermi="['health:dietLog:remove']" size="mini" type="text" icon="el-icon-delete" @click="handleDelete(scope.row)">删除</el-button>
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

    <el-dialog title="饮食记录详情" :visible.sync="detailOpen" width="620px" append-to-body>
      <el-descriptions v-if="detail" :column="1" border size="small">
        <el-descriptions-item label="记录ID">{{ detail.logId }}</el-descriptions-item>
        <el-descriptions-item label="用户">{{ detail.profileNickName || '—' }} / {{ detail.profilePhonenumber || '—' }}</el-descriptions-item>
        <el-descriptions-item label="餐次">{{ mealLabel(detail.mealType) }}</el-descriptions-item>
        <el-descriptions-item label="食物">{{ detail.foodName }}</el-descriptions-item>
        <el-descriptions-item label="关联库">{{ detail.foodLibraryName || '—' }}</el-descriptions-item>
        <el-descriptions-item label="营养">{{ detail.kcal }} kcal · 蛋{{ detail.proteinG }} 脂{{ detail.fatG }} 碳{{ detail.carbG }}（g）</el-descriptions-item>
        <el-descriptions-item label="照片" v-if="detail.photoUrl">
          <el-link :href="detail.photoUrl" target="_blank" type="primary">查看图片</el-link>
        </el-descriptions-item>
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
import { listHealthDietLog, getHealthDietLog, delHealthDietLog } from '@/api/health/dietLog'

export default {
  name: 'HealthDietLogAdmin',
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
      mealOptions: [
        { label: '早餐', value: 'BREAKFAST' },
        { label: '午餐', value: 'LUNCH' },
        { label: '晚餐', value: 'DINNER' },
        { label: '加餐', value: 'SNACK' }
      ],
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        profileId: null,
        profileNickName: undefined,
        profilePhonenumber: undefined,
        mealType: undefined,
        beginLogDate: undefined,
        endLogDate: undefined
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    mealLabel(v) {
      const o = this.mealOptions.find(x => x.value === v)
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
      listHealthDietLog(this.queryParams).then(res => {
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
      this.queryParams.mealType = undefined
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
      getHealthDietLog(row.logId).then(res => {
        this.detail = res.data
        this.detailOpen = true
      })
    },
    handleDelete(row) {
      const logIds = row && row.logId ? row.logId : this.ids
      this.$modal.confirm('是否确认删除饮食记录？').then(() => delHealthDietLog(logIds)).then(() => {
        this.getList()
        this.$modal.msgSuccess('删除成功')
      }).catch(() => {})
    }
  }
}
</script>
