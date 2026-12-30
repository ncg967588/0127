<script setup lang="ts">
import { ref } from 'vue';
import { ShoppingOutlined, UserOutlined, AppstoreOutlined } from '@ant-design/icons-vue';
const selectedKeys = ref(['dashboard']);
</script>
<template>
 <a-layout class="layout">
  <a-layout-sider theme="light" width="220">
   <div class="brand">微信商城 · 管理后台</div>
   <a-menu v-model:selectedKeys="selectedKeys" mode="inline">
    <a-menu-item key="dashboard"><appstore-outlined/> 工作台</a-menu-item>
    <a-menu-item key="products"><shopping-outlined/> 商品管理</a-menu-item>
    <a-menu-item key="customers"><user-outlined/> 客户管理</a-menu-item>
   </a-menu>
  </a-layout-sider>
  <a-layout>
   <a-layout-header class="header">商城运营中心</a-layout-header>
   <a-layout-content class="content">
    <a-breadcrumb><a-breadcrumb-item>首页</a-breadcrumb-item><a-breadcrumb-item>工作台</a-breadcrumb-item></a-breadcrumb>
    <h2>商城经营概览</h2>
    <a-row :gutter="16">
     <a-col :span="6"><a-card title="今日订单"><strong>0</strong></a-card></a-col>
     <a-col :span="6"><a-card title="今日成交额"><strong>¥0.00</strong></a-card></a-col>
     <a-col :span="6"><a-card title="会员客户"><strong>0</strong></a-card></a-col>
     <a-col :span="6"><a-card title="待发货订单"><strong>0</strong></a-card></a-col>
    </a-row>
    <a-card class="welcome" title="商城项目工作台">基础工程已初始化。商品、订单、商户、营销、会员、CRM 和权限模块按迭代计划继续开发。</a-card>
   </a-layout-content>
  </a-layout>
 </a-layout>
</template>
<style>
*{box-sizing:border-box}body{margin:0;background:#f5f7fa;font-family:Arial,"Microsoft YaHei",sans-serif}.layout{min-height:100vh}.brand{height:64px;display:flex;align-items:center;padding:0 18px;font-weight:700;color:#1677ff}.header{background:#fff;padding:0 24px;font-weight:600}.content{padding:24px}.content h2{margin:20px 0}.welcome{margin-top:20px}.ant-card strong{font-size:26px;color:#1677ff}
</style>
