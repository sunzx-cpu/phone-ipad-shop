package com.mdd.admin.validate.shop;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

import javax.validation.constraints.NotNull;
import java.io.Serializable;
import java.math.BigDecimal;

@Data
@ApiModel("商品活动创建参数")
public class ShopGoodsActivityCreateValidate implements Serializable {

    private static final long serialVersionUID = 1L;

    @NotNull(message = "goodsId参数缺失")
    @ApiModelProperty(value = "商品id")
    private Integer goodsId;

    @NotNull(message = "name参数缺失")
    @ApiModelProperty(value = "名称")
    private String name;

    @NotNull(message = "startTime参数缺失")
    @ApiModelProperty(value = "开始时间")
    private String startTime;

    @NotNull(message = "endTime参数缺失")
    @ApiModelProperty(value = "结束时间")
    private String endTime;

    @NotNull(message = "endFlag参数缺失")
    @ApiModelProperty(value = "活动是否结束（0-否 1-是）")
    private String endFlag;

    @NotNull(message = "sort参数缺失")
    @ApiModelProperty(value = "排序")
    private Long sort;

    @ApiModelProperty(value = "限购数量")
    private Long limitBuy;

    @ApiModelProperty(value = "促销价格")
    private BigDecimal cprice;
}
