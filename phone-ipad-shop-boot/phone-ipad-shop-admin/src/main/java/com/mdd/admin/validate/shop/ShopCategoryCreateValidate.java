package com.mdd.admin.validate.shop;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;
import java.io.Serializable;
import javax.validation.constraints.*;

@Data
@ApiModel("商品分类创建参数")
public class ShopCategoryCreateValidate implements Serializable {

    private static final long serialVersionUID = 1L;

    @NotNull(message = "name参数缺失")
    @ApiModelProperty(value = "名称")
    private String name;

    @NotNull(message = "pid参数缺失")
    @ApiModelProperty(value = "父类别")
    private Integer pid;

    @NotNull(message = "sort参数缺失")
    @ApiModelProperty(value = "顺序")
    private Long sort;

}
