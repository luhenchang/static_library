import { IMTAdRenderService } from './IMTAdRenderService';
import { IMTSplashAdModel } from './IMTSplashAdModel';
import { AMPSMTAdapterBuildSplashView } from './MTSplashView';

export class MTSplashRender implements IMTAdRenderService {
  static create(): MTSplashRender {
    return new MTSplashRender();
  }

  render(): WrappedBuilder<[IMTSplashAdModel]> {
    return wrapBuilder(AMPSMTAdapterBuildSplashView);
  }
}
