const app=getApp();
Page({
 data:{categories:['全部商品','新品上架','热销推荐'],products:[],loading:false,error:''},
 onLoad(){this.loadProducts()},
 onPullDownRefresh(){this.loadProducts().finally(()=>wx.stopPullDownRefresh())},
 async loadProducts(){
  this.setData({loading:true,error:''});
  try{
   const res=await new Promise((resolve,reject)=>wx.request({url:app.globalData.apiBaseUrl+'/products',method:'GET',success:resolve,fail:reject}));
   if(res.statusCode!==200) throw new Error('商品加载失败');
   this.setData({products:res.data.items||[]});
  }catch(e){this.setData({error:'暂时无法连接商城，请检查服务端地址配置'})}
  finally{this.setData({loading:false})}
 }
});