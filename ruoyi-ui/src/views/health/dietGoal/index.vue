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
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button v-hasPermi="['health:dietGoal:edit']" type="success" plain icon="el-icon-edit" size="mini" :disabled="single" @click="handleEdit()">修改</el-button>
      </el-col>
      <right-toolbar :show-search.sync="showSearch" @queryTable="getList" />
    </el-row>

    <el-table v-loading="loading" :data="goalList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="目标ID" prop="goalId" width="88" />
      <el-table-column label="昵称" prop="profileNickName" min-width="100" show-overflow-tooltip />
      <el-table-column label="手机号" prop="profilePhonenumber" width="120" show-overflow-tooltip />
      <el-table-column label="档案ID" prop="profileId" width="88" />
      <el-table-column label="日热量" prop="targetKcal" width="88" />
      <el-table-column label="蛋白质g" prop="targetProteinG" width="88" />
      <el-table-column label="脂肪g" prop="targetFatG" width="80" />
      <el-table-column label="碳水g" prop="targetCarbG" width="80" />
      <el-table-column label="饮水ml" prop="targetWaterMl" width="88" />
      <el-table-column label="更新" prop="updateTime" width="165" />
      <el-table-column label="操作" align="center" width="100">
        <template slot-scope="scope">
          <el-button v-hasPermi="['health:dietGoal:edit']" size="mini" type="text" icon="el-icon-edit" @click="handleEdit(scope.row)">修改</el-button>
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

    <el-dialog :title="title" :visible.sync="open" width="560px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="120px">
        <el-form-item label="目标ID">
          <el-input v-model="form.goalId" disabled />
        </el-form-item>
        <el-form-item label="档案ID" prop="profileId">
          <el-input v-model="form.profileId" disabled />
        </el-form-item>
        <el-form-item label="日热量 kcal" prop="targetKcal">
          <el-input-number v-model="form.targetKcal" :min="800" :max="6000" controls-position="right" style="width: 100%" />
        </el-form-item>
        <el-form-item label="蛋白质 g/日" prop="targetProteinG">
          <el-input-number v-model="form.targetProteinG" :precision="1" :min="10" :max="300" controls-position="right" style="width: 100%" />
        </el-form-item>
        <el-form-item label="脂肪 g/日" prop="targetFatG">
          <el-input-number v-model="form.targetFatG" :precision="1" :min="10" :max="200" controls-position="right" style="width: 100%" />
        </el-form-item>
        <el-form-item label="碳水 g/日" prop="targetCarbG">
          <el-input-number v-model="form.targetCarbG" :precision="1" :min="50" :max="500" controls-position="right" style="width: 100%" />
        </el-form-item>
        <el-form-item label="饮水 ml/日" prop="targetWaterMl">
          <el-input-number v-model="form.targetWaterMl" :min="500" :max="5000" controls-position="right" style="width: 100%" />
        </el-form-item>
        <el-form-item label="备注" prop="remark">
          <el-input v-model="form.remark" type="textarea" maxlength="200" />
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="open = false">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listHealthDietGoal, getHealthDietGoal, updateHealthDietGoal } from '@/api/health/dietGoal'

export default {
  name: 'HealthDietGoalAdmin',
  data() {
    return {
      loading: true,
      ids: [],
      single: true,
      multiple: true,
      showSearch: true,
      total: 0,
      goalList: [],
      title: '',
      open: false,
      form: {},
      queryParams: { pageNum: 1, pageSize: 10, profileId: null, profileNickName: undefined, profilePhonenumber: undefined },
      rules: {
        targetKcal: [{ required: true, message: '不能为空', trigger: 'blur' }],
        targetProteinG: [{ required: true, message: '不能为空', trigger: 'blur' }],
        targetFatG: [{ required: true, message: '不能为空', trigger: 'blur' }],
        targetCarbG: [{ required: true, message: '不能为空', trigger: 'blur' }],
        targetWaterMl: [{ required: true, message: '不能为空', trigger: 'blur' }]
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    getList() {
      this.loading = true
      listHealthDietGoal(this.queryParams).then(res => {
        this.goalList = res.rows
        this.total = res.total
        this.loading = false
      })
    },
    handleQuery() {
      this.queryParams.pageNum = 1
      this.getList()
    },
    resetQuery() {
      this.queryParams.profileNickName = undefined
      this.queryParams.profilePhonenumber = undefined
      this.queryParams.profileId = null
      this.resetForm('queryForm')
      this.handleQuery()
    },
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.goalId)
      this.single = selection.length !== 1
      this.multiple = !selection.length
    },
    handleEdit(row) {
      const id = row && row.goalId ? row.goalId : this.ids[0]
      getHealthDietGoal(id).then(res => {
        this.form = { ...res.data }
        this.open = true
        this.title = '修改饮食目标'
      })
    },
    submitForm() {
      this.$refs.form.validate(valid => {
        if (!valid) return
        updateHealthDietGoal(this.form).then(() => {
          this.$modal.msgSuccess('保存成功')
          this.open = false
          this.getList()
        })
      })
    }
  }
}
</script>
