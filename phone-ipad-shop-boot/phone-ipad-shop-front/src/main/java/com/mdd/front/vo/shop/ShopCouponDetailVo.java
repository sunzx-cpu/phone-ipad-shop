package com.mdd.front.vo.shop;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

import java.io.Serializable;

@Data
@ApiModel("优惠券详情Vo")
public class ShopCouponDetailVo implements Serializable {

    private static final long serialVersionUID = 1L;

    @ApiModelProperty(value = "主键")
    private Integer id;

    @ApiModelProperty(value = "名称")
    private String name;

    @ApiModelProperty(value = "标签")
    private String tag;

    @ApiModelProperty(value = "面值")
    private Long price;

    @ApiModelProperty(value = "最小使用金额")
    private Long minPrice;

    @ApiModelProperty(value = "使用说明")
    private String instr;

    @ApiModelProperty(value = "开始时间")
    private String startTime;

    @ApiModelProperty(value = "结束时间")
    private String endTime;


}
