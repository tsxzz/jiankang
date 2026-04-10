<template>
  <div class="app-container">
    <notice-query-form
      ref="noticeQueryForm"
      :query-params="queryParams"
      :show-search="showSearch"
      :status-options="dict.type.sys_notice_status"
      @search="handleQuery"
      @reset="resetQuery"
    />

    <notice-toolbar
      :single="single"
      :multiple="multiple"
      :show-search.sync="showSearch"
      @add="handleAdd"
      @edit="handleUpdate()"
      @remove="handleDelete()"
      @refresh="getList"
    />

    <notice-data-table
      :loading="loading"
      :list="noticeList"
      :status-options="dict.type.sys_notice_status"
      @selection-change="handleSelectionChange"
      @edit-row="handleUpdate"
      @delete-row="handleDelete"
    />

    <pagination
      v-show="total > 0"
      :total="total"
      :page.sync="queryParams.pageNum"
      :limit.sync="queryParams.pageSize"
      @pagination="getList"
    />

    <notice-edit-dialog
      ref="noticeEditDialog"
      :visible.sync="open"
      :title="title"
      :form="form"
      :rules="rules"
      :status-options="dict.type.sys_notice_status"
      @submit="submitForm"
      @cancel="cancel"
    />
  </div>
</template>

<script>
import { listHealthNotice, getHealthNotice, delHealthNotice, addHealthNotice, updateHealthNotice } from '@/api/health/notice'
import NoticeQueryForm from './components/NoticeQueryForm.vue'
import NoticeToolbar from './components/NoticeToolbar.vue'
import NoticeDataTable from './components/NoticeDataTable.vue'
import NoticeEditDialog from './components/NoticeEditDialog.vue'

export default {
  name: 'HealthNotice',
  components: {
    NoticeQueryForm,
    NoticeToolbar,
    NoticeDataTable,
    NoticeEditDialog
  },
  dicts: ['sys_notice_status'],
  data() {
    return {
      loading: true,
      ids: [],
      single: true,
      multiple: true,
      showSearch: true,
      total: 0,
      noticeList: [],
      title: '',
      open: false,
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        noticeTitle: undefined,
        status: undefined
      },
      form: {},
      rules: {
        noticeTitle: [{ required: true, message: '公告标题不能为空', trigger: 'blur' }],
        sortNum: [{ required: true, message: '排序不能为空', trigger: 'blur' }]
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    getList() {
      this.loading = true
      listHealthNotice(this.queryParams).then(response => {
        this.noticeList = response.rows
        this.total = response.total
        this.loading = false
      })
    },
    cancel() {
      this.open = false
      this.reset()
    },
    reset() {
      this.form = {
        noticeId: undefined,
        noticeTitle: undefined,
        noticeSummary: undefined,
        noticeContent: undefined,
        status: '0',
        sortNum: 100
      }
      this.$nextTick(() => {
        if (this.$refs.noticeEditDialog) {
          this.$refs.noticeEditDialog.resetFields()
        }
      })
    },
    handleQuery() {
      this.queryParams.pageNum = 1
      this.getList()
    },
    resetQuery() {
      this.$refs.noticeQueryForm.resetFields()
      this.handleQuery()
    },
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.noticeId)
      this.single = selection.length !== 1
      this.multiple = !selection.length
    },
    handleAdd() {
      this.reset()
      this.open = true
      this.title = '添加小程序公告'
    },
    handleUpdate(row) {
      this.reset()
      const noticeId = row && row.noticeId ? row.noticeId : this.ids[0]
      getHealthNotice(noticeId).then(response => {
        this.form = response.data
        if (this.form.sortNum === undefined || this.form.sortNum === null) {
          this.form.sortNum = 100
        }
        this.open = true
        this.title = '修改小程序公告'
      })
    },
    submitForm(form) {
      if (form.noticeId != null) {
        updateHealthNotice(form).then(() => {
          this.$modal.msgSuccess('修改成功')
          this.open = false
          this.getList()
        })
      } else {
        addHealthNotice(form).then(() => {
          this.$modal.msgSuccess('新增成功')
          this.open = false
          this.getList()
        })
      }
    },
    handleDelete(row) {
      const noticeIds = row && row.noticeId ? row.noticeId : this.ids
      this.$modal.confirm('是否确认删除公告编号为"' + noticeIds + '"的数据项？').then(() => {
        return delHealthNotice(noticeIds)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess('删除成功')
      }).catch(() => {})
    }
  }
}
</script>
