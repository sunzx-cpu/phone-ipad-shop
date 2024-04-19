package com.mdd.front.validate.shop;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

import javax.validation.constraints.NotNull;
import java.io.Serializable;
import java.math.BigDecimal;

@Data
@ApiModel("商品订单详情创建参数")
public class ShopOrderInfoCreateValidate implements Serializable {

    private static final long serialVersionUID = 1L;

    @NotNull(message = "orderId参数缺失")
    @ApiModelProperty(value = "商品订单id")
    private Integer orderId;

    @NotNull(message = "orderNo参数缺失")
    @ApiModelProperty(value = "商品订单号")
    private String orderNo;

    @ApiModelProperty(value = "商品id")
    private Integer goodsId;

    @NotNull(message = "goodsName参数缺失")
    @ApiModelProperty(value = "商品名称")
    private String goodsName;

    @NotNull(message = "image参数缺失")
    @ApiModelProperty(value = "商品图片")
    private String image;

    @NotNull(message = "price参数缺失")
    @ApiModelProperty(value = "商品价格")
    private BigDecimal price;

    @NotNull(message = "payNum参数缺失")
    @ApiModelProperty(value = "购买数量")
    private Integer payNum;

    @NotNull(message = "isReply参数缺失")
    @ApiModelProperty(value = "是否评价，0-未评价，1-已评价")
    private Integer isReply;

    @ApiModelProperty(value = "退款类型")
    private String afterSaleType;

    @ApiModelProperty(value = "退款金额")
    private String afterSaleAmount;

    @ApiModelProperty(value = "退款说明")
    private String afterSaleDescription;

    @ApiModelProperty(value = "上传凭证")
    private String imageUrlList;

}
