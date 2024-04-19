package com.mdd.admin.validate.shop;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;
import java.io.Serializable;
import java.math.BigDecimal;
import javax.validation.constraints.*;

@Data
@ApiModel("商品订单创建参数")
public class ShopOrderCreateValidate implements Serializable {

    private static final long serialVersionUID = 1L;

}
