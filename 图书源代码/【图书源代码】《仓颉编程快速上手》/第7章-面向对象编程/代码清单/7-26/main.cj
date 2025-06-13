/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

package course_management

func calcScoreByCourse(course: Course) {
    println("\n考试得分：${course.propExamScore}")
    println("课程得分：${course.calcTotalScore()}")
}

main() {
    calcScoreByCourse(Course("0011", 70))
    calcScoreByCourse(PhysicalEducation("0012", 80))
    calcScoreByCourse(Math("0013", 90, 100, 60))
}
