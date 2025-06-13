/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

enum PaymentMethod {
    | Cash | CreditCard(String) | BankTransfer(String, String)
}

func matchEnumValue(enumValue: PaymentMethod) {
    match (enumValue) {
        case Cash => println("现金支付\n")
        case CreditCard(cardId) => println("信用卡支付\n\t信用卡号：${cardId}\n")
        case BankTransfer(bankName, userId) =>
            println("银行转账\n\t银行名称：${bankName}\n\t银行账号：${userId}\n")
    }
}

main() {
    var paymentMethod = Cash
    matchEnumValue(paymentMethod)

    paymentMethod = BankTransfer("某银行", "0110")
    matchEnumValue(paymentMethod)
}
