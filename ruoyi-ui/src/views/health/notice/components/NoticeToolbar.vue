<template>
  <el-row :gutter="10" class="mb8">
    <el-col :span="1.5">
      <el-button
        type="primary"
        plain
        icon="el-icon-plus"
        size="mini"
        @click="$emit('add')"
        v-hasPermi="['health:notice:add']"
      >新增</el-button>
    </el-col>
    <el-col :span="1.5">
      <el-button
        type="success"
        plain
        icon="el-icon-edit"
        size="mini"
        :disabled="single"
        @click="$emit('edit')"
        v-hasPermi="['health:notice:edit']"
      >修改</el-button>
    </el-col>
    <el-col :span="1.5">
      <el-button
        type="danger"
        plain
        icon="el-icon-delete"
        size="mini"
        :disabled="multiple"
        @click="$emit('remove')"
        v-hasPermi="['health:notice:remove']"
      >删除</el-button>
    </el-col>
    <right-toolbar :showSearch.sync="showSearchProxy" @queryTable="$emit('refresh')"></right-toolbar>
  </el-row>
</template>

<script>
export default {
  name: 'NoticeToolbar',
  props: {
    single: {
      type: Boolean,
      default: true
    },
    multiple: {
      type: Boolean,
      default: true
    },
    showSearch: {
      type: Boolean,
      default: true
    }
  },
  computed: {
    showSearchProxy: {
      get() {
        return this.showSearch
      },
      set(val) {
        this.$emit('update:showSearch', val)
      }
    }
  }
}
</script>
