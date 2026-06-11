import { ISplashAdModel } from '../api/ISplashAdModel';
import { getChannelConfig } from '../constants/LibraryConstants';
import { DynamicRenderLoader } from '../loader/DynamicRenderLoader';

/**
 * library 门面：按 platform 动态 import 加载 channels 下各渠道实现
 */
export class LibraryManager {
  private loaderMap: Map<string, DynamicRenderLoader> = new Map();

  /**
   * 根据 platform 获取开屏 WrappedBuilder
   * @param platform 渠道标识，如 KUAISHOU / MEITUAN
   */
  async getSplashWrappedBuilder(platform: string): Promise<WrappedBuilder<[ISplashAdModel]>> {
    return this.resolveLoader(platform).getWrappedBuilder();
  }

  private resolveLoader(platform: string): DynamicRenderLoader {
    let loader = this.loaderMap.get(platform);
    if (loader === undefined) {
      const config = getChannelConfig(platform);
      loader = new DynamicRenderLoader(config.moduleEntry, config.renderClass);
      this.loaderMap.set(platform, loader);
    }
    return loader;
  }
}