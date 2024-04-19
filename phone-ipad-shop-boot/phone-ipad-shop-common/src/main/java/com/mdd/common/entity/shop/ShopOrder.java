package com.mdd.common.entity.shop;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.List;

@Data
@ApiModel("商品订单实体")
public class ShopOrder implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(value="id", type= IdType.AUTO)
    @ApiModelProperty(value = "主键")
    private Integer id;

    @ApiModelProperty(value = "用户ID")
    private Integer userId;

    @ApiModelProperty(value = "商品订单号")
    private String orderNo;

    @ApiModelProperty(value = "订单状态 0待付款 1待发货 2待收货 3待评价 4已完成 5已取消")
    private Integer status;

    @ApiModelProperty(value = "支付类型 0支付宝 1微信 2余额支付")
    private Integer payType;

    @ApiModelProperty(value = "订单商品总数")
    private Integer totalNum;

    @ApiModelProperty(value = "订单总价")
    private BigDecimal totalPrice;

    @ApiModelProperty(value = "支付时间")
    private Long payTime;

    @ApiModelProperty(value = "取消时间")
    private Long cancelTime;

    @ApiModelProperty(value = "完成时间")
    private Long finishTime;

    @ApiModelProperty(value = "创建时间")
    private Long createTime;

    @ApiModelProperty(value = "更新时间")
    private Long updateTime;

    @ApiModelProperty(value = "收货人姓名")
    private String deliveryName;

    @ApiModelProperty(value = "收货人电话")
    private String deliveryPhone;

    @ApiModelProperty(value = "收货人地址")
    private String deliveryAddress;

    @TableField(exist = false)
    private List<ShopOrderInfo> orderInfos;

    @ApiModelProperty(value = "备注")
    private String remark;

    @ApiModelProperty(value = "退款类型")
    private String afterSaleType;

    @ApiModelProperty(value = "退款金额")
    private String afterSaleAmount;

    @ApiModelProperty(value = "退款说明")
    private String afterSaleDescription;

    @ApiModelProperty(value = "上传凭证")
    private String imageUrlList;

    @TableField(exist = false)
    private Integer couponId;
}