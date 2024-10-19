/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

package course_management

interface TeacherReplaceable {
    func printInfo(): Unit
}

class FullTimeTeacher <: TeacherReplaceable {
    public func printInfo() {
        println("全职教师 授课时间：工作日 全天")
    }
}

class PartTimeTeacher <: TeacherReplaceable {
    public func printInfo() {
        println("兼职教师 授课时间：周六 全天")
    }
}
