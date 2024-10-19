/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

// 该函数用于交换arr的索引为i和j的元素，如果交换成功，则返回true，否则返回false
func swap<T>(arr: Array<T>, i: Int64, j: Int64) where T <: Equatable<T> {
    // 检查i和j是否越界，如果索引越界，则返回false
    if (!(i >= 0 && i < arr.size && j >=0 && j < arr.size)) {
        return false
    }

    // 如果索引i和j对应的元素是相等的，那么直接返回false，不对Array做任何修改操作
    if (arr[i] == arr[j]) {
        return false
    }

    // 如果索引合法且待交换的元素不相等，则交换对应的元素
    let temp = arr[i]
    arr[i] = arr[j]
    arr[j] = temp
    true
}

main() {
    let numbers = [0, 1, 2, 0, 1, 2]
    println(numbers)

    // 调用泛型函数swap<T>交换numbers的元素
    var result = swap(numbers, 0, 1)
    println(result)
    println(numbers)

    result = swap(numbers, 2, 5)
    println(result)
    println(numbers)
}
