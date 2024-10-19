/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

package course_management

main() {
    // 将Course对象的引用赋给Course类型的变量course1
    let course1: Course = Course("0011", 70)
    println("课程得分：${course1.calcTotalScore()}")

    // 将Math对象的引用赋给Math类型的变量course2
    let course2: Math = Math("0012", 70, 80, 50)
    println("课程得分：${course2.calcTotalScore()}")

    // 将Math对象的引用赋给Course类型的变量course3
    let course3: Course = Math("0013", 90, 100, 60)
    println("课程得分：${course3.calcTotalScore()}")
}
