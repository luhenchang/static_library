import { IKSplashAdModel } from './IKSplashAdModel';

export interface KSSplashAdListener {
  onAdClose?: (ad: IKSplashAdModel) => void;
  onAdClicked?: (ad: IKSplashAdModel) => void;
}
