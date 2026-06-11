import { IMTSplashAdModel } from './IMTSplashAdModel';

export interface MTSplashAdListener {
  onAdClose?: (ad: IMTSplashAdModel) => void;
  onAdClicked?: (ad: IMTSplashAdModel) => void;
}
