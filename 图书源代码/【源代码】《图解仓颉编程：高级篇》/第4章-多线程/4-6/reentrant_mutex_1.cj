/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.sync.{ReentrantMutex, sleep}
import std.time.Duration
import std.collection.ArrayList

let reentrantMutex = ReentrantMutex()  // 创建一个可重入互斥锁

// 尝试进行高质量的图片处理，如果资源可用则执行高质量处理，否则提供一个备选的轻量级处理
func processImage(image: String) {
    // 调用tryLock函数尝试获取锁
    if (reentrantMutex.tryLock()) {  // 成功获得锁，进行高质量处理
        try {
            highQualityProcess(image)
        } finally {
            reentrantMutex.unlock()  // 释放锁
        }
    } else {  // 获取锁失败，执行备选方案
        alternativeProcess(image)
    }
}

func highQualityProcess(image: String) {
    println("${image} 正在处理中...")
    sleep(Duration.millisecond * 100)  // 模拟图片处理过程
    println("${image} 高质量处理完毕")
}

func alternativeProcess(image: String) {
    println("资源繁忙，执行备选的轻量级处理：${image}")
    sleep(Duration.millisecond * 50)  // 模拟图片处理过程
    println("${image} 轻量级处理完毕")
}

main() {
    // 创建一个ArrayList来存储所有子线程对应的Future实例
    let futureArrayList = ArrayList<Future<Unit>>()

    // 创建5个子线程
    for (i in 1..=5) {
        let future = spawn {
            processImage("图片${i}")  // 处理图片
        }

        // 将子线程对应的Future实例添加到futureArrayList中
        futureArrayList.append(future)
    }

    // 等待所有子线程执行结束
    for (future in futureArrayList) {
        future.get()  // 阻塞主线程，直到future对应的子线程执行结束
    }
}
