package com.mdd.admin.controller.shop;

import com.mdd.admin.aop.Log;
import com.mdd.admin.service.IShopCouponService;
import com.mdd.admin.validate.commons.IdValidate;
import com.mdd.admin.validate.shop.ShopCouponCreateValidate;
import com.mdd.admin.validate.shop.ShopCouponUpdateValidate;
import com.mdd.admin.validate.shop.ShopCouponSearchValidate;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.vo.shop.ShopCouponListedVo;
import com.mdd.admin.vo.shop.ShopCouponDetailVo;
import com.mdd.common.core.AjaxResult;
import com.mdd.common.core.PageResult;
import com.mdd.common.validator.annotation.IDMust;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;

@RestController
@RequestMapping("api/coupon")
@Api(tags = "优惠券管理")
public class ShopCouponController {

    @Resource
    IShopCouponService iShopCouponService;

    @GetMapping("/list")
    @ApiOperation(value="优惠券列表")
    public AjaxResult<PageResult<ShopCouponListedVo>> list(@Validated PageValidate pageValidate,
                                                     @Validated ShopCouponSearchValidate searchValidate) {
        PageResult<ShopCouponListedVo> list = iShopCouponService.list(pageValidate, searchValidate);
        return AjaxResult.success(list);
    }

    @GetMapping("/detail")
    @ApiOperation(value="优惠券详情")
    public AjaxResult<ShopCouponDetailVo> detail(@Validated @IDMust() @RequestParam("id") Integer id) {
        ShopCouponDetailVo detail = iShopCouponService.detail(id);
        return AjaxResult.success(detail);
    }

    @Log(title = "优惠券新增")
    @PostMapping("/add")
    @ApiOperation(value="优惠券新增")
    public AjaxResult<Object> add(@Validated @RequestBody ShopCouponCreateValidate createValidate) {
        iShopCouponService.add(createValidate);
        return AjaxResult.success();
    }

    @Log(title = "优惠券编辑")
    @PostMapping("/edit")
    @ApiOperation(value="优惠券编辑")
    public AjaxResult<Object> edit(@Validated @RequestBody ShopCouponUpdateValidate updateValidate) {
        iShopCouponService.edit(updateValidate);
        return AjaxResult.success();
    }

    @Log(title = "优惠券删除")
    @PostMapping("/del")
    @ApiOperation(value="优惠券删除")
    public AjaxResult<Object> del(@Validated @RequestBody IdValidate idValidate) {
        iShopCouponService.del(idValidate.getId());
        return AjaxResult.success();
    }

}
