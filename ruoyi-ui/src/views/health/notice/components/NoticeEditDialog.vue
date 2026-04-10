<template>
  <el-dialog :title="title" :visible.sync="dialogVisible" width="720px" append-to-body @close="handleClose">
    <el-form ref="form" :model="form" :rules="rules" label-width="100px">
      <el-form-item label="公告标题" prop="noticeTitle">
        <el-input v-model="form.noticeTitle" placeholder="请输入标题" maxlength="100" show-word-limit />
      </el-form-item>
      <el-form-item label="列表摘要" prop="noticeSummary">
        <el-input
          v-model="form.noticeSummary"
          type="textarea"
          :rows="2"
          placeholder="小程序首页列表展示，建议一句话"
          maxlength="255"
          show-word-limit
        />
      </el-form-item>
      <el-form-item label="排序" prop="sortNum">
        <el-input-number v-model="form.sortNum" :min="0" :max="9999" controls-position="right" style="width: 160px" />
        <span style="margin-left: 8px; color: #909399; font-size: 12px">数字越小越靠前</span>
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <el-radio-group v-model="form.status">
          <el-radio
            v-for="dict in statusOptions"
            :key="dict.value"
            :label="dict.value"
          >{{ dict.label }}</el-radio>
        </el-radio-group>
      </el-form-item>
      <el-form-item label="详细内容" prop="noticeContent">
        <el-input v-model="form.noticeContent" type="textarea" :rows="6" placeholder="可选，详情页或后续扩展使用" />
      </el-form-item>
    </el-form>
    <div slot="footer" class="dialog-footer">
      <el-button type="primary" @click="handleConfirm">确 定</el-button>
      <el-button @click="handleCancel">取 消</el-button>
    </div>
  </el-dialog>
</template>

<script>
export default {
  name: 'NoticeEditDialog',
  props: {
    visible: {
      type: Boolean,
      default: false
    },
    title: {
      type: String,
      default: ''
    },
    form: {
      type: Object,
      required: true
    },
    rules: {
      type: Object,
      default: () => ({})
    },
    statusOptions: {
      type: Array,
      default: () => []
    }
  },
  computed: {
    dialogVisible: {
      get() {
        return this.visible
      },
      set(val) {
        this.$emit('update:visible', val)
      }
    }
  },
  methods: {
    handleConfirm() {
      this.$refs.form.validate(valid => {
        if (valid) {
          this.$emit('submit', this.form)
        }
      })
    },
    handleCancel() {
      this.dialogVisible = false
      this.$emit('cancel')
    },
    handleClose() {
      this.$emit('cancel')
    },
    /** 供父组件在 reset 后清除校验 */
    resetFields() {
      if (this.$refs.form) {
        this.$refs.form.resetFields()
      }
    }
  }
}
</script>
