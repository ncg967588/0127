import { Controller, Get, Query } from '@nestjs/common';
import mysql from 'mysql2/promise';
@Controller('products')
export class ProductsController {
 private pool=mysql.createPool({host:process.env.MYSQL_HOST||'mysql',port:Number(process.env.MYSQL_PORT||3306),user:process.env.MYSQL_USER||'mall',password:process.env.MYSQL_PASSWORD||'',database:process.env.MYSQL_DATABASE||'wechat_mall',waitForConnections:true,connectionLimit:10});
 @Get()
 async list(@Query('limit') limitValue?:string) {
  const limit=Math.min(Math.max(Number(limitValue)||20,1),100);
  const [rows]=await this.pool.query('SELECT p.id,p.title,p.cover_url AS coverUrl,MIN(s.price) AS price FROM products p JOIN product_skus s ON s.product_id=p.id AND s.status=1 WHERE p.status=1 GROUP BY p.id ORDER BY p.created_at DESC LIMIT ?',[limit]);
  return {items:rows};
 }
}