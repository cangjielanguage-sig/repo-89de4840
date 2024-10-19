/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

package course_management

main() {
    var course: Course = Course("0011", 70)
    println("Course(\"0011\", 70)：")
    println("\t考试得分：${course.propExamScore}")
    println("\t课程得分：${course.calcTotalScore()}")

    course = PhysicalEducation("0012", 80)
    println("\nPhysicalEducation(\"0012\", 80)：")
    println("\t考试得分：${course.propExamScore}")
    println("\t课程得分：${course.calcTotalScore()}")

    course = Math("0013", 90, 100, 60)
    println("\nMath(\"0013\", 90, 100, 60)：")  
    println("\t考试得分：${course.propExamScore}")
    println("\t课程得分：${course.calcTotalScore()}")
}
