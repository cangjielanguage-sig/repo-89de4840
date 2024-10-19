/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

package course_management

main() {
    let physicalEducation = PhysicalEducation("0011", 90)
    println("学号：${physicalEducation.studentID}")
    println("考试得分：${physicalEducation.examScore}")
    println("课程得分：${physicalEducation.calcTotalScore()}")
}
