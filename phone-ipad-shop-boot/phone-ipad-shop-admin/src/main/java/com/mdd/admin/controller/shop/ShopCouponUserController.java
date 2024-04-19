package com.mdd.admin.controller.shop;

import com.mdd.admin.aop.Log;
import com.mdd.admin.service.IShopCouponUserService;
import com.mdd.admin.validate.commons.IdValidate;
import com.mdd.admin.validate.shop.ShopCouponUserCreateValidate;
import com.mdd.admin.validate.shop.ShopCouponUserUpdateValidate;
import com.mdd.admin.validate.shop.ShopCouponUserSearchValidate;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.vo.shop.ShopCouponUserListedVo;
import com.mdd.admin.vo.shop.ShopCouponUserDetailVo;
import com.mdd.common.core.AjaxResult;
import com.mdd.common.core.PageResult;
import com.mdd.common.validator.annotation.IDMust;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;

@RestController
@RequestMapping("api/couponUser")
@Api(tags = "优惠券用户管理")
public class ShopCouponUserController {

    @Resource
    IShopCouponUserService iShopCouponUserService;

    @GetMapping("/list")
    @ApiOperation(value="优惠券用户列表")
    public AjaxResult<PageResult<ShopCouponUserListedVo>> list(@Validated PageValidate pageValidate,
                                                     @Validated ShopCouponUserSearchValidate searchValidate) {
        PageResult<ShopCouponUserListedVo> list = iShopCouponUserService.list(pageValidate, searchValidate);
        return AjaxResult.success(list);
    }

    @GetMapping("/detail")
    @ApiOperation(value="优惠券用户详情")
    public AjaxResult<ShopCouponUserDetailVo> detail(@Validated @IDMust() @RequestParam("id") Integer id) {
        ShopCouponUserDetailVo detail = iShopCouponUserService.detail(id);
        return AjaxResult.success(detail);
    }

    @Log(title = "优惠券用户新增")
    @PostMapping("/add")
    @ApiOperation(value="优惠券用户新增")
    public AjaxResult<Object> add(@Validated @RequestBody ShopCouponUserCreateValidate createValidate) {
        iShopCouponUserService.add(createValidate);
        return AjaxResult.success();
    }

    @Log(title = "优惠券用户编辑")
    @PostMapping("/edit")
    @ApiOperation(value="优惠券用户编辑")
    public AjaxResult<Object> edit(@Validated @RequestBody ShopCouponUserUpdateValidate updateValidate) {
        iShopCouponUserService.edit(updateValidate);
        return AjaxResult.success();
    }

    @Log(title = "优惠券用户删除")
    @PostMapping("/del")
    @ApiOperation(value="优惠券用户删除")
    public AjaxResult<Object> del(@Validated @RequestBody IdValidate idValidate) {
        iShopCouponUserService.del(idValidate.getId());
        return AjaxResult.success();
    }

}
