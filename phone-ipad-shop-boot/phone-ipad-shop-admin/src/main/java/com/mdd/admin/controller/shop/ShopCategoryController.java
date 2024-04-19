package com.mdd.admin.controller.shop;

import com.alibaba.fastjson2.JSONArray;
import com.mdd.admin.aop.Log;
import com.mdd.admin.service.IShopCategoryService;
import com.mdd.admin.validate.commons.IdValidate;
import com.mdd.admin.validate.shop.ShopCategoryCreateValidate;
import com.mdd.admin.validate.shop.ShopCategoryUpdateValidate;
import com.mdd.admin.validate.shop.ShopCategorySearchValidate;
import com.mdd.admin.vo.shop.ShopCategoryDetailVo;
import com.mdd.common.core.AjaxResult;
import com.mdd.common.validator.annotation.IDMust;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;

@RestController
@RequestMapping("api/category")
@Api(tags = "商品分类管理")
public class ShopCategoryController {

    @Resource
    IShopCategoryService iShopCategoryService;

    @GetMapping("/list")
    @ApiOperation(value="商品分类列表")
    public AjaxResult<JSONArray> list(@Validated ShopCategorySearchValidate searchValidate) {
        JSONArray list = iShopCategoryService.list(searchValidate);
        return AjaxResult.success(list);
    }

    @GetMapping("/detail")
    @ApiOperation(value="商品分类详情")
    public AjaxResult<ShopCategoryDetailVo> detail(@Validated @IDMust() @RequestParam("id") Integer id) {
        ShopCategoryDetailVo detail = iShopCategoryService.detail(id);
        return AjaxResult.success(detail);
    }

    @Log(title = "商品分类新增")
    @PostMapping("/add")
    @ApiOperation(value="商品分类新增")
    public AjaxResult<Object> add(@Validated @RequestBody ShopCategoryCreateValidate createValidate) {
        iShopCategoryService.add(createValidate);
        return AjaxResult.success();
    }

    @Log(title = "商品分类编辑")
    @PostMapping("/edit")
    @ApiOperation(value="商品分类编辑")
    public AjaxResult<Object> edit(@Validated @RequestBody ShopCategoryUpdateValidate updateValidate) {
        iShopCategoryService.edit(updateValidate);
        return AjaxResult.success();
    }

    @Log(title = "商品分类删除")
    @PostMapping("/del")
    @ApiOperation(value="商品分类删除")
    public AjaxResult<Object> del(@Validated @RequestBody IdValidate idValidate) {
        iShopCategoryService.del(idValidate.getId());
        return AjaxResult.success();
    }

}
