package com.mdd.admin.validate.shop;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;
import java.io.Serializable;
import java.math.BigDecimal;
import javax.validation.constraints.*;

@Data
@ApiModel("商品属性创建参数")
public class ShopGoodsAttrCreateValidate implements Serializable {

    private static final long serialVersionUID = 1L;

    @NotNull(message = "goodsId参数缺失")
    @ApiModelProperty(value = "商品id")
    private Integer goodsId;

    @NotNull(message = "attrName参数缺失")
    @ApiModelProperty(value = "属性名")
    private String attrName;

    @NotNull(message = "attrValue参数缺失")
    @ApiModelProperty(value = "属性值")
    private String attrValue;

    @NotNull(message = "stock参数缺失")
    @ApiModelProperty(value = "库存")
    private Long stock;

    @NotNull(message = "price参数缺失")
    @ApiModelProperty(value = "价格")
    private BigDecimal price;

    @NotNull(message = "sort参数缺失")
    @ApiModelProperty(value = "排序")
    private Long sort;

}
