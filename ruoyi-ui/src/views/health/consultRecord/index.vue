<template>
  <div class="app-container">
    <el-form v-show="showSearch" ref="queryForm" :model="queryParams" size="small" :inline="true" label-width="96px">
      <el-form-item label="档案ID" prop="profileId">
        <el-input v-model="queryParams.profileId" placeholder="精确" clearable @keyup.enter.native="handleQuery" />
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="全部" clearable style="width: 120px">
          <el-option label="待回复" value="0" />
          <el-option label="已回复" value="1" />
        </el-select>
      </el-form-item>
      <el-form-item label="关键词" prop="keyword">
        <el-input v-model="queryParams.keyword" placeholder="标题/内容/回复" clearable @keyup.enter.native="handleQuery" />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button v-hasPermi="['health:consultRec:remove']" type="danger" plain icon="el-icon-delete" size="mini" :disabled="multiple" @click="handleDelete()">删除</el-button>
      </el-col>
      <right-toolbar :show-search.sync="showSearch" @queryTable="getList" />
    </el-row>

    <el-table v-loading="loading" :data="dataList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="ID" prop="recordId" width="72" />
      <el-table-column label="档案ID" prop="profileId" width="88" />
      <el-table-column label="用户昵称" prop="nickName" width="100" show-overflow-tooltip />
      <el-table-column label="问题标题" prop="questionTitle" min-width="120" show-overflow-tooltip />
      <el-table-column label="状态" prop="status" width="88">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.status === '0'" type="warning" size="small">待回复</el-tag>
          <el-tag v-else type="success" size="small">已回复</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="提问时间" prop="createTime" width="165" />
      <el-table-column label="操作" width="200" align="center">
        <template slot-scope="scope">
          <el-button v-hasPermi="['health:consultRec:query']" size="mini" type="text" icon="el-icon-view" @click="openDetail(scope.row)">详情</el-button>
          <el-button v-hasPermi="['health:consultRec:reply']" size="mini" type="text" icon="el-icon-edit-outline" @click="openReply(scope.row)">回复</el-button>
          <el-button v-hasPermi="['health:consultRec:remove']" size="mini" type="text" icon="el-icon-delete" @click="handleDelete(scope.row)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination v-show="total > 0" :total="total" :page.sync="queryParams.pageNum" :limit.sync="queryParams.pageSize" @pagination="getList" />

    <el-dialog title="咨询详情" :visible.sync="detailOpen" width="640px" append-to-body>
      <el-descriptions v-if="detail" :column="1" border size="small">
        <el-descriptions-item label="档案ID">{{ detail.profileId }}</el-descriptions-item>
        <el-descriptions-item label="昵称">{{ detail.nickName || '—' }}</el-descriptions-item>
        <el-descriptions-item label="标题">{{ detail.questionTitle }}</el-descriptions-item>
        <el-descriptions-item label="问题">{{ detail.questionContent }}</el-descriptions-item>
        <el-descriptions-item v-if="detail.imageUrl" label="配图">
          <el-link :href="detail.imageUrl" target="_blank" type="primary">{{ detail.imageUrl }}</el-link>
        </el-descriptions-item>
        <el-descriptions-item label="状态">{{ detail.status === '0' ? '待回复' : '已回复' }}</el-descriptions-item>
        <el-descriptions-item label="回复人">{{ detail.answerBy || '—' }}</el-descriptions-item>
        <el-descriptions-item label="回复时间">{{ detail.answerTime || '—' }}</el-descriptions-item>
        <el-descriptions-item label="回复内容">{{ detail.answerContent || '—' }}</el-descriptions-item>
      </el-descriptions>
      <div slot="footer" class="dialog-footer">
        <el-button @click="detailOpen = false">关 闭</el-button>
      </div>
    </el-dialog>

    <el-dialog title="回复咨询" :visible.sync="replyOpen" width="640px" append-to-body>
      <el-form ref="replyForm" :model="replyForm" :rules="replyRules" label-width="88px">
        <el-form-item label="问题标题">
          <el-input v-model="replyForm.questionTitle" disabled />
        </el-form-item>
        <el-form-item label="问题内容">
          <el-input v-model="replyForm.questionContent" type="textarea" :rows="4" disabled />
        </el-form-item>
        <el-form-item label="回复内容" prop="answerContent">
          <el-input v-model="replyForm.answerContent" type="textarea" :rows="6" placeholder="请填写专业、合规的回复（不可替代线下就医）" />
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitReply">提交回复</el-button>
        <el-button @click="replyOpen = false">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listConsultRecord, getConsultRecord, replyConsultRecord, delConsultRecord } from '@/api/health/consultRecord'

export default {
  name: 'HealthConsultRecord',
  data() {
    return {
      loading: true,
      ids: [],
      multiple: true,
      showSearch: true,
      total: 0,
      dataList: [],
      detailOpen: false,
      detail: null,
      replyOpen: false,
      replyForm: {
        recordId: undefined,
        questionTitle: '',
        questionContent: '',
        answerContent: ''
      },
      replyRules: {
        answerContent: [{ required: true, message: '请填写回复内容', trigger: 'blur' }]
      },
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        profileId: undefined,
        status: undefined,
        keyword: undefined
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    getList() {
      this.loading = true
      const q = { ...this.queryParams }
      if (q.profileId === '' || q.profileId == null) {
        q.profileId = undefined
      } else if (typeof q.profileId === 'string' && /^\d+$/.test(q.profileId)) {
        q.profileId = Number(q.profileId)
      }
      listConsultRecord(q).then(res => {
        this.dataList = res.rows
        this.total = res.total
        this.loading = false
      })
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
      this.ids = selection.map(x => x.recordId)
      this.multiple = !selection.length
    },
    openDetail(row) {
      getConsultRecord(row.recordId).then(res => {
        this.detail = res.data
        this.detailOpen = true
      })
    },
    openReply(row) {
      getConsultRecord(row.recordId).then(res => {
        const d = res.data
        this.replyForm = {
          recordId: d.recordId,
          questionTitle: d.questionTitle,
          questionContent: d.questionContent,
          answerContent: d.answerContent || ''
        }
        this.replyOpen = true
        this.$nextTick(() => this.$refs.replyForm && this.$refs.replyForm.clearValidate())
      })
    },
    submitReply() {
      this.$refs.replyForm.validate(valid => {
        if (!valid) return
        replyConsultRecord({
          recordId: this.replyForm.recordId,
          answerContent: this.replyForm.answerContent
        }).then(() => {
          this.$modal.msgSuccess('回复成功')
          this.replyOpen = false
          this.getList()
        })
      })
    },
    handleDelete(row) {
      const ids = row && row.recordId ? row.recordId : this.ids
      this.$modal.confirm('确认删除编号为"' + ids + '"的咨询记录？').then(() => delConsultRecord(ids)).then(() => {
        this.getList()
        this.$modal.msgSuccess('删除成功')
      }).catch(() => {})
    }
  }
}
</script>
