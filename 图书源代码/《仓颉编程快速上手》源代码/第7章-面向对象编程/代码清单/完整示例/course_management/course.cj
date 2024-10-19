/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

package course_management

// 删除open，加上abstract
abstract class Course {
    private let studentID: String  // 学生学号
    private var examScore: Int64   // 考试得分

    init(studentID: String, examScore: Int64) {
        this.studentID = studentID
        this.examScore = examScore
    }

    // 用于访问studentID的成员属性
    prop propStudentID: String {
        get() {
            studentID
        }
    }

    // 用于访问examScore的成员属性
    mut prop propExamScore: Int64 {
        get() {
            examScore
        }

        set(examScore) {
            if (examScore >= 0 && examScore <= 100) {
                this.examScore = examScore
            } else {
                println("对不起，参数错误无法修改！")
            }
        }
    }

    // 删除open和函数体，只保留函数签名（需要指明函数返回值类型）
    protected func calcTotalScore(): Int64
}
