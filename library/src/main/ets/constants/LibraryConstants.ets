/** 快手 platform 标识 */
export const PLATFORM_KUAISHOU: string = 'KUAISHOU';

/** 美团 platform 标识 */
export const PLATFORM_MEITUAN: string = 'MEITUAN';

/**
 * 快手渠道动态 import 入口（相对 loader/DynamicRenderLoader.ets）。
 * 须同步配置 build-profile.json5 -> runtimeOnly.sources 中对应 ChannelIndex.ets。
 * 不需要快手时：删除 channels/kuaishou 文件夹，并移除本常量、getChannelConfig 分支及 sources 配置。
 */
export const KS_CHANNEL_ENTRY: string = '../channels/kuaishou/ChannelIndex';

/**
 * 美团渠道动态 import 入口（相对 loader/DynamicRenderLoader.ets）。
 * 须同步配置 build-profile.json5 -> runtimeOnly.sources 中对应 ChannelIndex.ets。
 * 不需要美团时：删除 channels/meituan 文件夹，并移除本常量、getChannelConfig 分支及 sources 配置。
 */
export const MT_CHANNEL_ENTRY: string = '../channels/meituan/ChannelIndex';

/** 快手开屏渲染服务类名 */
export const KS_SPLASH_RENDER_CLASS: string = 'KSSplashRender';

/** 美团开屏渲染服务类名 */
export const MT_SPLASH_RENDER_CLASS: string = 'MTSplashRender';

/** 静态工厂方法名 */
export const SPLASH_RENDER_CREATE_METHOD: string = 'create';

export interface ChannelConfig {
  moduleEntry: string;
  renderClass: string;
}

export function getChannelConfig(platform: string): ChannelConfig {
  if (platform === PLATFORM_KUAISHOU) {
    return { moduleEntry: KS_CHANNEL_ENTRY, renderClass: KS_SPLASH_RENDER_CLASS };
  }
  if (platform === PLATFORM_MEITUAN) {
    return { moduleEntry: MT_CHANNEL_ENTRY, renderClass: MT_SPLASH_RENDER_CLASS };
  }
  throw new Error(`Unsupported platform: ${platform}`);
}
