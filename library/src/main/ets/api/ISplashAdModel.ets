import { SplashAdListener } from './SplashAdListener';

/**
 * 开屏广告协议样式，library 侧定义；各渠道 HAR 本地按同形定义，library 动态加载后强转
 */
export interface ISplashAdModel {
  adId: string;
  platform: string;
  listener?: SplashAdListener;
  setListener(listener: SplashAdListener): ISplashAdModel;
}
