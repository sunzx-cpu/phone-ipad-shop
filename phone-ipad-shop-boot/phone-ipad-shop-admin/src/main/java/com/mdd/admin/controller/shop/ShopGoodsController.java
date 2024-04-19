package com.mdd.admin.controller.shop;

import com.mdd.admin.aop.Log;
import com.mdd.admin.service.IShopGoodsService;
import com.mdd.admin.validate.commons.IdValidate;
import com.mdd.admin.validate.shop.ShopGoodsCreateValidate;
import com.mdd.admin.validate.shop.ShopGoodsUpdateValidate;
import com.mdd.admin.validate.shop.ShopGoodsSearchValidate;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.vo.shop.ShopGoodsListedVo;
import com.mdd.admin.vo.shop.ShopGoodsDetailVo;
import com.mdd.common.core.AjaxResult;
import com.mdd.common.core.PageResult;
import com.mdd.common.validator.annotation.IDMust;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;

@RestController
@RequestMapping("api/goods")
@Api(tags = "商品管理")
public class ShopGoodsController {

    @Resource
    IShopGoodsService iShopGoodsService;

    @GetMapping("/list")
    @ApiOperation(value="商品列表")
    public AjaxResult<PageResult<ShopGoodsListedVo>> list(@Validated PageValidate pageValidate,
                                                     @Validated ShopGoodsSearchValidate searchValidate) {
        PageResult<ShopGoodsListedVo> list = iShopGoodsService.list(pageValidate, searchValidate);
        return AjaxResult.success(list);
    }

    @GetMapping("/detail")
    @ApiOperation(value="商品详情")
    public AjaxResult<ShopGoodsDetailVo> detail(@Validated @IDMust() @RequestParam("id") Integer id) {
        ShopGoodsDetailVo detail = iShopGoodsService.detail(id);
        return AjaxResult.success(detail);
    }

    @Log(title = "商品新增")
    @PostMapping("/add")
    @ApiOperation(value="商品新增")
    public AjaxResult<Object> add(@Validated @RequestBody ShopGoodsCreateValidate createValidate) {
        iShopGoodsService.add(createValidate);
        return AjaxResult.success();
    }

    @Log(title = "商品编辑")
    @PostMapping("/edit")
    @ApiOperation(value="商品编辑")
    public AjaxResult<Object> edit(@Validated @RequestBody ShopGoodsUpdateValidate updateValidate) {
        iShopGoodsService.edit(updateValidate);
        return AjaxResult.success();
    }

    @Log(title = "商品删除")
    @PostMapping("/del")
    @ApiOperation(value="商品删除")
    public AjaxResult<Object> del(@Validated @RequestBody IdValidate idValidate) {
        iShopGoodsService.del(idValidate.getId());
        return AjaxResult.success();
    }

}
