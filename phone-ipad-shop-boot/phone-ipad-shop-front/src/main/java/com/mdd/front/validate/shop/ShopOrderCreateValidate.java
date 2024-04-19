package com.mdd.front.validate.shop;

import io.swagger.annotations.ApiModel;
import lombok.Data;

import java.io.Serializable;

@Data
@ApiModel("商品订单创建参数")
public class ShopOrderCreateValidate implements Serializable {

    private static final long serialVersionUID = 1L;

}
