/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

package course_management

main() {
    var gradeCalculable: GradeCalculable

    gradeCalculable = Math("0011", 90, 100, 60)
    println("Math：")
    println("\t得分等级：${gradeCalculable.calcGrade()}")

    gradeCalculable = CareerPlanning("0012", 70)
    println("CareerPlanning：")  
    println("\t得分等级：${gradeCalculable.calcGrade()}")
}
