import { IKSAdRenderService } from './IKSAdRenderService';
import { IKSplashAdModel } from './IKSplashAdModel';
import { AMPSKSAdapterBuildSplashView } from './KSSplashView';

export class KSSplashRender implements IKSAdRenderService {
  static create(): KSSplashRender {
    return new KSSplashRender();
  }

  render(): WrappedBuilder<[IKSplashAdModel]> {
    return wrapBuilder(AMPSKSAdapterBuildSplashView);
  }
}
