<template>
  <div class="app-container">
    <el-form v-show="showSearch" ref="queryForm" :model="queryParams" size="small" :inline="true" label-width="96px">
      <el-form-item label="用户昵称" prop="profileNickName">
        <el-input v-model="queryParams.profileNickName" placeholder="模糊，按小程序档案昵称" clearable style="width: 200px" @keyup.enter.native="handleQuery" />
      </el-form-item>
      <el-form-item label="手机号" prop="profilePhonenumber">
        <el-input v-model="queryParams.profilePhonenumber" placeholder="模糊" clearable style="width: 160px" @keyup.enter.native="handleQuery" />
      </el-form-item>
      <el-form-item label="档案ID" prop="profileId">
        <el-input-number v-model="queryParams.profileId" :min="1" :controls="false" placeholder="可选精确" style="width: 140px" @keyup.enter.native="handleQuery" />
      </el-form-item>
      <el-form-item label="测量日期" prop="dateRange">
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
        <el-button v-hasPermi="['health:data:add']" type="primary" plain icon="el-icon-plus" size="mini" @click="handleAdd">新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button v-hasPermi="['health:data:edit']" type="success" plain icon="el-icon-edit" size="mini" :disabled="single" @click="handleUpdate()">修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button v-hasPermi="['health:data:remove']" type="danger" plain icon="el-icon-delete" size="mini" :disabled="multiple" @click="handleDelete()">删除</el-button>
      </el-col>
      <right-toolbar :show-search.sync="showSearch" @queryTable="getList" />
    </el-row>

    <el-table v-loading="loading" :data="dataList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="记录ID" prop="dataId" width="88" />
      <el-table-column label="用户昵称" prop="profileNickName" min-width="110" show-overflow-tooltip />
      <el-table-column label="手机号" prop="profilePhonenumber" width="120" show-overflow-tooltip />
      <el-table-column label="档案ID" prop="profileId" width="88" />
      <el-table-column label="测量日期" prop="recordDate" width="120" />
      <el-table-column label="体重(kg)" prop="weight" width="100" />
      <el-table-column label="血压" width="110">
        <template slot-scope="scope">
          <span v-if="scope.row.bpHigh != null && scope.row.bpLow != null">{{ scope.row.bpHigh }}/{{ scope.row.bpLow }}</span>
          <span v-else>-</span>
        </template>
      </el-table-column>
      <el-table-column label="备注" prop="remark" min-width="100" show-overflow-tooltip />
      <el-table-column label="更新时间" prop="updateTime" width="165" />
      <el-table-column label="操作" align="center" width="140" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button v-hasPermi="['health:data:edit']" size="mini" type="text" icon="el-icon-edit" @click="handleUpdate(scope.row)">修改</el-button>
          <el-button v-hasPermi="['health:data:remove']" size="mini" type="text" icon="el-icon-delete" @click="handleDelete(scope.row)">删除</el-button>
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

    <el-dialog :title="title" :visible.sync="open" width="580px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="108px">
        <el-form-item v-if="form.dataId != null" label="记录ID">
          <el-input v-model="form.dataId" disabled />
        </el-form-item>
        <el-form-item label="用户档案" prop="profileId">
          <el-select
            v-model="form.profileId"
            filterable
            remote
            clearable
            reserve-keyword
            placeholder="输入昵称搜索小程序用户"
            :remote-method="remoteSearchProfile"
            :loading="profileLoading"
            style="width: 100%"
            @focus="onProfileSelectFocus"
          >
            <el-option
              v-for="p in profileOptions"
              :key="p.profileId"
              :label="formatProfileOption(p)"
              :value="p.profileId"
            />
          </el-select>
        </el-form-item>
        <el-form-item label="测量日期" prop="recordDate">
          <el-date-picker v-model="form.recordDate" type="date" value-format="yyyy-MM-dd" placeholder="选择日期" style="width: 100%" />
        </el-form-item>
        <el-form-item label="体重(kg)" prop="weight">
          <el-input-number v-model="form.weight" :precision="2" :step="0.1" :min="0" :max="500" controls-position="right" style="width: 100%" />
        </el-form-item>
        <el-form-item label="收缩压" prop="bpHigh">
          <el-input-number v-model="form.bpHigh" :min="0" :max="300" controls-position="right" placeholder="可选" style="width: 100%" />
        </el-form-item>
        <el-form-item label="舒张压" prop="bpLow">
          <el-input-number v-model="form.bpLow" :min="0" :max="200" controls-position="right" placeholder="可选" style="width: 100%" />
        </el-form-item>
        <el-form-item label="备注" prop="remark">
          <el-input v-model="form.remark" type="textarea" maxlength="500" />
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listHealthData, getHealthData, delHealthData, addHealthData, updateHealthData } from '@/api/health/data'
import { listHealthProfile } from '@/api/health/profile'

export default {
  name: 'HealthDataAdmin',
  data() {
    return {
      loading: true,
      ids: [],
      single: true,
      multiple: true,
      showSearch: true,
      total: 0,
      dataList: [],
      title: '',
      open: false,
      dateRange: [],
      profileOptions: [],
      profileLoading: false,
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        profileId: null,
        profileNickName: undefined,
        profilePhonenumber: undefined,
        beginRecordDate: undefined,
        endRecordDate: undefined
      },
      form: {},
      rules: {
        profileId: [{ required: true, message: '请选择用户档案', trigger: 'change' }],
        recordDate: [{ required: true, message: '测量日期不能为空', trigger: 'change' }]
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    formatProfileOption(p) {
      if (!p) return ''
      const phone = p.phonenumber ? ` · ${p.phonenumber}` : ''
      return `#${p.profileId} ${p.nickName || '未命名'}${phone}`
    },
    remoteSearchProfile(query) {
      this.profileLoading = true
      const q = (query || '').trim()
      const onlyDigits = q.length >= 3 && /^\d+$/.test(q)
      listHealthProfile({
        pageNum: 1,
        pageSize: 40,
        nickName: onlyDigits ? undefined : (q || undefined),
        phonenumber: onlyDigits ? q : undefined
      }).then(res => {
        this.profileOptions = res.rows || []
        this.profileLoading = false
      }).catch(() => {
        this.profileLoading = false
      })
    },
    onProfileSelectFocus() {
      if (!this.profileOptions || this.profileOptions.length === 0) {
        this.remoteSearchProfile('')
      }
    },
    syncDateRangeToQuery() {
      if (this.dateRange && this.dateRange.length === 2) {
        this.queryParams.beginRecordDate = this.dateRange[0]
        this.queryParams.endRecordDate = this.dateRange[1]
      } else {
        this.queryParams.beginRecordDate = undefined
        this.queryParams.endRecordDate = undefined
      }
    },
    getList() {
      this.syncDateRangeToQuery()
      this.loading = true
      listHealthData(this.queryParams).then(response => {
        this.dataList = response.rows
        this.total = response.total
        this.loading = false
      })
    },
    cancel() {
      this.open = false
      this.reset()
    },
    reset() {
      this.profileOptions = []
      this.form = {
        dataId: undefined,
        profileId: undefined,
        recordDate: undefined,
        weight: undefined,
        bpHigh: undefined,
        bpLow: undefined,
        remark: undefined
      }
      this.resetForm('form')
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
      this.queryParams.beginRecordDate = undefined
      this.queryParams.endRecordDate = undefined
      this.resetForm('queryForm')
      this.handleQuery()
    },
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.dataId)
      this.single = selection.length !== 1
      this.multiple = !selection.length
    },
    handleAdd() {
      this.reset()
      this.open = true
      this.title = '新增健康数据'
      this.$nextTick(() => {
        this.remoteSearchProfile('')
      })
    },
    handleUpdate(row) {
      this.reset()
      const dataId = row && row.dataId ? row.dataId : this.ids[0]
      getHealthData(dataId).then(response => {
        const d = response.data
        this.form = { ...d }
        if (d.profileId != null) {
          this.profileOptions = [{
            profileId: d.profileId,
            nickName: d.profileNickName,
            phonenumber: d.profilePhonenumber
          }]
        }
        this.open = true
        this.title = '修改健康数据'
      })
    },
    submitForm() {
      this.$refs.form.validate(valid => {
        if (!valid) return
        const w = this.form.weight
        const bh = this.form.bpHigh
        const bl = this.form.bpLow
        const hasW = w != null && w !== '' && Number(w) > 0
        const hasBp = bh != null && bl != null && Number(bh) > 0 && Number(bl) > 0
        if (!hasW && !hasBp) {
          this.$modal.msgError('请至少填写有效体重或完整血压（收缩压+舒张压）')
          return
        }
        const payload = { ...this.form }
        if (payload.profileId == null || payload.profileId === '') {
          this.$modal.msgError('请选择用户档案')
          return
        }
        payload.profileId = Number(payload.profileId)
        if (Number.isNaN(payload.profileId)) {
          this.$modal.msgError('档案无效')
          return
        }
        if (payload.dataId != null) {
          updateHealthData(payload).then(() => {
            this.$modal.msgSuccess('修改成功')
            this.open = false
            this.getList()
          })
        } else {
          addHealthData(payload).then(() => {
            this.$modal.msgSuccess('新增成功')
            this.open = false
            this.getList()
          })
        }
      })
    },
    handleDelete(row) {
      const dataIds = row && row.dataId ? row.dataId : this.ids
      this.$modal.confirm('是否确认删除记录编号为"' + dataIds + '"的数据项？').then(() => {
        return delHealthData(dataIds)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess('删除成功')
      }).catch(() => {})
    }
  }
}
</script>
