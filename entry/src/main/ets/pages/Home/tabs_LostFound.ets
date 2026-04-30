import router from '@ohos.router'
import { HomeLostFoundData } from './HomeLostFoundData'

@Entry
@Component
struct Tabs_LostFound {

  build() {
    Column(){
      Row(){
        Image($r('app.media.left')).height(16).fillColor('#6ec014').onClick(()=>{
          router.back()
        })
        Text('返回首页').fontColor('#6ec014').margin({left:5})
      }.width('100%').justifyContent(FlexAlign.Start).padding(10).backgroundColor('#fff').margin({bottom:15})

      Text('失物招领').width('100%').textAlign(TextAlign.Center).fontSize(22).margin({bottom:2})

      List({space:12}){
        ForEach(HomeLostFoundData,(item)=>{
          ListItem(){
            Column({space:3}){
              Row(){
                Text("物品描述：").fontSize(14).fontColor('#666')
                Text(item.description).textAlign(TextAlign.Start).width('100%').layoutWeight(1).fontSize(14).fontColor('#666')
              }.align(Alignment.TopStart)
              Row(){
                Text("拾获地点：").fontSize(14).fontColor('#666')
                Text(item.address).textAlign(TextAlign.Start).width('100%').fontSize(14).fontColor('#666')
              }
              Row(){
                Text("拾获时间：").fontSize(14).fontColor('#666')
                Text(item.time).textAlign(TextAlign.Start).width('100%').fontSize(14).fontColor('#666')
              }
              Row(){
                Text("领取地点：").fontSize(14).fontColor('#666')
                Text(item.receive).textAlign(TextAlign.Start).width('100%').fontSize(14).fontColor('#666')
              }
              Row(){
                Text("物品状态：").fontSize(14).fontColor('#666')
                Text(item.state).textAlign(TextAlign.Start).width('100%').fontSize(14).fontColor('#666')
              }
            }.width('100%')
          }.backgroundColor('#fff').border({width:1,color:'#eee'}).padding(5)
        })
      }.height('100%').width('100%').backgroundColor('#fff6f6f6')
    }.backgroundColor('#fff6f6f6')
  }
}