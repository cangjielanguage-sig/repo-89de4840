/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

main() {
    var counter = 10

    do {
        if (counter % 3 == 2 && counter % 5 == 3) {
            break  // 如果找到了满足条件的数，则立即结束循环
        } else {
            counter++
        }
    } while (true)

    println("满足要求的数为：${counter}")
}
