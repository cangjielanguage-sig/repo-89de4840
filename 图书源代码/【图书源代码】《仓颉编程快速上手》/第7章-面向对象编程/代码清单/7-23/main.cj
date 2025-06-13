/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

package course_management

main() {
    let physicalEducation = PhysicalEducation("0012", 90) 
    println("physicalEducation的授课教师信息：")
    physicalEducation.printTeacherInfo()

    let math = Math("0013", 85, 90, 60)
    println("math的授课教师信息：")
    math.printTeacherInfo()
}
