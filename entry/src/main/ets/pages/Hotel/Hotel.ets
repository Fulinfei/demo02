import { HotelJSONData } from './HotelData'

@Preview
@Component
export struct Hotel {
  @State hotelname:string=''
  @State hoteSearch:string = ''
  @State arrhote:any[] = []
  @State arrhote2:any[] = []

  search(){
    this.hoteSearch = this.hotelname
    if (this.hoteSearch != '') {
      for (let i = 0; i < HotelJSONData.length; i++) {
        if (HotelJSONData[i].name.toLowerCase().includes(this.hoteSearch) == true) {
          this.arrhote.pop()
          this.arrhote.push(HotelJSONData[i])
        }
      }
    }else{
      this.hoteSearch == ''
    }
  }


  build() {
    Column() {
      Column(){
        Text('热门酒店').margin({bottom:10,top:5}).fontSize(24).fontWeight(FontWeight.Bold).fontColor(Color.White)
        Row(){
          TextInput({placeholder:'请输入酒店名称'}).onChange((val)=>{
            this.hotelname = val
          }).layoutWeight(1).border({width:1,color:'#fff'}).fontColor('#fff').backgroundColor('#00ffffff')
          Button('搜索').onClick(()=>{
            this.search()
          }).backgroundColor("#fff").fontColor('#6ec014').height(35).margin({left:5})
        }
      }.padding({left:10,right:10}).margin({bottom:15})


      if (this.hoteSearch != ''){
        List({space:14}) {
          ForEach(this.arrhote, (item) => {
            ListItem() {
              Row() {
                Image(item.imgURL).width(100).height(60).borderRadius(5)
                Row() {
                  Column(){
                    Text(item.name).fontWeight(FontWeight.Bold).margin({bottom:5})
                    Text(item.time).fontSize(12).margin({bottom:5})
                    Text(item.address).fontSize(13).maxLines(1).textOverflow({overflow:TextOverflow.Ellipsis}).width('100%')

                  }.alignItems(HorizontalAlign.Start).layoutWeight(1).margin({left:10})
                  Column(){
                    Text(item.price).fontWeight(FontWeight.Bold).fontColor('#ffdb3030')
                    Text('入住').fontWeight(FontWeight.Bold)
                  }.border({width:1,color:'red'}).borderRadius(5).padding(4).margin({left:6})
                }
              }
            }
          })
        }.backgroundColor('#fff').padding({top:15,bottom:15,right:10,left:10}).borderRadius(8)
      }else if (this.hoteSearch == ''){
        List({space:14}) {
          ForEach(HotelJSONData, (item) => {
            ListItem() {
              Row() {
                Image(item.imgURL).width(100).height(60).borderRadius(5)
                Row() {
                  Column(){
                    Text(item.name).fontWeight(FontWeight.Bold).margin({bottom:5})
                    Text(item.time).fontSize(12).margin({bottom:5})
                    Text(item.address).fontSize(13).maxLines(1).textOverflow({overflow:TextOverflow.Ellipsis}).width('100%')

                  }.alignItems(HorizontalAlign.Start).margin({left:10}).width('51%')
                  Column(){
                    Text(item.price).fontWeight(FontWeight.Bold).fontColor('#ffdb3030')
                    Text('入住').fontWeight(FontWeight.Bold)
                  }.border({width:1,color:'red'}).borderRadius(5).padding(4).margin({left:15})
                }.justifyContent(FlexAlign.SpaceBetween)
              }
            }.width('100%')
          })
        }.backgroundColor('#fff').padding({top:15,bottom:15,right:10,left:10}).borderRadius(8)
      }




    }.width('100%').height('100%').backgroundColor('#6ec014')
  }
}