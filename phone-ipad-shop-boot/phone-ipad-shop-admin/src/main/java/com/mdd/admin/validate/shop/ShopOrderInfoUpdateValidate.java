package com.mdd.admin.validate.shop;

import com.mdd.common.validator.annotation.IDMust;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

import javax.validation.constraints.NotNull;
import java.io.Serializable;
import java.math.BigDecimal;

/**
 * 商品订单详情参数
 * @author LikeAdmin
 */
@Data
@ApiModel("商品订单详情更新参数")
public class ShopOrderInfoUpdateValidate implements Serializable {

    private static final long serialVersionUID = 1L;

    @IDMust(message = "id参数必传且需大于0")
    @ApiModelProperty(value = "主键")
    private Integer id;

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

    @ApiModelProperty(value = "商品属性id")
    private Integer attrId;

}
