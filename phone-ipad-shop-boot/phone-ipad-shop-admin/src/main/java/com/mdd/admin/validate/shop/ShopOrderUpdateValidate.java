package com.mdd.admin.validate.shop;

import com.baomidou.mybatisplus.annotation.TableField;
import com.mdd.common.entity.shop.ShopOrderInfo;
import com.mdd.common.validator.annotation.IDMust;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.List;

/**
 * 商品订单参数
 * @author LikeAdmin
 */
@Data
@ApiModel("商品订单更新参数")
public class ShopOrderUpdateValidate implements Serializable {

    private static final long serialVersionUID = 1L;

    @IDMust(message = "id参数必传且需大于0")
    @ApiModelProperty(value = "主键")
    private Integer id;

    @ApiModelProperty(value = "用户ID")
    private Integer userId;

    @ApiModelProperty(value = "用户昵称")
    private String nickName;

    @ApiModelProperty(value = "联系电话")
    private String mobile;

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
    private String payTime;

    @ApiModelProperty(value = "取消时间")
    private String cancelTime;

    @ApiModelProperty(value = "完成时间")
    private String finishTime;

    @ApiModelProperty(value = "创建时间")
    private String createTime;

    @ApiModelProperty(value = "更新时间")
    private String updateTime;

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
}
