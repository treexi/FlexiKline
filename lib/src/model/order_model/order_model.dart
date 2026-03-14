
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';
import '../../framework/serializers.dart';
part 'order_model.g.dart';


@CopyWith()
@FlexiModelSerializable
class OrderModel implements Comparable<OrderModel> {
  OrderModel({
    required this.id,
    this.index,
    this.profit,
    this.amount,
    this.price,
    this.title,
    this.symbol,
    this.isBuy,
    this.startX,
    this.profitBgColor,
    this.amountBgColor,
    this.priceBgColor,
    this.profitTextColor,
    this.amountTextColor,
    this.priceTextColor,
    this.titleTextColor,
    this.orderPrice,
    this.baseSize,
    this.openPrice,
    this.margin,
    this.isLoss,
    this.isTsdl,
  });
  @JsonKey()
  final int id;
  @JsonKey()
  int? index; /// 历史委托使用
  @JsonKey()
  String? profit;
  @JsonKey()
  String? amount;
  @JsonKey()
  String? price;
  @JsonKey()
  String? title;
  @JsonKey()
  String? symbol;
  @JsonKey()
  bool? isBuy = false;
  @JsonKey()
  double? startX;
  @JsonKey()
  int? profitBgColor;
  @JsonKey()
  int? amountBgColor;
  @JsonKey()
  int? priceBgColor;
  @JsonKey()
  int? profitTextColor;
  @JsonKey()
  int? amountTextColor;
  @JsonKey()
  int? priceTextColor;
  @JsonKey()
  int? titleTextColor;
  @JsonKey()
  String? orderPrice; //限价
  @JsonKey()
  double? baseSize; //张数
  @JsonKey()
  double? openPrice; //买入价
  @JsonKey()
  double? margin; //买入价
  @JsonKey()
  bool? isLoss = false; //true  止损  false  止盈
  @JsonKey()
  bool? isTsdl = false; //是止盈止损数据


  @override
  int compareTo(OrderModel other) {
    return other.id - id;
  }
}
