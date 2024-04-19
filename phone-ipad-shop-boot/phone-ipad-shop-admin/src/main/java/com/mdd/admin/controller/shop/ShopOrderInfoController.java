package com.mdd.admin.controller.shop;

import com.mdd.admin.aop.Log;
import com.mdd.admin.service.IShopOrderInfoService;
import com.mdd.admin.validate.commons.IdValidate;
import com.mdd.admin.validate.shop.ShopOrderInfoCreateValidate;
import com.mdd.admin.validate.shop.ShopOrderInfoUpdateValidate;
import com.mdd.admin.validate.shop.ShopOrderInfoSearchValidate;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.vo.shop.ShopOrderInfoListedVo;
import com.mdd.admin.vo.shop.ShopOrderInfoDetailVo;
import com.mdd.common.core.AjaxResult;
import com.mdd.common.core.PageResult;
import com.mdd.common.validator.annotation.IDMust;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;

@RestController
@RequestMapping("api/info")
@Api(tags = "商品订单详情管理")
public class ShopOrderInfoController {

    @Resource
    IShopOrderInfoService iShopOrderInfoService;

    @GetMapping("/list")
    @ApiOperation(value="商品订单详情列表")
    public AjaxResult<PageResult<ShopOrderInfoListedVo>> list(@Validated PageValidate pageValidate,
                                                     @Validated ShopOrderInfoSearchValidate searchValidate) {
        PageResult<ShopOrderInfoListedVo> list = iShopOrderInfoService.list(pageValidate, searchValidate);
        return AjaxResult.success(list);
    }

    @GetMapping("/detail")
    @ApiOperation(value="商品订单详情详情")
    public AjaxResult<ShopOrderInfoDetailVo> detail(@Validated @IDMust() @RequestParam("id") Integer id) {
        ShopOrderInfoDetailVo detail = iShopOrderInfoService.detail(id);
        return AjaxResult.success(detail);
    }

    @Log(title = "商品订单详情新增")
    @PostMapping("/add")
    @ApiOperation(value="商品订单详情新增")
    public AjaxResult<Object> add(@Validated @RequestBody ShopOrderInfoCreateValidate createValidate) {
        iShopOrderInfoService.add(createValidate);
        return AjaxResult.success();
    }

    @Log(title = "商品订单详情编辑")
    @PostMapping("/edit")
    @ApiOperation(value="商品订单详情编辑")
    public AjaxResult<Object> edit(@Validated @RequestBody ShopOrderInfoUpdateValidate updateValidate) {
        iShopOrderInfoService.edit(updateValidate);
        return AjaxResult.success();
    }

    @Log(title = "商品订单详情删除")
    @PostMapping("/del")
    @ApiOperation(value="商品订单详情删除")
    public AjaxResult<Object> del(@Validated @RequestBody IdValidate idValidate) {
        iShopOrderInfoService.del(idValidate.getId());
        return AjaxResult.success();
    }

}
