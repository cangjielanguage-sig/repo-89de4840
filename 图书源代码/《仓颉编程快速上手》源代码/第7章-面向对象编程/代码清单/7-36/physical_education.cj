/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

package course_management

// PhysicalEducation类继承了Course类
class PhysicalEducation <: Course {
    private var teacher = PartTimeTeacher()  // 授课教师

    init(studentID: String, examScore: Int64) {
        super(studentID, examScore)  // 通过super调用父类Course的构造函数
    }

    func printTeacherInfo() {
        teacher.printInfo()
    }

    // 实现父类的抽象函数
    protected func calcTotalScore() {
        propExamScore
    }
}
