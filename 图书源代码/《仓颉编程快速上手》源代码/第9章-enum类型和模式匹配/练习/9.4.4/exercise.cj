/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

// 表示学生等级的enum类型
enum StudentGrade {
    | Pass(UInt8)  // 通过，参数为课程分数
    | Fail  // 未通过
}

main() {
    var studentGrades = [Pass(80), Pass(61), Pass(76)]
 
    var index = 0   // 表示当前索引，从0开始
    var grade = studentGrades[index]

    // 在while-let表达式中使用枚举模式
    while (let Pass(score) <- grade) {
        println(score)

        // 处理索引，将索引加1，操作下一个元素
        index++

        if (index < studentGrades.size) {
            // 如果索引没有越界，则将当前索引指向的数组元素赋给grade
            grade = studentGrades[index]
        } else {
            // 将grade的值赋为Fail，这将使得while-let中的模式匹配失败，循环结束
            grade = Fail
        }
    }
}
