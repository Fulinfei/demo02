import router from '@ohos.router'
import { ScenicData } from './ScenicData'

@Preview
@Component
export struct ScenicList {

  build() {
    Column(){
      Scroll(){
        Column(){
          List({space:10}){
            ForEach(ScenicData,(item)=>{
              ListItem(){
                Row(){
                  Column(){
                    Image(item.img).width('100%').height('100%').borderRadius(5)
                  }.width(110).height(70).backgroundColor(Color.Red).borderRadius(5)

                  Column(){
                    Row(){
                      Column(){
                        Text(item.name).fontWeight(FontWeight.Bold).fontSize(18).textAlign(TextAlign.Start).width('100%').height(30).maxLines(1).textOverflow({overflow:TextOverflow.Ellipsis})
                        Text(item.opentime).textAlign(TextAlign.Start).width('100%').height(20).fontSize(14).fontColor(Color.Gray)
                      }.width('55%')
                      Column(){
                        Text(item.price==0? '免费' : item.price+'￥').textAlign(TextAlign.Center).width(48).fontWeight(FontWeight.Bold).height(42).borderRadius(2).fontColor(Color.Red)
                      }
                    }.width('100%')
                    Text(item.hot).width('100%').fontSize(15)
                  }.width('100%').padding({left:5,right:5})
                }.width('100%').backgroundColor('#fff5f5f5').padding(5).borderRadius(6)
              }.onClick(()=>{
                router.pushUrl({url:'pages/Scenic/ScenicInfo',params:{
                  'scenicId': item.id
                }})
              })
            })
          }
        }.width('100%')
      }.width('100%')
    }.width('100%')
  }
}