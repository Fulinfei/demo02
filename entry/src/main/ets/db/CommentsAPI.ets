import prompt from '@ohos.prompt'
import router from '@ohos.router'
import dataRdb from '@ohos.data.rdb'
import { Rdb } from './Rdb'
import { Comments } from './Comments'

class CommentsAPI{

  //声明变量 表名 列 数据库对象 建表sql语句
  private tableName:string = ""
  private columns:Array<string> =[]
  private rdb:Rdb =null
  private sql_create_table=""

  constructor() {
    //对变量进行初始化
    this.tableName="comments"
    this.columns = ["id","title","score","content","time"]
    //Create Table IF NOT EXISTS 表名 (id INTEGER)
    this.sql_create_table="CREATE TABLE IF NOT EXISTS "+this.tableName+"("+
      'id INTEGER PRIMARY key AUTOINCREMENT,'
      +'title TEXT NOT NULL,'
      +'score TEXT,'
      +'content TEXT,'
      +'time TEXT'
      +")";
    //获取数据库连接
    this.rdb = new Rdb(this.sql_create_table)
    this.rdb.getRdbStore()
    console.log("获取数据库连接");
  }

  insertComments(comments){
    const valueBucket = JSON.parse(JSON.stringify(comments))
    this.rdb.rdbStore.insert(this.tableName,valueBucket,function (err,ret){
      if (ret==undefined) {
        prompt.showToast({message:"新增评论失败!"})
      }else {
        // prompt.showToast({ message: "新增评论成功!" })
        router.back()
      }
    })
  }

  async queryCommentsTitle(title){
    let resultList;
    let predicates = new dataRdb.RdbPredicates(this.tableName);
    let ret=predicates.equalTo("title",title);
    ret=await this.queryFromDB(ret);
    resultList = this.getListFromResultSet(ret);
    return resultList
  }

  async queryCommentsAll(){
    let resultList;
    let predicates = new dataRdb.RdbPredicates(this.tableName);
    let ret=await this.queryFromDB(predicates);
    resultList = this.getListFromResultSet(ret);
    return resultList
  }

  async  queryFromDB(predicates){
    let resultList;
    let promiseQuery = this.rdb.rdbStore.query(predicates,this.columns);
    await promiseQuery.then((resultSet)=>{
      resultList= resultSet;
    }).catch((err)=>{
      console.log(JSON.stringify(err))
    })
    return resultList
  }

  updateComments(comments) {
    const valueBucket = JSON.parse(JSON.stringify(comments));
    let predicates = new dataRdb.RdbPredicates(this.tableName);
    let ret = predicates.equalTo("id", comments.id);
    this.rdb.rdbStore.update(valueBucket, predicates, function (err, ret) {
      if (ret == undefined) {
        prompt.showToast({ message: "修改评论失败!" })
      } else {
        prompt.showToast({ message: "修改评论成功!" })
        router.back()
      }
    })
  }


  deleteCommentsById(commentsId) {
    let result
    let predicates = new dataRdb.RdbPredicates(this.tableName);
    predicates.equalTo("id", commentsId);
    this.rdb.rdbStore.delete(predicates, function (err, row) {
      result=row
    })
    return result
  }

  async deleteAll(){
    let result
    let predicates = new dataRdb.RdbPredicates(this.tableName);
    await this.rdb.rdbStore.delete(predicates).then((rows)=>{
      result=rows;
      prompt.showToast({message:"删除数据,rows:"+rows})
    })
    return result
  }

  getListFromResultSet(resultSet){
    let commentsList = [];
    for(let i=0;i<resultSet.rowCount;i++){
      resultSet.goToNextRow()
      let comments = new Comments(
        resultSet.getDouble(resultSet.getColumnIndex("id")),
        resultSet.getString(resultSet.getColumnIndex("title")),
        resultSet.getDouble(resultSet.getColumnIndex("score")),
        resultSet.getString(resultSet.getColumnIndex("content")),
        resultSet.getString(resultSet.getColumnIndex("time")),
      )

      commentsList.push(comments)
    }
    return commentsList;
  }



}

export default new CommentsAPI()