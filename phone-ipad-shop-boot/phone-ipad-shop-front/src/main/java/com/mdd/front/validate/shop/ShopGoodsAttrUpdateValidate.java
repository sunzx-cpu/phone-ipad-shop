package com.mdd.front.validate.shop;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;
import java.io.Serializable;
import javax.validation.constraints.*;
import java.math.BigDecimal;
import com.mdd.common.validator.annotation.IDMust;

/**
 * 商品属性参数
 * @author LikeAdmin
 */
@Data
@ApiModel("商品属性更新参数")
public class ShopGoodsAttrUpdateValidate implements Serializable {

    private static final long serialVersionUID = 1L;

    @IDMust(message = "id参数必传且需大于0")
    @ApiModelProperty(value = "主键")
    private Integer id;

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
