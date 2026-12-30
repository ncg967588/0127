import { Module } from '@nestjs/common';
import { ConfigModule } from '@nestjs/config';
import { HealthController } from './health.controller';
import { ProductsController } from './products.controller';
@Module({imports:[ConfigModule.forRoot({isGlobal:true})],controllers:[HealthController,ProductsController]})
export class AppModule {}
