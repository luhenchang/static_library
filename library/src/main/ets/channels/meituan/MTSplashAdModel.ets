import { IMTSplashAdModel } from './IMTSplashAdModel';
import { MTSplashAdListener } from './MTSplashAdListener';

export class MTSplashAdModel implements IMTSplashAdModel {
  adId: string = '';
  platform: string = '';
  listener?: MTSplashAdListener;

  constructor(adId: string = '', platform: string = '') {
    this.adId = adId;
    this.platform = platform;
  }

  setListener(listener: MTSplashAdListener): IMTSplashAdModel {
    this.listener = listener;
    return this;
  }
}
