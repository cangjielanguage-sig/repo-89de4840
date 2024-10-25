/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.sync.{Semaphore, sleep}
import std.collection.ArrayList
import std.time.Duration
import std.random.Random
 
// 表示停车场
class ParkingLot {
    private let semaphore: Semaphore
 
    // 构造函数，参数spaceCount用于指定停车位的个数
    init(spaceCount: Int64) {
        semaphore = Semaphore(spaceCount)
    }
 
    // 停车
    func attemptToParkCar() {
        if (semaphore.tryAcquire()) {
            try {
                println("汽车${Thread.currentThread.id} 已停车")
                sleep(Duration.millisecond * Random().nextInt64(4000))  // 模拟停车时间 
            } finally {
                semaphore.release()  // 释放一个停车位
                println("汽车${Thread.currentThread.id} 已离开")
            }
        } else {
            println("没有停车位 汽车${Thread.currentThread.id} 放弃停车并离开")
        }
    }
}
 
main() {
    let parkingLot = ParkingLot(3)  // 创建一个有3个停车位的停车场
    let futureArrayList = ArrayList<Future<Unit>>()
 
    // 创建5个子线程，每个子线程对应一辆要停车的汽车
    for (_ in 0..5) {
        let future = spawn {
            parkingLot.attemptToParkCar()
        }
        futureArrayList.append(future)
    }

    for (future in futureArrayList) {
        future.get()
    }
}
