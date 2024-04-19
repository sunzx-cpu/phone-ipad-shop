package com.mdd.front.validate.shop;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;
import java.io.Serializable;
import javax.validation.constraints.*;

@Data
@ApiModel("商品规格创建参数")
public class ShopGoodsSpecCreateValidate implements Serializable {

    private static final long serialVersionUID = 1L;

    @NotNull(message = "specName参数缺失")
    @ApiModelProperty(value = "规格名称")
    private String specName;

    @NotNull(message = "specValue参数缺失")
    @ApiModelProperty(value = "规格值")
    private String specValue;

    @NotNull(message = "sort参数缺失")
    @ApiModelProperty(value = "排序")
    private Long sort;

}
