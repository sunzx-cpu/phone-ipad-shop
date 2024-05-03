package com.mdd.front.validate.shop;

import com.mdd.common.validator.annotation.IDMust;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

import javax.validation.constraints.NotNull;
import java.io.Serializable;

/**
 * 用户地址参数
 * @author LikeAdmin
 */
@Data
@ApiModel("用户地址更新参数")
public class ShopAddressUpdateValidate implements Serializable {

    private static final long serialVersionUID = 1L;

    @IDMust(message = "id参数必传且需大于0")
    @ApiModelProperty(value = "主键")
    private Integer id;

    @NotNull(message = "userId参数缺失")
    @ApiModelProperty(value = "用户ID")
    private Integer userId;

    @NotNull(message = "realName参数缺失")
    @ApiModelProperty(value = "收货人姓名")
    private String realName;

    @NotNull(message = "phone参数缺失")
    @ApiModelProperty(value = "收货人电话")
    private String phone;

    @NotNull(message = "province参数缺失")
    @ApiModelProperty(value = "收货人所在省")
    private String province;

    @NotNull(message = "city参数缺失")
    @ApiModelProperty(value = "收货人所在市")
    private String city;

    @NotNull(message = "cityId参数缺失")
    @ApiModelProperty(value = "城市id")
    private Long cityId;

    @NotNull(message = "district参数缺失")
    @ApiModelProperty(value = "收货人所在区")
    private String district;

    @NotNull(message = "detail参数缺失")
    @ApiModelProperty(value = "收货人详细地址")
    private String detail;

    @ApiModelProperty(value = "邮编")
    private Long postCode;

    @NotNull(message = "isDefault参数缺失")
    @ApiModelProperty(value = "是否默认")
    private Integer isDefault;

}
