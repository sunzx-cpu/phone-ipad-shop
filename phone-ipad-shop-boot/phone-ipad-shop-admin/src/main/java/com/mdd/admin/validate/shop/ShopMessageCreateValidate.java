package com.mdd.admin.validate.shop;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;
import java.io.Serializable;
import javax.validation.constraints.*;

@Data
@ApiModel("留言创建参数")
public class ShopMessageCreateValidate implements Serializable {

    private static final long serialVersionUID = 1L;

}
