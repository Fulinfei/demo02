import request from '@ohos.request'
import router from '@ohos.router'
import { CommentsPage } from './Comments/Page'
import { Guide } from './Guide/Guide'
import { Home_Concern } from './Home/Home_Concern'
import { Home_Find } from './Home/Home_Find'
import { Hotel } from './Hotel/Hotel'
import { User } from './User/User'

@Entry
@Component
struct Index {
  @State currentIndex:number=0   //当前导航栏索引，从0开始
  @Builder TabBuilder(title: string, targetIndex: number, selectedImg: Resource, normalImg: Resource) {
    Column() {
      Image(this.currentIndex === targetIndex ? selectedImg : normalImg)
        .size({ width: 25, height: 25 })
      Text(title)
        .fontColor(this.currentIndex === targetIndex ? '#6EC014' : '#999')
        .fontSize(12)
        .margin({top:5})
    }
    .width('100%')
    .height(50)
    .justifyContent(FlexAlign.Center)
  }


  //自定义导航栏
  @Builder centerBuilder(){
    Image($r('app.media.tabs_add')).width(40).fillColor('#ff3c9630')
  }

  @State curr:number = 0
  @Builder TabsBuilder(title:string,index:number){
    Column(){
      Text(title).fontColor(this.curr === index ? '#fff' : '#666').fontWeight(this.curr === index ? FontWeight.Bold : FontWeight.Normal)
    }
  }


  @State name:string=''

  onPageShow(){
    if (router.getParams()!= undefined) {
      this.name=router.getParams()['name']
    }

  }

  build() {

    Tabs({barPosition:BarPosition.End}){
      TabContent(){
        Column(){
          Column(){
            Row(){
              Row(){
                Image('/pages/Home/images/address.svg').height(16).margin({right:5})
                Text('南宁').fontColor(Color.White)
              }

              Row(){
                Text('假期热门酒店').fontColor('#666').padding({left:8}).onClick(()=>{
                  router.pushUrl({url:'pages/Hotel/Hotel_List'})
                })
                Text('搜索').height('100%').backgroundColor('#6ec014').width('60').fontColor(Color.White).fontWeight(FontWeight.Bold).textAlign(TextAlign.Center).borderRadius(50)
              }.width('75%').height(34).backgroundColor('#fff').borderRadius(50).border({width:1,color:'#999'}).justifyContent(FlexAlign.SpaceBetween).padding(2)
            Row(){
              Text('•••').letterSpacing(-8).fontColor(Color.White)
            }
            }.width('100%').justifyContent(FlexAlign.SpaceBetween).padding({left:10,right:10,top:15})

          }
          Tabs(){
            TabContent(){
              Column(){
                Home_Find()
              }
            }.tabBar(this.TabsBuilder('发现',0))


            TabContent(){
              Home_Concern().height('93%').margin({bottom:46})
            }.tabBar(this.TabsBuilder('关注',1))

          }.barWidth(200).onChange((val)=>{
            this.curr = val
          })
        }.width('100%').height('100%')
      }.backgroundColor('#6ec014')
      .tabBar(this.TabBuilder('首页',0,$r('app.media.tabs_1_select'),$r('app.media.tabs_1')))

      TabContent(){
        Guide()
      }.tabBar(this.TabBuilder('攻略',1,$r('app.media.tabs_2_select'),$r('app.media.tabs_2')))

      TabContent(){
        CommentsPage()
      }.tabBar(this.centerBuilder())

      TabContent(){
        Hotel()
      }.tabBar(this.TabBuilder('酒店',3,$r('app.media.tabs_3_select'),$r('app.media.tabs_3')))

      TabContent(){
        User({name:this.name})
      }.tabBar(this.TabBuilder('我的',4,$r('app.media.tabs_4_select'),$r('app.media.tabs_4')))
    }.onChange((i)=>{  //切换时，更新索引
      this.currentIndex=i
    })

  }
}