import Prompt from '@system.prompt';
import router from '@ohos.router';
import { Comments } from '../../db/Comments';
import CommentsAPI from '../../db/CommentsAPI';


@Preview
@Component
export struct CommentsPage {
  @State commentstitle: string = '';
  @State commentsList:Comments[]=[]
  @State result:string=''


  @Builder itemEnd(item:Comments){
    Row(){

      Image($r('app.media.update')).width(25).height(25).margin(5).onClick(()=>{
        Prompt.showToast({message:'修改'})
      }).onClick(()=>{
        router.pushUrl({url:'pages/addcomments',
          params:{action:'修改',
            id:item.id,
            title:item.title,
            score:item.score,
            content:item.content,
            time:item.time
          }
        })
      })

      Image($r('app.media.delete')).width(25).height(25).margin(5).onClick(()=>{

        CommentsAPI.deleteCommentsById(item.id)
        this.queryAllComments()
        Prompt.showToast({message:'删除咯'})

      })
    }
  }


  build() {
    Column(){

      Column(){
        Text("景区评论").fontColor('#fff').height(35).fontSize(20).fontWeight(FontWeight.Bold).letterSpacing(3)
        Row(){
          TextInput({placeholder:'请输入评论'})
            .onChange((val)=>{
              this.commentstitle=val
            }).layoutWeight(1).backgroundColor('#00ffffff')

          Row(){
            Image($r('app.media.search'))
              .width(18)
              .onClick(()=>{
                if(!this.checkCommentsData())
                  return
                this.queryCommentsName()
              })
          }.backgroundColor('#fff').margin({right:1}).width(45).borderRadius(30).justifyContent(FlexAlign.Center).border({width:1,color:'#83bc3a'}).height(32)
          }.backgroundColor('#fff').borderRadius(30)



        Row({space:10}){
          Text('查询全部数据')
            .border({width:{bottom:1},color:{bottom:'#fff'}})
            .fontColor('#fff')
            .lineHeight(26)
            .width(120)
            .textAlign(TextAlign.Center)
            .onClick(()=>{
              this.queryAllComments()
            })
          Text('删除全部数据')
            .border({width:{bottom:1},color:{bottom:'#fff'}})
            .fontColor('#fff')
            .lineHeight(26)
            .width(120)
            .textAlign(TextAlign.Center)
            .onClick(()=>{
              this.deleteAllComments()
            })
        }
      }.backgroundColor('#83bc3a').padding(10)


      List({space:14}){
        ForEach(this.commentsList,(item:Comments)=>{
          ListItem(){
            Column(){
              Row(){
                Text(item.title).fontWeight(FontWeight.Bold).fontSize(18)
                Text("评分: "+item.score).fontSize(13).fontColor('#999')
              }.justifyContent(FlexAlign.SpaceBetween).width('100%')

              Text(item.content).width('100%').border({width:{bottom:1},color:{bottom:"#ffcacaca"}}).fontColor("#666").fontSize(14)
              Text("发布日期："+item.time).textAlign(TextAlign.End).width('100%').fontSize(12).fontColor('#999')
            }

          }.width('100%')
          .backgroundColor("#fff6f6f6")
          .borderRadius(6)
          .padding(5)
          .onClick(()=>{
            router.pushUrl({url:'pages/Comments/addcomments',params:{
              action:'修改',
              id:item.id,
              title:item.title,
              score:item.score,
              content:item.content,
              time:item.time
            }})
          }).swipeAction({end:this.itemEnd(item)})
        })
      }.divider({strokeWidth:1,color:'#eee'}).layoutWeight(1).width('100%').height('100%').padding(10)


      Column(){
        Text('添加评论').fontSize(18).fontColor('#007dfe')
          .border({width:1,color:'#83bc3a'})
          .width('100%')
          .height(40)
          .textAlign(TextAlign.Center)
          .borderRadius(30)
          .fontColor('#83bc3a')
          .onClick(()=>{
            router.pushUrl({url:'pages/Comments/addcomments'})
          })
      }.padding(10)



    }
  }

  //数据校验
  checkCommentsData(){
    if (this.commentstitle=='') {
      Prompt.showToast({message:'评论标题不能为空！'})
      return false
    }
    return true
  }

  //查询所有用户
  queryAllComments(){
    CommentsAPI.queryCommentsAll().then((ret)=>{
      this.commentsList=ret
      if (this.commentsList.length==0) {
        Prompt.showToast({message:'暂无评论！'})
      }
    })



  }

  //按姓名查询
  queryCommentsName() {
    CommentsAPI.queryCommentsTitle(this.commentstitle).then((ret) => {
      this.commentsList = ret
      if (this.commentsList.length == 0) {
        Prompt.showToast({ message: '暂无评论！' })
      }
    })
  }

  //删除全部
  deleteAllComments(){
    CommentsAPI.deleteAll().then((ret)=>{
      if (ret>0) {
        this.commentsList=[]
      }
    })
  }
  addComments(){
    CommentsAPI.deleteCommentsById(91)
    CommentsAPI.deleteCommentsById(92)
    CommentsAPI.deleteCommentsById(93)
    CommentsAPI.deleteCommentsById(94)
    CommentsAPI.deleteCommentsById(95)
    let sql1 = new Comments(91,'青秀山风景区','4','人太多了，观光车又难等，只建议工作日去其他时候不建议','2024-10-11')
    let sql2 = new Comments(92,'狮山公园','3','还可以，游乐设施也不用排队很久','2024-08-11')
    let sql3 = new Comments(93,'南宁市园博园','4','太山卡拉了，而且又没有直达的地铁','2024-01-11')
    let sql4 = new Comments(94,'人民公园','4','还可以，大爷大妈有点多','2024-10-11')
    let sql5 = new Comments(95,'南湖公园','5','适合跑步','2024-10-11')

    CommentsAPI.insertComments(sql1)
    CommentsAPI.insertComments(sql2)
    CommentsAPI.insertComments(sql3)
    CommentsAPI.insertComments(sql4)
    CommentsAPI.insertComments(sql5)
  }



  //页面显示时

  //将用户列表转换到字符串显示
  display(){
    let s=''
    for (let index = 0; index < this.commentsList.length; index++) {
      s+=this.commentsList[index].toString()
    }
    this.result=s
  }






}