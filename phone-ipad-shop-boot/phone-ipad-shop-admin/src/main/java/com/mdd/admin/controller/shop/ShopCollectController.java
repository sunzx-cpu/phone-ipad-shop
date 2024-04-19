package com.mdd.admin.controller.shop;

import com.mdd.admin.aop.Log;
import com.mdd.admin.service.IShopCollectService;
import com.mdd.admin.validate.commons.IdValidate;
import com.mdd.admin.validate.shop.ShopCollectCreateValidate;
import com.mdd.admin.validate.shop.ShopCollectUpdateValidate;
import com.mdd.admin.validate.shop.ShopCollectSearchValidate;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.vo.shop.ShopCollectListedVo;
import com.mdd.admin.vo.shop.ShopCollectDetailVo;
import com.mdd.common.core.AjaxResult;
import com.mdd.common.core.PageResult;
import com.mdd.common.validator.annotation.IDMust;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;

@RestController
@RequestMapping("api/collect")
@Api(tags = "商品收藏管理")
public class ShopCollectController {

    @Resource
    IShopCollectService iShopCollectService;

    @GetMapping("/list")
    @ApiOperation(value="商品收藏列表")
    public AjaxResult<PageResult<ShopCollectListedVo>> list(@Validated PageValidate pageValidate,
                                                     @Validated ShopCollectSearchValidate searchValidate) {
        PageResult<ShopCollectListedVo> list = iShopCollectService.list(pageValidate, searchValidate);
        return AjaxResult.success(list);
    }

    @GetMapping("/detail")
    @ApiOperation(value="商品收藏详情")
    public AjaxResult<ShopCollectDetailVo> detail(@Validated @IDMust() @RequestParam("id") Integer id) {
        ShopCollectDetailVo detail = iShopCollectService.detail(id);
        return AjaxResult.success(detail);
    }

    @Log(title = "商品收藏新增")
    @PostMapping("/add")
    @ApiOperation(value="商品收藏新增")
    public AjaxResult<Object> add(@Validated @RequestBody ShopCollectCreateValidate createValidate) {
        iShopCollectService.add(createValidate);
        return AjaxResult.success();
    }

    @Log(title = "商品收藏编辑")
    @PostMapping("/edit")
    @ApiOperation(value="商品收藏编辑")
    public AjaxResult<Object> edit(@Validated @RequestBody ShopCollectUpdateValidate updateValidate) {
        iShopCollectService.edit(updateValidate);
        return AjaxResult.success();
    }

    @Log(title = "商品收藏删除")
    @PostMapping("/del")
    @ApiOperation(value="商品收藏删除")
    public AjaxResult<Object> del(@Validated @RequestBody IdValidate idValidate) {
        iShopCollectService.del(idValidate.getId());
        return AjaxResult.success();
    }

}
