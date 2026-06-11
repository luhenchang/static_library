import { ISplashAdModel } from './ISplashAdModel';
import { SplashAdListener } from './SplashAdListener';

/**
 * 开屏广告默认实现，entry / 宿主侧构造数据时使用
 */
export class SplashAdModel implements ISplashAdModel {
  adId: string = '';
  platform: string = '';
  listener?: SplashAdListener;

  constructor(adId: string = '', platform: string = '') {
    this.adId = adId;
    this.platform = platform;
  }

  setListener(listener: SplashAdListener): ISplashAdModel {
    this.listener = listener;
    return this;
  }
}
