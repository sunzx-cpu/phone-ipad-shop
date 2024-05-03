package com.mdd.front.validate.shop;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;
import java.io.Serializable;
import javax.validation.constraints.*;
import com.mdd.common.validator.annotation.IDMust;

/**
 * 优惠券参数
 * @author LikeAdmin
 */
@Data
@ApiModel("优惠券更新参数")
public class ShopCouponUpdateValidate implements Serializable {

    private static final long serialVersionUID = 1L;

    @IDMust(message = "id参数必传且需大于0")
    @ApiModelProperty(value = "主键")
    private Integer id;

    @NotNull(message = "name参数缺失")
    @ApiModelProperty(value = "名称")
    private String name;

    @NotNull(message = "tag参数缺失")
    @ApiModelProperty(value = "标签")
    private String tag;

    @NotNull(message = "price参数缺失")
    @ApiModelProperty(value = "面值")
    private Long price;

    @ApiModelProperty(value = "最小使用金额")
    private Long minPrice;

    @NotNull(message = "instr参数缺失")
    @ApiModelProperty(value = "使用说明")
    private String instr;

    @NotNull(message = "startTime参数缺失")
    @ApiModelProperty(value = "开始时间")
    private String startTime;

    @NotNull(message = "endTime参数缺失")
    @ApiModelProperty(value = "结束时间")
    private String endTime;

}
