package com.mdd.front.validate.shop;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

import java.io.Serializable;

@Data
@ApiModel("商品订单搜素参数")
public class ShopOrderSearchValidate implements Serializable {

    private static final long serialVersionUID = 1L;

    @ApiModelProperty(value = "商品订单号")
    private String orderNo;

    @ApiModelProperty(value = "订单状态 0待付款 1待发货 2待收货 3待评价 4已完成 5已取消")
    private Integer status;

    @ApiModelProperty(value = "支付类型 0支付宝 1微信 2余额支付")
    private Integer payType;

    private Integer userId;

}
