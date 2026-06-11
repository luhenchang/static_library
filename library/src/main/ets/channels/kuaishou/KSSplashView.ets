import { IKSplashAdModel } from './IKSplashAdModel';
import { KSSplashAdModel } from './KSSplashAdModel';

@Builder
export function AMPSKSAdapterBuildSplashView(splashAd: IKSplashAdModel) {
  if (splashAd) {
    AMPSKSAdapterSplashContent({ splashAd: splashAd, channelLabel: '快手渠道 · library' })
  } else {
    AMPSKSAdapterSplashError()
  }
}

@Component
struct AMPSKSAdapterSplashContent {
  splashAd: IKSplashAdModel = new KSSplashAdModel();
  channelLabel: string = '快手渠道';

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
          colors: [['#FF6A00', 0.0], ['#FF4906', 0.45], ['#E83A00', 1.0]],
        })
        .onClick(() => this.dispatchAdClicked())

      Column() {
        Row() {
          Text('快手联盟')
            .fontSize(13)
            .fontColor('#FFFFFF')
            .fontWeight(FontWeight.Medium)
            .padding({ left: 10, right: 10, top: 4, bottom: 4 })
            .backgroundColor('#33FFFFFF')
            .borderRadius(12)
          Blank()
          Text('广告')
            .fontSize(11)
            .fontColor('#CCFFFFFF')
            .padding({ left: 8, right: 8, top: 3, bottom: 3 })
            .border({ width: 1, color: '#66FFFFFF', radius: 4 })
        }
        .width('100%')
        .padding({ left: 20, right: 20, top: 48 })

        Column({ space: 16 }) {
          Column({ space: 8 }) {
            Text('开屏广告')
              .fontSize(28)
              .fontWeight(FontWeight.Bold)
              .fontColor('#FFFFFF')
            Text(this.channelLabel)
              .fontSize(14)
              .fontColor('#E6FFFFFF')
          }
          .alignItems(HorizontalAlign.Center)

          Column({ space: 12 }) {
            Column()
              .width('72%')
              .height(140)
              .borderRadius(16)
              .linearGradient({
                angle: 135,
                colors: [['#FFFFFF', 0.0], ['#FFF3E8', 0.55], ['#FFD8BF', 1.0]],
              })
              .shadow({ radius: 18, color: '#33000000', offsetX: 0, offsetY: 8 })
            Text('创意素材区域 · 点击跳转')
              .fontSize(12)
              .fontColor('#99FFFFFF')
          }
          .alignItems(HorizontalAlign.Center)
          .onClick(() => this.dispatchAdClicked())

          Column({ space: 6 }) {
            Row({ space: 8 }) {
              Text('平台')
                .fontSize(12)
                .fontColor('#B3FFFFFF')
                .width(48)
              Text(this.splashAd.platform || '-')
                .fontSize(12)
                .fontColor('#FFFFFF')
                .fontWeight(FontWeight.Medium)
                .layoutWeight(1)
            }
            .width('100%')
            Row({ space: 8 }) {
              Text('AdId')
                .fontSize(12)
                .fontColor('#B3FFFFFF')
                .width(48)
              Text(this.splashAd.adId || '-')
                .fontSize(12)
                .fontColor('#FFFFFF')
                .maxLines(2)
                .textOverflow({ overflow: TextOverflow.Ellipsis })
                .layoutWeight(1)
            }
            .width('100%')
          }
          .width('84%')
          .padding(14)
          .backgroundColor('#26000000')
          .borderRadius(12)
        }
        .width('100%')
        .layoutWeight(1)
        .justifyContent(FlexAlign.Center)
        .onClick(() => this.dispatchAdClicked())

        Row() {
          Text('点击跳转详情页或第三方应用')
            .fontSize(11)
            .fontColor('#99FFFFFF')
          Blank()
          Text('滑动或点击了解更多')
            .fontSize(11)
            .fontColor('#CCFFFFFF')
        }
        .width('100%')
        .padding({ left: 20, right: 20, bottom: 28 })
      }
      .width('100%')
      .height('100%')
      .onClick(() => this.dispatchAdClicked())

      Row({ space: 4 }) {
        Text('跳过')
        Text('3')
          .fontWeight(FontWeight.Bold)
      }
      .padding({ left: 14, right: 14, top: 8, bottom: 8 })
      .backgroundColor('#66000000')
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
function AMPSKSAdapterSplashError() {
  Column({ space: 12 }) {
    Text('!')
      .fontSize(28)
      .fontWeight(FontWeight.Bold)
      .fontColor('#FF4906')
      .width(56)
      .height(56)
      .textAlign(TextAlign.Center)
      .backgroundColor('#1AFF4906')
      .borderRadius(28)
    Text('广告对象不匹配')
      .fontSize(18)
      .fontWeight(FontWeight.Medium)
      .fontColor('#333333')
    Text('请检查 IKSplashAdModel 是否正确传入')
      .fontSize(13)
      .fontColor('#999999')
  }
  .width('100%')
  .height('100%')
  .justifyContent(FlexAlign.Center)
  .alignItems(HorizontalAlign.Center)
  .backgroundColor('#F5F5F5')
}
