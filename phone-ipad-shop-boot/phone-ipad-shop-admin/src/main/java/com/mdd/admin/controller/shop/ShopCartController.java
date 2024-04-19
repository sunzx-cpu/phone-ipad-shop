package com.mdd.admin.controller.shop;

import com.mdd.admin.aop.Log;
import com.mdd.admin.service.IShopCartService;
import com.mdd.admin.validate.commons.IdValidate;
import com.mdd.admin.validate.shop.ShopCartCreateValidate;
import com.mdd.admin.validate.shop.ShopCartUpdateValidate;
import com.mdd.admin.validate.shop.ShopCartSearchValidate;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.vo.shop.ShopCartListedVo;
import com.mdd.admin.vo.shop.ShopCartDetailVo;
import com.mdd.common.core.AjaxResult;
import com.mdd.common.core.PageResult;
import com.mdd.common.validator.annotation.IDMust;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;

@RestController
@RequestMapping("api/cart")
@Api(tags = "购物车管理")
public class ShopCartController {

    @Resource
    IShopCartService iShopCartService;

    @GetMapping("/list")
    @ApiOperation(value="购物车列表")
    public AjaxResult<PageResult<ShopCartListedVo>> list(@Validated PageValidate pageValidate,
                                                     @Validated ShopCartSearchValidate searchValidate) {
        PageResult<ShopCartListedVo> list = iShopCartService.list(pageValidate, searchValidate);
        return AjaxResult.success(list);
    }

    @GetMapping("/detail")
    @ApiOperation(value="购物车详情")
    public AjaxResult<ShopCartDetailVo> detail(@Validated @IDMust() @RequestParam("id") Integer id) {
        ShopCartDetailVo detail = iShopCartService.detail(id);
        return AjaxResult.success(detail);
    }

    @Log(title = "购物车新增")
    @PostMapping("/add")
    @ApiOperation(value="购物车新增")
    public AjaxResult<Object> add(@Validated @RequestBody ShopCartCreateValidate createValidate) {
        iShopCartService.add(createValidate);
        return AjaxResult.success();
    }

    @Log(title = "购物车编辑")
    @PostMapping("/edit")
    @ApiOperation(value="购物车编辑")
    public AjaxResult<Object> edit(@Validated @RequestBody ShopCartUpdateValidate updateValidate) {
        iShopCartService.edit(updateValidate);
        return AjaxResult.success();
    }

    @Log(title = "购物车删除")
    @PostMapping("/del")
    @ApiOperation(value="购物车删除")
    public AjaxResult<Object> del(@Validated @RequestBody IdValidate idValidate) {
        iShopCartService.del(idValidate.getId());
        return AjaxResult.success();
    }

}
