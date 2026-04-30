import router from '@ohos.router'
import { Hotel } from '../Hotel/Hotel'

@Entry
@Component
struct Tabs_hotel {

  build() {
    Column(){
      Row(){
        Image($r('app.media.left')).height(16).fillColor('#fff').onClick(()=>{
          router.back()
        })
        Text('返回首页').fontColor(Color.White).margin({left:5})
      }.width('100%').justifyContent(FlexAlign.Start).padding(10).backgroundColor('#6ec014')
      Hotel()
    }.height('100%').width('100%')
  }
}