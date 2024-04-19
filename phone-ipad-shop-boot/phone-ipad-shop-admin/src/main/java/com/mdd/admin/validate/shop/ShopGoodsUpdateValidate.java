package com.mdd.admin.validate.shop;

import com.mdd.common.validator.annotation.IDMust;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

import javax.validation.constraints.NotNull;
import java.io.Serializable;
import java.math.BigDecimal;
import java.util.List;

/**
 * 商品参数
 * @author LikeAdmin
 */
@Data
@ApiModel("商品更新参数")
public class ShopGoodsUpdateValidate implements Serializable {

    private static final long serialVersionUID = 1L;

    @IDMust(message = "id参数必传且需大于0")
    @ApiModelProperty(value = "主键")
    private Integer id;

    @NotNull(message = "goodsName参数缺失")
    @ApiModelProperty(value = "名称")
    private String goodsName;

    @NotNull(message = "image参数缺失")
    @ApiModelProperty(value = "商品图片")
    private String image;

    @NotNull(message = "descript参数缺失")
    @ApiModelProperty(value = "商品简介")
    private String descript;

    @NotNull(message = "detail参数缺失")
    @ApiModelProperty(value = "商品详情")
    private String detail;

    @NotNull(message = "categoryId参数缺失")
    @ApiModelProperty(value = "分类id")
    private Integer categoryId;

    @NotNull(message = "price参数缺失")
    @ApiModelProperty(value = "商品价格")
    private BigDecimal price;

    @NotNull(message = "sales参数缺失")
    @ApiModelProperty(value = "销量")
    private Long sales;

    @NotNull(message = "stock参数缺失")
    @ApiModelProperty(value = "库存")
    private Long stock;

    @NotNull(message = "sort参数缺失")
    @ApiModelProperty(value = "排序")
    private Long sort;

    @NotNull(message = "isOnSale参数缺失")
    @ApiModelProperty(value = "是否上架(0-未上架 1-上架)")
    private String isOnSale;

    @NotNull(message = "isHot参数缺失")
    @ApiModelProperty(value = "是否热门(0-否 1-是)")
    private String isHot;

    @ApiModelProperty(value = "审核状态 0审核中 1审核通过 2审核不通过")
    private String verifyStatus;

    @ApiModelProperty(value = "规格 0单 1多")
    private String specType;

    @ApiModelProperty(value = "规格名称")
    private String specName;

    @ApiModelProperty(value = "规格参数")
    private List<ShopGoodsAttrUpdateValidate> attrs;

    @ApiModelProperty(value = "优惠价格")
    private String discPrice;
}
