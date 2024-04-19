package com.mdd.front.validate.shop;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;
import java.io.Serializable;
import javax.validation.constraints.*;
import com.mdd.common.validator.annotation.IDMust;

/**
 * 商品规格参数
 * @author LikeAdmin
 */
@Data
@ApiModel("商品规格更新参数")
public class ShopGoodsSpecUpdateValidate implements Serializable {

    private static final long serialVersionUID = 1L;

    @IDMust(message = "id参数必传且需大于0")
    @ApiModelProperty(value = "主键")
    private Integer id;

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
