package com.mdd.front.validate.shop;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;
import java.io.Serializable;
import javax.validation.constraints.*;
import com.mdd.common.validator.annotation.IDMust;

/**
 * 优惠券用户参数
 * @author LikeAdmin
 */
@Data
@ApiModel("优惠券用户更新参数")
public class ShopCouponUserUpdateValidate implements Serializable {

    private static final long serialVersionUID = 1L;

    @IDMust(message = "id参数必传且需大于0")
    @ApiModelProperty(value = "主键")
    private Integer id;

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
