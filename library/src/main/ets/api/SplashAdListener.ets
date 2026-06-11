import { ISplashAdModel } from './ISplashAdModel';

export interface SplashAdListener {
  onAdClose?: (ad: ISplashAdModel) => void;
  onAdClicked?: (ad: ISplashAdModel) => void;
}
