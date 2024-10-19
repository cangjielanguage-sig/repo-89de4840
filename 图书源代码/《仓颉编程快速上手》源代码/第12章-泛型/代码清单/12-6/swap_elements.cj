/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

// 该函数用于交换arr的索引为i和j的元素，如果交换成功，则返回true，否则返回false
func swap<T>(arr: Array<T>, i: Int64, j: Int64) {
    // 检查i和j是否越界，如果索引越界，则返回false
    if (!(i >= 0 && i < arr.size && j >=0 && j < arr.size)) {
        return false
    }

    // 如果索引合法，则交换对应的元素
    let temp = arr[i]
    arr[i] = arr[j]
    arr[j] = temp
    true
}

main() {
    let rivers = ["长江", "黄河", "黑龙江", "松花江", "珠江"]
    println(rivers)

    // 调用泛型函数swap<T>交换rivers的元素
    var result = swap<String>(rivers, 0, 1)
    println(result)
    println(rivers)

    result = swap(rivers, 0, -1)
    println(result)
    println(rivers)
}
