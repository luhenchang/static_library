import { hilog } from '@kit.PerformanceAnalysisKit';
import { IAdRenderService } from '../api/IAdRenderService';
import { ISplashAdModel } from '../api/ISplashAdModel';
import { SPLASH_RENDER_CREATE_METHOD } from '../constants/LibraryConstants';

const DOMAIN: number = 0x0000;
const TAG: string = 'DynamicRenderLoader';

export class DynamicRenderLoader {
  private moduleEntry: string;
  private renderClass: string;
  private renderService: IAdRenderService | null = null;

  constructor(moduleEntry: string, renderClass: string) {
    this.moduleEntry = moduleEntry;
    this.renderClass = renderClass;
  }

  async load(): Promise<void> {
    try {
      let entryPath: string = this.moduleEntry;
      const ns: ESObject = await import(entryPath);
      let className: string = this.renderClass;
      const Cls: ESObject = ns[className];
      let methodName: string = SPLASH_RENDER_CREATE_METHOD;
      const create = Cls[methodName] as () => ESObject;
      this.renderService = create() as IAdRenderService;
      hilog.info(DOMAIN, TAG, 'dynamic create %{public}s from %{public}s', this.renderClass, this.moduleEntry);
    } catch (e) {
      hilog.error(DOMAIN, TAG, 'dynamic import failed entry=%{public}s error=%{public}s',
        this.moduleEntry, JSON.stringify(e));
      throw e as Error;
    }
  }

  getRenderService(): IAdRenderService {
    if (this.renderService === null) {
      throw new Error(`${this.renderClass} not loaded, call load() first`);
    }
    return this.renderService;
  }

  async getWrappedBuilder(): Promise<WrappedBuilder<[ISplashAdModel]>> {
    if (this.renderService === null) {
      await this.load();
    }
    return this.getRenderService().render() as WrappedBuilder<[ISplashAdModel]>;
  }
}
