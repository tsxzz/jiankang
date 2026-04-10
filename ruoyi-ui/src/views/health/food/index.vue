<template>
  <div class="app-container">
    <el-form v-show="showSearch" ref="queryForm" :model="queryParams" size="small" :inline="true" label-width="88px">
      <el-form-item label="名称" prop="foodName">
        <el-input v-model="queryParams.foodName" placeholder="模糊" clearable @keyup.enter.native="handleQuery" />
      </el-form-item>
      <el-form-item label="分类" prop="category">
        <el-select v-model="queryParams.category" placeholder="全部" clearable style="width: 150px">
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
        <el-button v-hasPermi="['health:food:add']" type="primary" plain icon="el-icon-plus" size="mini" @click="handleAdd">新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button v-hasPermi="['health:food:edit']" type="success" plain icon="el-icon-edit" size="mini" :disabled="single" @click="handleUpdate()">修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button v-hasPermi="['health:food:remove']" type="danger" plain icon="el-icon-delete" size="mini" :disabled="multiple" @click="handleDelete()">删除</el-button>
      </el-col>
      <right-toolbar :show-search.sync="showSearch" @queryTable="getList" />
    </el-row>

    <el-table v-loading="loading" :data="foodList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="ID" prop="foodId" width="72" />
      <el-table-column label="图标" prop="iconTag" width="64" align="center" />
      <el-table-column label="名称" prop="foodName" min-width="110" show-overflow-tooltip />
      <el-table-column label="分类" prop="category" width="90">
        <template slot-scope="scope">
          <span>{{ catLabel(scope.row.category) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="千卡/100g" prop="kcalPer100g" width="96" />
      <el-table-column label="蛋/脂/碳g" min-width="120">
        <template slot-scope="scope">
          <span>{{ scope.row.proteinPer100g }} / {{ scope.row.fatPer100g }} / {{ scope.row.carbPer100g }}</span>
        </template>
      </el-table-column>
      <el-table-column label="默认g" prop="defaultPortionG" width="80" />
      <el-table-column label="排序" prop="sortNum" width="72" />
      <el-table-column label="状态" prop="status" width="80">
        <template slot-scope="scope">
          <span>{{ scope.row.status === '0' ? '上架' : '下架' }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" width="140" align="center">
        <template slot-scope="scope">
          <el-button v-hasPermi="['health:food:edit']" size="mini" type="text" icon="el-icon-edit" @click="handleUpdate(scope.row)">修改</el-button>
          <el-button v-hasPermi="['health:food:remove']" size="mini" type="text" icon="el-icon-delete" @click="handleDelete(scope.row)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination v-show="total > 0" :total="total" :page.sync="queryParams.pageNum" :limit.sync="queryParams.pageSize" @pagination="getList" />

    <el-dialog :title="title" :visible.sync="open" width="680px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="118px">
        <el-form-item v-if="form.foodId != null" label="食物ID">
          <el-input v-model="form.foodId" disabled />
        </el-form-item>
        <el-form-item label="名称" prop="foodName">
          <el-input v-model="form.foodName" maxlength="64" />
        </el-form-item>
        <el-form-item label="分类" prop="category">
          <el-select v-model="form.category" placeholder="请选择" style="width: 100%">
            <el-option v-for="o in catOptions" :key="o.value" :label="o.label" :value="o.value" />
          </el-select>
        </el-form-item>
        <el-form-item label="图标" prop="iconTag">
          <el-input v-model="form.iconTag" maxlength="16" />
        </el-form-item>
        <el-form-item label="千卡/100g" prop="kcalPer100g">
          <el-input-number v-model="form.kcalPer100g" :precision="2" :min="0" :max="9000" controls-position="right" style="width: 100%" />
        </el-form-item>
        <el-form-item label="蛋白质g/100g" prop="proteinPer100g">
          <el-input-number v-model="form.proteinPer100g" :precision="2" :min="0" :max="500" controls-position="right" style="width: 100%" />
        </el-form-item>
        <el-form-item label="脂肪g/100g" prop="fatPer100g">
          <el-input-number v-model="form.fatPer100g" :precision="2" :min="0" :max="500" controls-position="right" style="width: 100%" />
        </el-form-item>
        <el-form-item label="碳水g/100g" prop="carbPer100g">
          <el-input-number v-model="form.carbPer100g" :precision="2" :min="0" :max="500" controls-position="right" style="width: 100%" />
        </el-form-item>
        <el-form-item label="默认份量g" prop="defaultPortionG">
          <el-input-number v-model="form.defaultPortionG" :min="1" :max="2000" controls-position="right" style="width: 100%" />
        </el-form-item>
        <el-form-item label="要点" prop="tips">
          <el-input v-model="form.tips" type="textarea" :rows="2" maxlength="500" />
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
import { listHealthFood, getHealthFood, delHealthFood, addHealthFood, updateHealthFood } from '@/api/health/food'

export default {
  name: 'HealthFoodAdmin',
  data() {
    return {
      loading: true,
      ids: [],
      single: true,
      multiple: true,
      showSearch: true,
      total: 0,
      foodList: [],
      title: '',
      open: false,
      catOptions: [
        { label: '主食', value: 'GRAIN' },
        { label: '蔬菜', value: 'VEG' },
        { label: '水果', value: 'FRUIT' },
        { label: '肉蛋水产', value: 'MEAT' },
        { label: '奶豆', value: 'DAIRY' },
        { label: '大豆制品', value: 'SOY' },
        { label: '坚果零食', value: 'NUT' },
        { label: '轻食', value: 'SNACK' },
        { label: '其他', value: 'OTHER' }
      ],
      queryParams: { pageNum: 1, pageSize: 10, foodName: undefined, category: undefined, status: undefined },
      form: {},
      rules: {
        foodName: [{ required: true, message: '名称不能为空', trigger: 'blur' }],
        category: [{ required: true, message: '请选择分类', trigger: 'change' }],
        kcalPer100g: [{ required: true, message: '不能为空', trigger: 'blur' }],
        defaultPortionG: [{ required: true, message: '不能为空', trigger: 'blur' }],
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
      listHealthFood(this.queryParams).then(res => {
        this.foodList = res.rows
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
        foodId: undefined,
        foodName: undefined,
        category: 'GRAIN',
        iconTag: '🍽',
        kcalPer100g: 100,
        proteinPer100g: 5,
        fatPer100g: 2,
        carbPer100g: 15,
        defaultPortionG: 100,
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
      this.ids = selection.map(x => x.foodId)
      this.single = selection.length !== 1
      this.multiple = !selection.length
    },
    handleAdd() {
      this.reset()
      this.open = true
      this.title = '新增食物'
    },
    handleUpdate(row) {
      this.reset()
      const id = row && row.foodId ? row.foodId : this.ids[0]
      getHealthFood(id).then(res => {
        this.form = res.data
        this.open = true
        this.title = '修改食物'
      })
    },
    submitForm() {
      this.$refs.form.validate(valid => {
        if (!valid) return
        const payload = { ...this.form }
        if (payload.foodId != null) {
          updateHealthFood(payload).then(() => {
            this.$modal.msgSuccess('修改成功')
            this.open = false
            this.getList()
          })
        } else {
          addHealthFood(payload).then(() => {
            this.$modal.msgSuccess('新增成功')
            this.open = false
            this.getList()
          })
        }
      })
    },
    handleDelete(row) {
      const ids = row && row.foodId ? row.foodId : this.ids
      this.$modal.confirm('确认删除选中的食物？').then(() => delHealthFood(ids)).then(() => {
        this.getList()
        this.$modal.msgSuccess('删除成功')
      }).catch(() => {})
    }
  }
}
</script>
