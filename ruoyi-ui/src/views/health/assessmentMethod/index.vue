<template>
  <div class="app-container">
    <el-form v-show="showSearch" ref="queryForm" :model="queryParams" size="small" :inline="true" label-width="100px">
      <el-form-item label="方法名称" prop="methodName">
        <el-input v-model="queryParams.methodName" placeholder="模糊" clearable @keyup.enter.native="handleQuery" />
      </el-form-item>
      <el-form-item label="方法编码" prop="methodCode">
        <el-input v-model="queryParams.methodCode" placeholder="模糊" clearable @keyup.enter.native="handleQuery" />
      </el-form-item>
      <el-form-item label="评估类型" prop="assessmentType">
        <el-select v-model="queryParams.assessmentType" placeholder="全部" clearable style="width: 190px">
          <el-option v-for="o in typeOptions" :key="o.value" :label="o.label" :value="o.value" />
        </el-select>
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="全部" clearable style="width: 120px">
          <el-option v-for="o in statusOptions" :key="o.value" :label="o.label" :value="o.value" />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button v-hasPermi="['health:assessMethod:add']" type="primary" plain icon="el-icon-plus" size="mini" @click="handleAdd">新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button v-hasPermi="['health:assessMethod:edit']" type="success" plain icon="el-icon-edit" size="mini" :disabled="single" @click="handleUpdate()">修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button v-hasPermi="['health:assessMethod:remove']" type="danger" plain icon="el-icon-delete" size="mini" :disabled="multiple" @click="handleDelete()">删除</el-button>
      </el-col>
      <right-toolbar :show-search.sync="showSearch" @queryTable="getList" />
    </el-row>

    <el-table v-loading="loading" :data="list" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="ID" prop="methodId" width="72" />
      <el-table-column label="名称" prop="methodName" min-width="120" show-overflow-tooltip />
      <el-table-column label="编码" prop="methodCode" width="120" show-overflow-tooltip />
      <el-table-column label="类型" prop="assessmentType" width="130">
        <template slot-scope="scope">
          <span>{{ typeLabel(scope.row.assessmentType) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="排序" prop="sortNum" width="72" />
      <el-table-column label="状态" prop="status" width="88">
        <template slot-scope="scope">
          <span>{{ scope.row.status === '0' ? '启用' : '停用' }}</span>
        </template>
      </el-table-column>
      <el-table-column label="更新时间" prop="updateTime" width="165" />
      <el-table-column label="操作" width="140" align="center">
        <template slot-scope="scope">
          <el-button v-hasPermi="['health:assessMethod:edit']" size="mini" type="text" icon="el-icon-edit" @click="handleUpdate(scope.row)">修改</el-button>
          <el-button v-hasPermi="['health:assessMethod:remove']" size="mini" type="text" icon="el-icon-delete" @click="handleDelete(scope.row)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination v-show="total > 0" :total="total" :page.sync="queryParams.pageNum" :limit.sync="queryParams.pageSize" @pagination="getList" />

    <el-dialog :title="title" :visible.sync="open" width="720px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="118px">
        <el-form-item label="方法名称" prop="methodName">
          <el-input v-model="form.methodName" maxlength="64" placeholder="如：血压分级评估" />
        </el-form-item>
        <el-form-item label="方法编码" prop="methodCode">
          <el-input v-model="form.methodCode" maxlength="64" placeholder="唯一英文编码，如 BP_LEVEL" :disabled="form.methodId != null" />
        </el-form-item>
        <el-form-item label="评估类型" prop="assessmentType">
          <el-select v-model="form.assessmentType" placeholder="请选择" style="width: 100%" :disabled="form.methodId != null">
            <el-option v-for="o in typeOptions" :key="o.value" :label="o.label" :value="o.value" />
          </el-select>
          <div class="form-tip">保存后类型不可改；须与后端引擎一致：血压 / BMI / 体重趋势。</div>
        </el-form-item>
        <el-form-item label="规则 JSON" prop="configJson">
          <el-input v-model="form.configJson" type="textarea" :rows="10" placeholder="阈值与参数，见系统预置示例" />
        </el-form-item>
        <el-form-item label="小程序说明" prop="description">
          <el-input v-model="form.description" type="textarea" :rows="3" maxlength="500" placeholder="展示给用户的简短说明" />
        </el-form-item>
        <el-form-item label="排序" prop="sortNum">
          <el-input-number v-model="form.sortNum" :min="0" :max="9999" controls-position="right" />
        </el-form-item>
        <el-form-item label="状态" prop="status">
          <el-radio-group v-model="form.status">
            <el-radio v-for="o in statusOptions" :key="o.value" :label="o.value">{{ o.label }}</el-radio>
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
import { listAssessmentMethod, getAssessmentMethod, delAssessmentMethod, addAssessmentMethod, updateAssessmentMethod } from '@/api/health/assessmentMethod'

export default {
  name: 'HealthAssessmentMethod',
  data() {
    return {
      loading: true,
      ids: [],
      single: true,
      multiple: true,
      showSearch: true,
      total: 0,
      list: [],
      title: '',
      open: false,
      typeOptions: [
        { label: '血压分级 (BLOOD_PRESSURE)', value: 'BLOOD_PRESSURE' },
        { label: 'BMI 体重指数 (BMI)', value: 'BMI' },
        { label: '体重变化趋势 (WEIGHT_TREND)', value: 'WEIGHT_TREND' }
      ],
      statusOptions: [
        { label: '启用', value: '0' },
        { label: '停用', value: '1' }
      ],
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        methodName: undefined,
        methodCode: undefined,
        assessmentType: undefined,
        status: undefined
      },
      form: {},
      rules: {
        methodName: [{ required: true, message: '名称不能为空', trigger: 'blur' }],
        methodCode: [{ required: true, message: '编码不能为空', trigger: 'blur' }],
        assessmentType: [{ required: true, message: '请选择类型', trigger: 'change' }],
        configJson: [{ required: true, message: '请填写规则 JSON', trigger: 'blur' }]
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    typeLabel(v) {
      const o = this.typeOptions.find(x => x.value === v)
      return o ? o.label.split('(')[0].trim() : v
    },
    getList() {
      this.loading = true
      listAssessmentMethod(this.queryParams).then(res => {
        this.list = res.rows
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
        methodId: undefined,
        methodName: undefined,
        methodCode: undefined,
        assessmentType: undefined,
        configJson: '{}',
        description: undefined,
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
      this.ids = selection.map(x => x.methodId)
      this.single = selection.length !== 1
      this.multiple = !selection.length
    },
    handleAdd() {
      this.reset()
      this.open = true
      this.title = '新增评估方法'
    },
    handleUpdate(row) {
      this.reset()
      const id = row && row.methodId ? row.methodId : this.ids[0]
      getAssessmentMethod(id).then(res => {
        this.form = res.data
        this.open = true
        this.title = '修改评估方法'
      })
    },
    submitForm() {
      this.$refs.form.validate(valid => {
        if (!valid) return
        const payload = { ...this.form }
        try {
          JSON.parse(payload.configJson || '{}')
        } catch (e) {
          this.$modal.msgError('规则 JSON 格式不正确')
          return
        }
        if (payload.methodId != null) {
          updateAssessmentMethod(payload).then(() => {
            this.$modal.msgSuccess('修改成功')
            this.open = false
            this.getList()
          })
        } else {
          addAssessmentMethod(payload).then(() => {
            this.$modal.msgSuccess('新增成功')
            this.open = false
            this.getList()
          })
        }
      })
    },
    handleDelete(row) {
      const ids = row && row.methodId ? row.methodId : this.ids
      this.$modal.confirm('确认删除编号为"' + ids + '"的评估方法？').then(() => delAssessmentMethod(ids)).then(() => {
        this.getList()
        this.$modal.msgSuccess('删除成功')
      }).catch(() => {})
    }
  }
}
</script>

<style scoped>
.form-tip { color: #909399; font-size: 12px; line-height: 1.5; margin-top: 6px; }
</style>
