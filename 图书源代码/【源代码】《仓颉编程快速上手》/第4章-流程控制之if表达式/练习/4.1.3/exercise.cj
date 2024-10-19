/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

/*
 * math、physics和chemistry分别表示数学、物理和化学的分数，类型都为Int64
 *
 * 数学及格，物理不及格
 * math >= 60 && physics < 60
 *
 * 数学和物理中至少有一门及格
 * math >= 60 || physics >= 60
 *
 * 数学和物理中只有一门及格
 * (math >= 60 && physics < 60) || (math < 60 && physics >= 60)
 *
 * 数学及格，物理和化学中至少有一门及格
 * math >= 60 && (physics >= 60 || chemistry >= 60)
 *
 * 数学、物理和化学中至少有一门及格
 * !(math < 60 && physics < 60 && chemistry < 60)
 * 或
 * math >= 60 || physics >= 60 || chemistry >= 60
 */
main() {}
