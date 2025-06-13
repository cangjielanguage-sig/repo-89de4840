/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

// public泛型类GenericClass<T>
public class GenericClass<T> {}

// 包外不可见的类型C
class C {}

// 编译错误：public泛型类型GenericClass的实例gc1中不可以使用包外不可见的类型C作为类型实参
public let gc1 = GenericClass<C>()

// 编译通过
public let gc2 = GenericClass<Int64>()
let gc3 = GenericClass<C>()
