/**
 * 订单状态枚举
 */
export enum OrderStatus {
  /** 待付款 */
  PENDING_PAYMENT = 'PENDING_PAYMENT',
  /** 待发货 */
  PENDING_SHIPMENT = 'PENDING_SHIPMENT',
  /** 运输中 */
  IN_TRANSIT = 'IN_TRANSIT',
  /** 已完成 */
  COMPLETED = 'COMPLETED',
  /** 已取消 */
  CANCELLED = 'CANCELLED',
  /** 已退款 */
  REFUNDED = 'REFUNDED',
  /** 待处理 */
  PENDING = 'PENDING',
  /** 部分发货 */
  PARTIALLY_SHIPPED = 'PARTIALLY_SHIPPED',
  /** 退货中 */
  RETURNING = 'RETURNING',
  /** 已退货 */
  RETURNED = 'RETURNED'
}