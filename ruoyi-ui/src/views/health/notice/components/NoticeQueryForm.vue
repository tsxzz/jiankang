<template>
  <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="88px">
    <el-form-item label="公告标题" prop="noticeTitle">
      <el-input
        v-model="queryParams.noticeTitle"
        placeholder="请输入公告标题"
        clearable
        @keyup.enter.native="handleSearch"
      />
    </el-form-item>
    <el-form-item label="状态" prop="status">
      <el-select v-model="queryParams.status" placeholder="状态" clearable>
        <el-option
          v-for="dict in statusOptions"
          :key="dict.value"
          :label="dict.label"
          :value="dict.value"
        />
      </el-select>
    </el-form-item>
    <el-form-item>
      <el-button type="primary" icon="el-icon-search" size="mini" @click="handleSearch">搜索</el-button>
      <el-button icon="el-icon-refresh" size="mini" @click="handleReset">重置</el-button>
    </el-form-item>
  </el-form>
</template>

<script>
export default {
  name: 'NoticeQueryForm',
  props: {
    queryParams: {
      type: Object,
      required: true
    },
    showSearch: {
      type: Boolean,
      default: true
    },
    statusOptions: {
      type: Array,
      default: () => []
    }
  },
  methods: {
    handleSearch() {
      this.$emit('search')
    },
    handleReset() {
      this.$emit('reset')
    },
    /** 供父组件调用，等价于原页面的 resetForm('queryForm') */
    resetFields() {
      if (this.$refs.queryForm) {
        this.$refs.queryForm.resetFields()
      }
    }
  }
}
</script>
