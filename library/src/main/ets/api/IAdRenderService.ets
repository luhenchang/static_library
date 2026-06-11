import { ISplashAdModel } from './ISplashAdModel';

/**
 * 开屏渲染服务协议样式；各渠道 Render 本地按同形实现，library 动态加载后强转为 IAdRenderService
 */
export interface IAdRenderService {
  render(): WrappedBuilder<[ISplashAdModel]>;
}
