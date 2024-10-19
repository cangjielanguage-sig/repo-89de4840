/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

package course_management

main() {
    // 传入的是全职教师
    let physicalEducation = PhysicalEducation("0011", 90, FullTimeTeacher())
    println("physicalEducation：")
    physicalEducation.printTeacherInfo()  // 输出教师信息
    physicalEducation.propTeacher = PartTimeTeacher()  // 更新教师为兼职教师
    physicalEducation.printTeacherInfo()  // 再次输出教师信息

    // 传入的是兼职教师
    let math = Math("0012", 88, 90, 50, PartTimeTeacher())
    println("math：")
    math.printTeacherInfo()  // 输出教师信息
    math.propTeacher = FullTimeTeacher()  // 更新教师为全职教师
    math.printTeacherInfo()  // 再次输出教师信息
}
