/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

package course_management

// Math类继承了Course类
class Math <: Course & GradeCalculable {
    private var attendanceScore: Int64  // 出勤得分
    private var examRate: Int64  // 考试得分占课程总评分的百分比的整数部分
    private var teacher: TeacherReplaceable  // 授课教师

    init(studentID: String, examScore: Int64, attendanceScore: Int64, 
            examRate: Int64, teacher: TeacherReplaceable) {
        // 通过super调用父类的构造函数对studentID和examScore完成初始化
        super(studentID, examScore)
        // 对attendanceScore和examRate进行初始化
        this.attendanceScore = attendanceScore
        this.examRate = examRate
        this.teacher = teacher
    }

    // 用于访问attendanceScore的成员属性
    mut prop propAtdScore: Int64 {
        get() {
            attendanceScore
        }

        set(attendanceScore) {
            this.attendanceScore = attendanceScore
        }
    }

    // 用于访问examRate的成员属性
    mut prop propExamRate: Int64 {
        get() {
            examRate
        }

        set(examRate) {
            // 考试得分在课程得分中的占比不得低于50%
            if (examRate >= 50 && examRate <= 100) {
                this.examRate = examRate
            } else {
                println("对不起，您输入的比例有误，无法修改！")
            }
        }
    }

    mut prop propTeacher: TeacherReplaceable {
        get() {
            teacher
        }

        set(teacher) {
            this.teacher = teacher
        }
    }

    // 实现父类的抽象函数
    protected func calcTotalScore() {
        // 课程总评分由出勤得分和考试得分两部分构成
        let score1 = Float64(attendanceScore * (100 - examRate)) / 100.0
        let score2 = Float64(propExamScore * examRate) / 100.0
        Int64(score1 + score2)
    }

    func printTeacherInfo() {
        teacher.printInfo()
    }

    public func calcGrade() {
        let score = calcTotalScore()
        if (score < 60) {
            "不及格"
        } else if (score < 80) {
            "及格"
        } else if (score < 90) {
            "良好"
        } else {
            "优秀"
        } 
    }
}
