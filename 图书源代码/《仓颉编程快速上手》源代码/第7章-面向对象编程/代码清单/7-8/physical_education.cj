/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

package course_management

class PhysicalEducation {
    let studentID: String  // 学生学号
    var examScore: Int64   // 考试得分

    init(studentID: String, examScore: Int64) {
        this.studentID = studentID
        this.examScore = examScore
    }

    // 计算课程总评分
    func calcTotalScore() { 
        examScore
    }
}
