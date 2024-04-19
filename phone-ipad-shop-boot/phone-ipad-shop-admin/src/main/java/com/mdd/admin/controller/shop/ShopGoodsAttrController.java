package com.mdd.admin.controller.shop;

import com.mdd.admin.aop.Log;
import com.mdd.admin.service.IShopGoodsAttrService;
import com.mdd.admin.validate.commons.IdValidate;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.validate.shop.ShopGoodsAttrCreateValidate;
import com.mdd.admin.validate.shop.ShopGoodsAttrSearchValidate;
import com.mdd.admin.validate.shop.ShopGoodsAttrUpdateValidate;
import com.mdd.admin.vo.shop.ShopGoodsAttrDetailVo;
import com.mdd.admin.vo.shop.ShopGoodsAttrListedVo;
import com.mdd.common.core.AjaxResult;
import com.mdd.common.core.PageResult;
import com.mdd.common.validator.annotation.IDMust;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;

@RestController
@RequestMapping("api/attr")
@Api(tags = "商品属性管理")
public class ShopGoodsAttrController {

    @Resource
    IShopGoodsAttrService iShopGoodsAttrService;

    @GetMapping("/list")
    @ApiOperation(value="商品属性列表")
    public AjaxResult<PageResult<ShopGoodsAttrListedVo>> list(@Validated PageValidate pageValidate,
                                                              @Validated ShopGoodsAttrSearchValidate searchValidate) {
        PageResult<ShopGoodsAttrListedVo> list = iShopGoodsAttrService.list(pageValidate, searchValidate);
        return AjaxResult.success(list);
    }

    @GetMapping("/detail")
    @ApiOperation(value="商品属性详情")
    public AjaxResult<ShopGoodsAttrDetailVo> detail(@Validated @IDMust() @RequestParam("id") Integer id) {
        ShopGoodsAttrDetailVo detail = iShopGoodsAttrService.detail(id);
        return AjaxResult.success(detail);
    }

    @Log(title = "商品属性新增")
    @PostMapping("/add")
    @ApiOperation(value="商品属性新增")
    public AjaxResult<Object> add(@Validated @RequestBody ShopGoodsAttrCreateValidate createValidate) {
        iShopGoodsAttrService.add(createValidate);
        return AjaxResult.success();
    }

    @Log(title = "商品属性编辑")
    @PostMapping("/edit")
    @ApiOperation(value="商品属性编辑")
    public AjaxResult<Object> edit(@Validated @RequestBody ShopGoodsAttrUpdateValidate updateValidate) {
        iShopGoodsAttrService.edit(updateValidate);
        return AjaxResult.success();
    }

    @Log(title = "商品属性删除")
    @PostMapping("/del")
    @ApiOperation(value="商品属性删除")
    public AjaxResult<Object> del(@Validated @RequestBody IdValidate idValidate) {
        iShopGoodsAttrService.del(idValidate.getId());
        return AjaxResult.success();
    }

}
