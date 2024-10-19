/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

package course_management

class PhysicalEducation {
    private let studentID: String  // 学生学号
    private var examScore: Int64   // 考试得分

    init(studentID: String, examScore: Int64) {
        this.studentID = studentID
        this.examScore = examScore
    }

    // 没有使用mut修饰的成员属性不允许赋值
    prop propStudentID: String { 
        // 成员属性propStudentID只有getter
        get() {
            studentID
        }
    }

    // 使用mut修饰的成员属性可以赋值
    mut prop propExamScore: Int64 {
        // 成员属性propExamScore的getter
        get() {
            examScore
        }

        // 成员属性propExamScore的setter
        set(examScore) {
            if (examScore >= 0 && examScore <= 100) {
                this.examScore = examScore
            } else {
                println("对不起，参数错误无法修改！")
            }
        }
    }

    // 计算课程总评分
    func calcTotalScore() { 
        examScore
    }
}
