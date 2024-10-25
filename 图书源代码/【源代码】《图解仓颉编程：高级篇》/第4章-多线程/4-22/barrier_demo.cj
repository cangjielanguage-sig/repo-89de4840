/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.sync.{Barrier, sleep}
import std.collection.ArrayList
import std.time.Duration
import std.random.Random

// 模拟数据处理工作流程
class DataProcessingWorkflow {
    let parts: Int64  // 大数据集将被分为parts个部分分批处理
    let compressBarrier: Barrier
    let transferBarrier: Barrier
    let decompressBarrier: Barrier

    init(parts: Int64) {
        this.parts = parts
        this.compressBarrier = Barrier(parts)
        this.transferBarrier = Barrier(parts)
        this.decompressBarrier = Barrier(parts)
    }

    // 分批压缩数据
    func compressData(partNo: Int64) {
        println("第${partNo}部分数据开始压缩...")
        sleep(Duration.millisecond * Random().nextInt64(2000))  // 模拟压缩过程
        println("第${partNo}部分数据压缩完成")

        compressBarrier.wait()  // 等待其他线程完成压缩工作
    }

    // 分批传输数据
    func transferData(partNo: Int64) {
        println("第${partNo}部分数据开始传输...")
        sleep(Duration.millisecond * Random().nextInt64(2000))  // 模拟传输过程
        println("第${partNo}部分数据传输完成")

        transferBarrier.wait()  // 等待其他线程完成传输工作
    }

    // 分批解压数据
    func decompressData(partNo: Int64) {
        println("第${partNo}部分数据开始解压...")
        sleep(Duration.millisecond * Random().nextInt64(2000))  // 模拟解压过程
        println("第${partNo}部分数据解压完成")

        decompressBarrier.wait()  // 等待其他线程完成解压工作
    }
    
    // 重组数据
    func recombineData() {
        println("所有数据块解压完成，开始数据重组...")
        sleep(Duration.millisecond * Random().nextInt64(2000))  // 模拟重组数据的过程
        println("数据重组完成\n数据处理流程结束")
    }
}

main() {
    let dataProcessing = DataProcessingWorkflow(4)
    let futureArrayList = ArrayList<Future<Unit>>()

    for (i in 1..=dataProcessing.parts) {
        let future = spawn {
            dataProcessing.compressData(i)
            dataProcessing.transferData(i)
            dataProcessing.decompressData(i)
        }
        futureArrayList.append(future)
    }

    for (future in futureArrayList) {
        future.get()
    }
    dataProcessing.recombineData()
}
