package com.mdd.front.vo.shop;

import com.mdd.front.validate.shop.ShopGoodsAttrUpdateValidate;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.List;

@Data
@ApiModel("商品列表Vo")
public class ShopGoodsListedVo implements Serializable {

    private static final long serialVersionUID = 1L;

    @ApiModelProperty(value = "主键")
    private Integer id;

    @ApiModelProperty(value = "名称")
    private String goodsName;

    @ApiModelProperty(value = "商品图片")
    private String image;

    @ApiModelProperty(value = "商品简介")
    private String descript;

    @ApiModelProperty(value = "商品详情")
    private String detail;

    @ApiModelProperty(value = "分类id")
    private Integer categoryId;
    private String categoryName;

    @ApiModelProperty(value = "商品价格")
    private BigDecimal price;

    @ApiModelProperty(value = "销量")
    private Long sales;

    @ApiModelProperty(value = "库存")
    private Long stock;

    @ApiModelProperty(value = "排序")
    private Long sort;

    @ApiModelProperty(value = "是否上架(0-未上架 1-上架)")
    private String isOnSale;

    @ApiModelProperty(value = "创建时间")
    private String createTime;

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
