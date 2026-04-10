<template>
  <el-table v-loading="loading" :data="list" @selection-change="$emit('selection-change', $event)">
    <el-table-column type="selection" width="55" align="center" />
    <el-table-column label="序号" align="center" prop="noticeId" width="80" />
    <el-table-column label="标题" align="center" prop="noticeTitle" :show-overflow-tooltip="true" />
    <el-table-column label="摘要" align="center" prop="noticeSummary" :show-overflow-tooltip="true" />
    <el-table-column label="排序" align="center" prop="sortNum" width="80" />
    <el-table-column label="状态" align="center" prop="status" width="100">
      <template slot-scope="scope">
        <dict-tag :options="statusOptions" :value="scope.row.status" />
      </template>
    </el-table-column>
    <el-table-column label="创建时间" align="center" prop="createTime" width="160">
      <template slot-scope="scope">
        <span>{{ parseTime(scope.row.createTime, '{y}-{m}-{d} {h}:{i}') }}</span>
      </template>
    </el-table-column>
    <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="160">
      <template slot-scope="scope">
        <el-button
          size="mini"
          type="text"
          icon="el-icon-edit"
          @click="$emit('edit-row', scope.row)"
          v-hasPermi="['health:notice:edit']"
        >修改</el-button>
        <el-button
          size="mini"
          type="text"
          icon="el-icon-delete"
          @click="$emit('delete-row', scope.row)"
          v-hasPermi="['health:notice:remove']"
        >删除</el-button>
      </template>
    </el-table-column>
  </el-table>
</template>

<script>
export default {
  name: 'NoticeDataTable',
  props: {
    loading: {
      type: Boolean,
      default: false
    },
    list: {
      type: Array,
      default: () => []
    },
    statusOptions: {
      type: Array,
      default: () => []
    }
  }
}
</script>
