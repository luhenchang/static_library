import { ISplashAdModel, LibraryManager, SplashAdModel } from 'library';

@Entry
@Component
struct Index {
  @State message: string = 'Hello from Entry';
  @State splashReady: boolean = false;
  @State splashVisible: boolean = false;
  @State channel: string = 'har';
  @State splashAd: ISplashAdModel = new SplashAdModel('ks_demo', 'KUAISHOU');
  private libraryManager: LibraryManager = new LibraryManager();
  private splashBuilder: WrappedBuilder<[ISplashAdModel]> | null = null;

  aboutToAppear(): void {
    this.bindSplashListener();
  }

  bindSplashListener(): void {
    this.splashAd.setListener({
      onAdClose: (ad: ISplashAdModel) => {
        this.splashVisible = false;
        this.message = `关闭 adId=${ad.adId} channel=${this.channel}`;
      },
      onAdClicked: (ad: ISplashAdModel) => {
        this.message = `跳转 adId=${ad.adId} platform=${ad.platform} channel=${this.channel}`;
      },
    });
  }

  async loadHarSplash(): Promise<void> {
    this.channel = 'har';
    this.splashAd = new SplashAdModel('ks_demo', 'KUAISHOU');
    this.bindSplashListener();
    this.splashBuilder = await this.libraryManager.getSplashWrappedBuilder('KUAISHOU');
    this.splashReady = true;
    this.splashVisible = true;
  }

  async loadMtSplash(): Promise<void> {
    this.channel = 'mt';
    this.splashAd = new SplashAdModel('mt_demo', 'MEITUAN');
    this.bindSplashListener();
    this.splashBuilder = await this.libraryManager.getSplashWrappedBuilder('MEITUAN');
    this.splashReady = true;
    this.splashVisible = true;
  }

  build() {
    Stack() {
      Column({ space: 16 }) {
        Text(this.message)
          .fontSize($r('app.float.page_text_font_size'))
          .fontWeight(FontWeight.Bold)

        Button('加载 HAR 渠道开屏（快手）')
          .onClick(async () => {
            await this.loadHarSplash();
          })

        Button('加载 MT 渠道开屏（美团）')
          .onClick(async () => {
            await this.loadMtSplash();
          })
      }
      .height('100%')
      .width('100%')
      .justifyContent(FlexAlign.Center)
      .padding(16)

      if (this.splashReady && this.splashVisible && this.splashBuilder !== null) {
        Column() {
          this.splashBuilder.builder(this.splashAd);
        }
        .width('100%')
        .height('100%')
      }
    }
    .width('100%')
    .height('100%')
  }
}
