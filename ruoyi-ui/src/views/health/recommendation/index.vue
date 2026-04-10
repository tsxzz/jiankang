<template>
  <div class="app-container">
    <el-form v-show="showSearch" ref="queryForm" :model="queryParams" size="small" :inline="true" label-width="88px">
      <el-form-item label="标题" prop="recTitle">
        <el-input v-model="queryParams.recTitle" placeholder="模糊" clearable @keyup.enter.native="handleQuery" />
      </el-form-item>
      <el-form-item label="类型" prop="recType">
        <el-select v-model="queryParams.recType" placeholder="全部" clearable style="width: 160px">
          <el-option v-for="o in typeOptions" :key="o.value" :label="o.label" :value="o.value" />
        </el-select>
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="全部" clearable style="width: 120px">
          <el-option label="上架" value="0" />
          <el-option label="下架" value="1" />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button v-hasPermi="['health:recommend:add']" type="primary" plain icon="el-icon-plus" size="mini" @click="handleAdd">新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button v-hasPermi="['health:recommend:edit']" type="success" plain icon="el-icon-edit" size="mini" :disabled="single" @click="handleUpdate()">修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button v-hasPermi="['health:recommend:remove']" type="danger" plain icon="el-icon-delete" size="mini" :disabled="multiple" @click="handleDelete()">删除</el-button>
      </el-col>
      <right-toolbar :show-search.sync="showSearch" @queryTable="getList" />
    </el-row>

    <el-table v-loading="loading" :data="recList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="ID" prop="recId" width="72" />
      <el-table-column label="标题" prop="recTitle" min-width="140" show-overflow-tooltip />
      <el-table-column label="类型" prop="recType" width="100">
        <template slot-scope="scope">
          <span>{{ typeLabel(scope.row.recType) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="摘要" prop="recSummary" min-width="120" show-overflow-tooltip />
      <el-table-column label="排序" prop="sortNum" width="72" />
      <el-table-column label="状态" prop="status" width="80">
        <template slot-scope="scope">
          <span>{{ scope.row.status === '0' ? '上架' : '下架' }}</span>
        </template>
      </el-table-column>
      <el-table-column label="更新时间" prop="updateTime" width="165" />
      <el-table-column label="操作" width="140" align="center">
        <template slot-scope="scope">
          <el-button v-hasPermi="['health:recommend:edit']" size="mini" type="text" icon="el-icon-edit" @click="handleUpdate(scope.row)">修改</el-button>
          <el-button v-hasPermi="['health:recommend:remove']" size="mini" type="text" icon="el-icon-delete" @click="handleDelete(scope.row)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination v-show="total > 0" :total="total" :page.sync="queryParams.pageNum" :limit.sync="queryParams.pageSize" @pagination="getList" />

    <el-dialog :title="title" :visible.sync="open" width="720px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="100px">
        <el-form-item v-if="form.recId != null" label="建议ID">
          <el-input v-model="form.recId" disabled />
        </el-form-item>
        <el-form-item label="标题" prop="recTitle">
          <el-input v-model="form.recTitle" maxlength="120" />
        </el-form-item>
        <el-form-item label="类型" prop="recType">
          <el-select v-model="form.recType" placeholder="请选择" style="width: 100%">
            <el-option v-for="o in typeOptions" :key="o.value" :label="o.label" :value="o.value" />
          </el-select>
        </el-form-item>
        <el-form-item label="摘要" prop="recSummary">
          <el-input v-model="form.recSummary" maxlength="255" type="textarea" :rows="2" />
        </el-form-item>
        <el-form-item label="正文" prop="recContent">
          <el-input v-model="form.recContent" type="textarea" :rows="8" placeholder="详细建议内容" />
        </el-form-item>
        <el-form-item label="排序" prop="sortNum">
          <el-input-number v-model="form.sortNum" :min="0" :max="9999" controls-position="right" />
        </el-form-item>
        <el-form-item label="状态" prop="status">
          <el-radio-group v-model="form.status">
            <el-radio label="0">上架</el-radio>
            <el-radio label="1">下架</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item label="备注" prop="remark">
          <el-input v-model="form.remark" maxlength="500" />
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
import { listHealthRecommendation, getHealthRecommendation, delHealthRecommendation, addHealthRecommendation, updateHealthRecommendation } from '@/api/health/recommendation'

export default {
  name: 'HealthRecommendation',
  data() {
    return {
      loading: true,
      ids: [],
      single: true,
      multiple: true,
      showSearch: true,
      total: 0,
      recList: [],
      title: '',
      open: false,
      typeOptions: [
        { label: '饮食', value: 'DIET' },
        { label: '运动', value: 'SPORT' },
        { label: '作息', value: 'REST' },
        { label: '综合', value: 'GENERAL' }
      ],
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        recTitle: undefined,
        recType: undefined,
        status: undefined
      },
      form: {},
      rules: {
        recTitle: [{ required: true, message: '标题不能为空', trigger: 'blur' }],
        recType: [{ required: true, message: '请选择类型', trigger: 'change' }],
        sortNum: [{ required: true, message: '排序不能为空', trigger: 'blur' }]
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    typeLabel(v) {
      const o = this.typeOptions.find(x => x.value === v)
      return o ? o.label : v
    },
    getList() {
      this.loading = true
      listHealthRecommendation(this.queryParams).then(res => {
        this.recList = res.rows
        this.total = res.total
        this.loading = false
      })
    },
    cancel() {
      this.open = false
      this.reset()
    },
    reset() {
      this.form = {
        recId: undefined,
        recTitle: undefined,
        recType: 'GENERAL',
        recSummary: undefined,
        recContent: undefined,
        sortNum: 100,
        status: '0',
        remark: undefined
      }
      this.resetForm('form')
    },
    handleQuery() {
      this.queryParams.pageNum = 1
      this.getList()
    },
    resetQuery() {
      this.resetForm('queryForm')
      this.handleQuery()
    },
    handleSelectionChange(selection) {
      this.ids = selection.map(x => x.recId)
      this.single = selection.length !== 1
      this.multiple = !selection.length
    },
    handleAdd() {
      this.reset()
      this.open = true
      this.title = '新增建议'
    },
    handleUpdate(row) {
      this.reset()
      const id = row && row.recId ? row.recId : this.ids[0]
      getHealthRecommendation(id).then(res => {
        this.form = res.data
        this.open = true
        this.title = '修改建议'
      })
    },
    submitForm() {
      this.$refs.form.validate(valid => {
        if (!valid) return
        const payload = { ...this.form }
        if (payload.recId != null) {
          updateHealthRecommendation(payload).then(() => {
            this.$modal.msgSuccess('修改成功')
            this.open = false
            this.getList()
          })
        } else {
          addHealthRecommendation(payload).then(() => {
            this.$modal.msgSuccess('新增成功')
            this.open = false
            this.getList()
          })
        }
      })
    },
    handleDelete(row) {
      const ids = row && row.recId ? row.recId : this.ids
      this.$modal.confirm('确认删除编号为"' + ids + '"的建议？').then(() => delHealthRecommendation(ids)).then(() => {
        this.getList()
        this.$modal.msgSuccess('删除成功')
      }).catch(() => {})
    }
  }
}
</script>
