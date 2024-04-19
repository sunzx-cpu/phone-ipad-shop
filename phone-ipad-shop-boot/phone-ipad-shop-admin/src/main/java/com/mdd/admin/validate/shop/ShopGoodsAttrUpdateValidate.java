package com.mdd.admin.validate.shop;

import com.mdd.common.validator.annotation.IDMust;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

import javax.validation.constraints.NotNull;
import java.io.Serializable;
import java.math.BigDecimal;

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
    private String specName;

    @NotNull(message = "attrValue参数缺失")
    @ApiModelProperty(value = "属性值")
    private String attrValue;
    private String specValue;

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
