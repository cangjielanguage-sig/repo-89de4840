/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

main() {
    var counter = 10
    var flag = false  // 表示是否找到了满足条件的数的标志，true表示找到了

    while (!flag) {  // 根据标志的值判断是否继续循环
        if (counter % 3 == 2 && counter % 5 == 3) {
            flag = true  // 如果找到满足要求的数，就将标志置为true
        } else {
            counter++
        }
    }

    println("满足要求的数为：${counter}")
}
