import { ScenicList } from './ScenicList'

@Entry
@Component
struct Scenic {

  build() {
    Column(){
      Column(){
        Text('热门景点').margin({bottom:10,top:5}).fontSize(24).fontWeight(FontWeight.Bold).fontColor(Color.White)
        Text('超多景点，供您娱乐！').fontColor(Color.White).fontSize(14)
      }.padding({left:10,right:10})

    ScenicList().padding({left:10,right:10,top:15}).backgroundColor("#fff").borderRadius({topLeft:5,topRight:5})

    }.backgroundColor('#6ec014')


    }
    }

