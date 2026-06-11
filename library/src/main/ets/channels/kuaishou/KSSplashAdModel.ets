import { IKSplashAdModel } from './IKSplashAdModel';
import { KSSplashAdListener } from './KSSplashAdListener';

export class KSSplashAdModel implements IKSplashAdModel {
  adId: string = '';
  platform: string = '';
  listener?: KSSplashAdListener;

  constructor(adId: string = '', platform: string = '') {
    this.adId = adId;
    this.platform = platform;
  }

  setListener(listener: KSSplashAdListener): IKSplashAdModel {
    this.listener = listener;
    return this;
  }
}
