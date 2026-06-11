import { IMTSplashAdModel } from './IMTSplashAdModel';

/** 与 library.IAdRenderService 同形，美团渠道本地定义 */
export interface IMTAdRenderService {
  render(): WrappedBuilder<[IMTSplashAdModel]>;
}
