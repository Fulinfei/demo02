import router from '@ohos.router'
import { ScenicData } from '../Scenic/ScenicData'

@Entry
@Component
struct Tabs_scenic {

  build() {
    Column(){
      Row(){
        Image($r('app.media.left')).height(16).fillColor('#6ec014').onClick(()=>{
          router.back()
        })
        Text('返回首页').fontColor('#6ec014').margin({left:5})
      }.width('100%').justifyContent(FlexAlign.Start).padding(10)

      Column(){
        Text('热门景区').margin({bottom:10,top:5}).fontSize(24).fontWeight(FontWeight.Bold).fontColor('#6ec014')
        Row(){
          TextInput({placeholder:'请输入景区名称'}).onChange((val)=>{

          }).layoutWeight(1).border({width:1,color:'#6ec014'}).fontColor('#6ec014').backgroundColor('#00ffffff')
          Button('搜索').onClick(()=>{

          }).backgroundColor("#6ec014").fontColor('#fff').height(35).margin({left:5})
        }
      }.padding({left:10,right:10}).margin({bottom:15})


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
                    }.width('60%')
                    Text(item.price==0? '免费' : item.price+'￥').textAlign(TextAlign.Center).width(48).fontWeight(FontWeight.Bold).height(42).borderRadius(2).fontColor(Color.Red)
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
      }.borderRadius(8).padding({left:10,right:10})

    }
  }
}