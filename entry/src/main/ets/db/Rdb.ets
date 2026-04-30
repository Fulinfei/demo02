import dataRdb from '@ohos.data.rdb'

//声明这个类
export class Rdb{
  //1.数据库的实例
  rdbStore: dataRdb.RdbStore = null
  //2.执行sql语句的 回调函数
  private promiseExecSql: any=null
  //3.创建表的SQL语句
  private sqlCreateTable:string =""
  //4.RDB的配置 指定保存数据库的名字
  private STORE_CONFIG = {
    name: 'my.db',
  }

  //构造函数,需要传入一个sql语句(创建表的),把这个语句保存到自己的私有变量中
  constructor(sqlCreateTable) {
    this.sqlCreateTable = sqlCreateTable
  }
  //一个异步的函数 用来获取 数据库对象
  async getRdbStore(){
    //单例设计模式
    if(this.rdbStore!=null)
    {
      //如果数据库实例不是空的，直接把sql语句执行的回调(promise)返回回去
      return this.rdbStore.executeSql(this.sqlCreateTable)
    }
    //如果数据库实例是空的,就创建实例
    //1.初始化 rdb(关系数据库)参数
    //用promise 接收创建数据库的 回调函数,这个对象就代表创建完成之后，我们可以做的事情
    let promise= dataRdb.getRdbStore(globalThis.getContext(),this.STORE_CONFIG,2)
    await promise.then( async  (rdbStore)=>{
      //给我们自己的数据库对象变量 赋值(因为已经创建成功了)
      this.rdbStore=rdbStore;
      //创建一个表
      this.promiseExecSql = rdbStore.executeSql(this.sqlCreateTable)
    } ).catch((err)=>{
      console.log("err"+JSON.stringify(err))
    })
  }

}