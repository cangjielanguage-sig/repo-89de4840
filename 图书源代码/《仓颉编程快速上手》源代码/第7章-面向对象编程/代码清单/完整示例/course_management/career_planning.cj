/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

package course_management

class CareerPlanning <: Course & GradeCalculable {
    init(studentID: String, examScore: Int64) {
        super(studentID, examScore)  // 通过super调用父类Course的构造函数
    }

    // 计算课程总评分
    protected func calcTotalScore() { 
        propExamScore
    }

    public func calcGrade() {
        let score = calcTotalScore()
        if (score < 60) {
            "不合格"
        } else {
            "合格"
        }
    }
}
