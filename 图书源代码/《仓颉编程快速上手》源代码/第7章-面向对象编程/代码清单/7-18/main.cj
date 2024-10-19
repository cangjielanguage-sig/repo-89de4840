/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

package course_management

main() {
    // PhysicalEducation对象
    let physicalEducation = PhysicalEducation("0011", 90)
    println("体育：")
    println("\t学号：${physicalEducation.propStudentID}")
    println("\t考试得分：${physicalEducation.propExamScore}")
    println("\t课程得分：${physicalEducation.calcTotalScore()}")

    // Math对象
    let math = Math("0011", 85, 90, 60)
    println("数学：")
    println("\t学号：${math.propStudentID}")
    println("\t考试得分：${math.propExamScore}")
    println("\t课程得分：${math.calcTotalScore()}")
}
