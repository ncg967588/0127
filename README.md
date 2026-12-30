# 微信商城（自营 + 多商户）

技术栈：原生微信小程序、Vue 3 + Ant Design Vue、NestJS、MySQL 8、Redis 7、Docker Compose。

目录：miniapp（小程序）、admin（运营后台）、server（API）、database（SQL）、deploy（部署）。

## 启动
复制 .env.example 为 .env，修改所有密码和 JWT_SECRET，再执行：
```bash
docker compose up -d --build
```
API: http://localhost:3000/api/health；后台：http://localhost:8080。

微信登录、微信支付正式交易需要配置真实小程序 AppID/AppSecret、商户号、API v3 Key、证书和 HTTPS 回调域名。严禁把私钥或密钥提交到 Git。
