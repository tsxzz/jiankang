<template>
  <div class="app-container">
    <el-form v-show="showSearch" ref="queryForm" :model="queryParams" size="small" :inline="true" label-width="88px">
      <el-form-item label="名称" prop="exerciseName">
        <el-input v-model="queryParams.exerciseName" placeholder="模糊" clearable @keyup.enter.native="handleQuery" />
      </el-form-item>
      <el-form-item label="分类" prop="category">
        <el-select v-model="queryParams.category" placeholder="全部" clearable style="width: 160px">
          <el-option v-for="o in catOptions" :key="o.value" :label="o.label" :value="o.value" />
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
        <el-button v-hasPermi="['health:exercise:add']" type="primary" plain icon="el-icon-plus" size="mini" @click="handleAdd">新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button v-hasPermi="['health:exercise:edit']" type="success" plain icon="el-icon-edit" size="mini" :disabled="single" @click="handleUpdate()">修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button v-hasPermi="['health:exercise:remove']" type="danger" plain icon="el-icon-delete" size="mini" :disabled="multiple" @click="handleDelete()">删除</el-button>
      </el-col>
      <right-toolbar :show-search.sync="showSearch" @queryTable="getList" />
    </el-row>

    <el-table v-loading="loading" :data="exList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="ID" prop="exerciseId" width="72" />
      <el-table-column label="图标" prop="iconTag" width="64" align="center" />
      <el-table-column label="名称" prop="exerciseName" min-width="120" show-overflow-tooltip />
      <el-table-column label="分类" prop="category" width="100">
        <template slot-scope="scope">
          <span>{{ catLabel(scope.row.category) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="千卡/分" prop="kcalPerMin" width="88" />
      <el-table-column label="推荐分钟" prop="defaultMin" width="88" />
      <el-table-column label="要点" prop="tips" min-width="140" show-overflow-tooltip />
      <el-table-column label="排序" prop="sortNum" width="72" />
      <el-table-column label="状态" prop="status" width="80">
        <template slot-scope="scope">
          <span>{{ scope.row.status === '0' ? '上架' : '下架' }}</span>
        </template>
      </el-table-column>
      <el-table-column label="更新时间" prop="updateTime" width="165" />
      <el-table-column label="操作" width="140" align="center">
        <template slot-scope="scope">
          <el-button v-hasPermi="['health:exercise:edit']" size="mini" type="text" icon="el-icon-edit" @click="handleUpdate(scope.row)">修改</el-button>
          <el-button v-hasPermi="['health:exercise:remove']" size="mini" type="text" icon="el-icon-delete" @click="handleDelete(scope.row)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination v-show="total > 0" :total="total" :page.sync="queryParams.pageNum" :limit.sync="queryParams.pageSize" @pagination="getList" />

    <el-dialog :title="title" :visible.sync="open" width="640px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="108px">
        <el-form-item v-if="form.exerciseId != null" label="项目ID">
          <el-input v-model="form.exerciseId" disabled />
        </el-form-item>
        <el-form-item label="名称" prop="exerciseName">
          <el-input v-model="form.exerciseName" maxlength="64" />
        </el-form-item>
        <el-form-item label="分类" prop="category">
          <el-select v-model="form.category" placeholder="请选择" style="width: 100%">
            <el-option v-for="o in catOptions" :key="o.value" :label="o.label" :value="o.value" />
          </el-select>
        </el-form-item>
        <el-form-item label="展示图标" prop="iconTag">
          <el-input v-model="form.iconTag" maxlength="16" placeholder="如 emoji 或简短符号" />
        </el-form-item>
        <el-form-item label="千卡/分钟" prop="kcalPerMin">
          <el-input-number v-model="form.kcalPerMin" :precision="3" :step="0.01" :min="0" :max="9.999" controls-position="right" style="width: 100%" />
        </el-form-item>
        <el-form-item label="推荐时长" prop="defaultMin">
          <el-input-number v-model="form.defaultMin" :min="1" :max="600" controls-position="right" style="width: 100%" />
        </el-form-item>
        <el-form-item label="要点提示" prop="tips">
          <el-input v-model="form.tips" type="textarea" :rows="3" maxlength="500" />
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
import { listHealthExercise, getHealthExercise, delHealthExercise, addHealthExercise, updateHealthExercise } from '@/api/health/exercise'

export default {
  name: 'HealthExerciseAdmin',
  data() {
    return {
      loading: true,
      ids: [],
      single: true,
      multiple: true,
      showSearch: true,
      total: 0,
      exList: [],
      title: '',
      open: false,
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
        exerciseName: undefined,
        category: undefined,
        status: undefined
      },
      form: {},
      rules: {
        exerciseName: [{ required: true, message: '名称不能为空', trigger: 'blur' }],
        category: [{ required: true, message: '请选择分类', trigger: 'change' }],
        kcalPerMin: [{ required: true, message: '不能为空', trigger: 'blur' }],
        defaultMin: [{ required: true, message: '不能为空', trigger: 'blur' }],
        sortNum: [{ required: true, message: '排序不能为空', trigger: 'blur' }],
        status: [{ required: true, message: '请选择状态', trigger: 'change' }]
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
    getList() {
      this.loading = true
      listHealthExercise(this.queryParams).then(res => {
        this.exList = res.rows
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
        exerciseId: undefined,
        exerciseName: undefined,
        category: 'AEROBIC',
        iconTag: '🏃',
        kcalPerMin: 0.08,
        defaultMin: 30,
        tips: undefined,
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
      this.ids = selection.map(x => x.exerciseId)
      this.single = selection.length !== 1
      this.multiple = !selection.length
    },
    handleAdd() {
      this.reset()
      this.open = true
      this.title = '新增运动项目'
    },
    handleUpdate(row) {
      this.reset()
      const id = row && row.exerciseId ? row.exerciseId : this.ids[0]
      getHealthExercise(id).then(res => {
        this.form = res.data
        this.open = true
        this.title = '修改运动项目'
      })
    },
    submitForm() {
      this.$refs.form.validate(valid => {
        if (!valid) return
        const payload = { ...this.form }
        if (payload.exerciseId != null) {
          updateHealthExercise(payload).then(() => {
            this.$modal.msgSuccess('修改成功')
            this.open = false
            this.getList()
          })
        } else {
          addHealthExercise(payload).then(() => {
            this.$modal.msgSuccess('新增成功')
            this.open = false
            this.getList()
          })
        }
      })
    },
    handleDelete(row) {
      const ids = row && row.exerciseId ? row.exerciseId : this.ids
      this.$modal.confirm('确认删除选中的运动项目？小程序端已关联的打卡记录仍保留外键可后续自行清理。').then(() => delHealthExercise(ids)).then(() => {
        this.getList()
        this.$modal.msgSuccess('删除成功')
      }).catch(() => {})
    }
  }
}
</script>
