import { IMTSplashAdModel } from './IMTSplashAdModel';
import { MTSplashAdModel } from './MTSplashAdModel';

@Builder
export function AMPSMTAdapterBuildSplashView(splashAd: IMTSplashAdModel) {
  if (splashAd) {
    AMPSMTAdapterSplashContent({ splashAd: splashAd, channelLabel: '美团渠道 · MT' })
  } else {
    AMPSMTAdapterSplashError()
  }
}

@Component
struct AMPSMTAdapterSplashContent {
  splashAd: IMTSplashAdModel = new MTSplashAdModel();
  channelLabel: string = '美团渠道';

  private dispatchAdClose(): void {
    this.splashAd.listener?.onAdClose?.(this.splashAd);
  }

  private dispatchAdClicked(): void {
    this.splashAd.listener?.onAdClicked?.(this.splashAd);
  }

  build() {
    Stack({ alignContent: Alignment.TopStart }) {
      Column()
        .width('100%')
        .height('100%')
        .linearGradient({
          angle: 165,
          colors: [['#FFD100', 0.0], ['#FFC300', 0.45], ['#FFB000', 1.0]],
        })
        .onClick(() => this.dispatchAdClicked())

      Column() {
        Row() {
          Text('美团联盟')
            .fontSize(13)
            .fontColor('#333333')
            .fontWeight(FontWeight.Medium)
          Blank()
          Text('广告')
            .fontSize(11)
            .fontColor('#66333333')
        }
        .width('100%')
        .padding({ left: 20, right: 20, top: 48 })

        Column({ space: 12 }) {
          Text('开屏广告')
            .fontSize(28)
            .fontWeight(FontWeight.Bold)
            .fontColor('#333333')
          Text(this.channelLabel)
            .fontSize(14)
            .fontColor('#66333333')
          Text(`adId: ${this.splashAd.adId}`)
            .fontSize(12)
            .fontColor('#99333333')
        }
        .alignItems(HorizontalAlign.Center)
        .layoutWeight(1)
        .justifyContent(FlexAlign.Center)
        .onClick(() => this.dispatchAdClicked())
      }
      .width('100%')
      .height('100%')

      Row({ space: 4 }) {
        Text('跳过')
        Text('3')
          .fontWeight(FontWeight.Bold)
      }
      .fontSize(13)
      .fontColor('#333333')
      .padding({ left: 14, right: 14, top: 8, bottom: 8 })
      .backgroundColor('#66FFFFFF')
      .borderRadius(18)
      .margin({ top: 44, right: 20 })
      .alignSelf(ItemAlign.End)
      .onClick(() => this.dispatchAdClose())
    }
    .width('100%')
    .height('100%')
  }
}

@Builder
function AMPSMTAdapterSplashError() {
  Column({ space: 12 }) {
    Text('广告对象不匹配')
      .fontSize(18)
      .fontColor('#333333')
    Text('请检查 IMTSplashAdModel 是否正确传入')
      .fontSize(13)
      .fontColor('#999999')
  }
  .width('100%')
  .height('100%')
  .justifyContent(FlexAlign.Center)
}
