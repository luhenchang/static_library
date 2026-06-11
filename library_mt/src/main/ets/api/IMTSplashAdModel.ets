import { MTSplashAdListener } from './MTSplashAdListener';

/** 与 library.ISplashAdModel 同形，美团渠道本地定义 */
export interface IMTSplashAdModel {
  adId: string;
  platform: string;
  listener?: MTSplashAdListener;
  setListener(listener: MTSplashAdListener): IMTSplashAdModel;
}
