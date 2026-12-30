import { Controller, Get } from '@nestjs/common';
@Controller('health')
export class HealthController {
 @Get()
 check() { return {status:'ok',service:'wechat-mall-api',timestamp:new Date().toISOString()}; }
}
