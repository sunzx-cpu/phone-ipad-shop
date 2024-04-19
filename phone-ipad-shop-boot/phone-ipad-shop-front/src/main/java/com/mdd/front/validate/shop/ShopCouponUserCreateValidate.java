package com.mdd.front.validate.shop;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;
import java.io.Serializable;
import javax.validation.constraints.*;

@Data
@ApiModel("优惠券用户创建参数")
public class ShopCouponUserCreateValidate implements Serializable {

    private static final long serialVersionUID = 1L;

    @NotNull(message = "userId参数缺失")
    @ApiModelProperty(value = "用户ID")
    private String userId;

    @NotNull(message = "couponId参数缺失")
    @ApiModelProperty(value = "优惠券id")
    private Long couponId;

    @NotNull(message = "status参数缺失")
    @ApiModelProperty(value = "使用状态 0-未使用 1-已使用 2-已过期")
    private Integer status;

}
