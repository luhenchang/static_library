import { IKSplashAdModel } from './IKSplashAdModel';

/** 与 library.IAdRenderService 同形，快手渠道本地定义 */
export interface IKSAdRenderService {
  render(): WrappedBuilder<[IKSplashAdModel]>;
}
