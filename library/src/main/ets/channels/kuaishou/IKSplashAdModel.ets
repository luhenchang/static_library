import { KSSplashAdListener } from './KSSplashAdListener';

/** 与 library.ISplashAdModel 同形，快手渠道本地定义 */
export interface IKSplashAdModel {
  adId: string;
  platform: string;
  listener?: KSSplashAdListener;
  setListener(listener: KSSplashAdListener): IKSplashAdModel;
}
