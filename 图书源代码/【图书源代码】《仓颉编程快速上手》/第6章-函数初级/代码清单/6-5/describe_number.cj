/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

// 根据输入的整数值返回相应的描述
func describeNumber(number: Int64) {
    if (number < 0) {
        return "负数"
    } else if (number == 0) {
        return "零"
    } else {
        return "正数"
    }
}

main() {
    println(describeNumber(-99))
    println(describeNumber(0))
    println(describeNumber(1))
}
