package com.mdd.admin.validate.shop;

import com.mdd.common.validator.annotation.IDMust;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

import javax.validation.constraints.NotNull;
import java.io.Serializable;

/**
 * 商品分类参数
 * @author LikeAdmin
 */
@Data
@ApiModel("商品分类更新参数")
public class ShopCategoryUpdateValidate implements Serializable {

    private static final long serialVersionUID = 1L;

    @IDMust(message = "id参数必传且需大于0")
    @ApiModelProperty(value = "主键")
    private Integer id;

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
