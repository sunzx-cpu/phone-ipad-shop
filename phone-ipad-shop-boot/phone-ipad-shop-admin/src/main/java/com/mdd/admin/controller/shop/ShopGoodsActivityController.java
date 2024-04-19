package com.mdd.admin.controller.shop;

import com.mdd.admin.aop.Log;
import com.mdd.admin.service.IShopGoodsActivityService;
import com.mdd.admin.validate.commons.IdValidate;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.validate.shop.ShopGoodsActivityCreateValidate;
import com.mdd.admin.validate.shop.ShopGoodsActivitySearchValidate;
import com.mdd.admin.validate.shop.ShopGoodsActivityUpdateValidate;
import com.mdd.admin.vo.shop.ShopGoodsActivityDetailVo;
import com.mdd.admin.vo.shop.ShopGoodsActivityListedVo;
import com.mdd.common.core.AjaxResult;
import com.mdd.common.core.PageResult;
import com.mdd.common.validator.annotation.IDMust;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;

@RestController
@RequestMapping("api/activity")
@Api(tags = "商品活动管理")
public class ShopGoodsActivityController {

    @Resource
    IShopGoodsActivityService iShopGoodsActivityService;

    @GetMapping("/list")
    @ApiOperation(value="商品活动列表")
    public AjaxResult<PageResult<ShopGoodsActivityListedVo>> list(@Validated PageValidate pageValidate,
                                                                  @Validated ShopGoodsActivitySearchValidate searchValidate) {
        PageResult<ShopGoodsActivityListedVo> list = iShopGoodsActivityService.list(pageValidate, searchValidate);
        return AjaxResult.success(list);
    }

    @GetMapping("/detail")
    @ApiOperation(value="商品活动详情")
    public AjaxResult<ShopGoodsActivityDetailVo> detail(@Validated @IDMust() @RequestParam("id") Integer id) {
        ShopGoodsActivityDetailVo detail = iShopGoodsActivityService.detail(id);
        return AjaxResult.success(detail);
    }

    @Log(title = "商品活动新增")
    @PostMapping("/add")
    @ApiOperation(value="商品活动新增")
    public AjaxResult<Object> add(@Validated @RequestBody ShopGoodsActivityCreateValidate createValidate) {
        iShopGoodsActivityService.add(createValidate);
        return AjaxResult.success();
    }

    @Log(title = "商品活动编辑")
    @PostMapping("/edit")
    @ApiOperation(value="商品活动编辑")
    public AjaxResult<Object> edit(@Validated @RequestBody ShopGoodsActivityUpdateValidate updateValidate) {
        iShopGoodsActivityService.edit(updateValidate);
        return AjaxResult.success();
    }

    @Log(title = "商品活动删除")
    @PostMapping("/del")
    @ApiOperation(value="商品活动删除")
    public AjaxResult<Object> del(@Validated @RequestBody IdValidate idValidate) {
        iShopGoodsActivityService.del(idValidate.getId());
        return AjaxResult.success();
    }

}
