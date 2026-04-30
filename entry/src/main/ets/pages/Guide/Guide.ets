import { ScenicDataAppraiseNew } from '../Scenic/ScenicData'

@Preview
@Component
export  struct Guide {

  build() {
    Column() {
      Text('旅游攻略').width('100%').textAlign(TextAlign.Center).height(40).fontSize(23).fontWeight(FontWeight.Bold).margin({bottom:20}).border({width:{bottom:2},color:{bottom:'#63852a'}}).fontColor('#63852a')
      List({ space: 10 }) {
        ForEach(ScenicDataAppraiseNew, (appreaise) => {
          ForEach(appreaise.content, (i) => {
            ListItem() {
              Row() {
                Image(i.img).width(95).height(60).borderRadius(5)
                Column() {
                  Text(i.title)
                    .maxLines(1)
                    .textOverflow({ overflow: TextOverflow.Ellipsis })
                    .fontWeight(FontWeight.Bold)
                  Row() {
                    Text(i.username).fontSize(14)
                    Text("观看次数:"+i.look+"W").fontSize(14)
                  }.width('100%').justifyContent(FlexAlign.SpaceBetween)
                }
                .width('100%')
                .padding({ left: 8 })
                .height(60)
                .justifyContent(FlexAlign.SpaceBetween)
                .layoutWeight(1)

              }.width('100%')
            }.width('100%')
          })

        })
      }.divider({strokeWidth:1,color:'#ffd0d0d0'})
    }.padding(12)
  }
}