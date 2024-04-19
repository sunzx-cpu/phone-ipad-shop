package com.mdd.admin.controller.shop;

import com.mdd.admin.aop.Log;
import com.mdd.admin.service.IShopAddressService;
import com.mdd.admin.validate.commons.IdValidate;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.validate.shop.ShopAddressCreateValidate;
import com.mdd.admin.validate.shop.ShopAddressSearchValidate;
import com.mdd.admin.validate.shop.ShopAddressUpdateValidate;
import com.mdd.admin.vo.shop.ShopAddressDetailVo;
import com.mdd.admin.vo.shop.ShopAddressListedVo;
import com.mdd.common.core.AjaxResult;
import com.mdd.common.core.PageResult;
import com.mdd.common.validator.annotation.IDMust;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;

@RestController
@RequestMapping("api/address")
@Api(tags = "用户地址管理")
public class ShopAddressController {

    @Resource
    IShopAddressService iShopAddressService;

    @GetMapping("/list")
    @ApiOperation(value="用户地址列表")
    public AjaxResult<PageResult<ShopAddressListedVo>> list(@Validated PageValidate pageValidate,
                                                            @Validated ShopAddressSearchValidate searchValidate) {
        PageResult<ShopAddressListedVo> list = iShopAddressService.list(pageValidate, searchValidate);
        return AjaxResult.success(list);
    }

    @GetMapping("/detail")
    @ApiOperation(value="用户地址详情")
    public AjaxResult<ShopAddressDetailVo> detail(@Validated @IDMust() @RequestParam("id") Integer id) {
        ShopAddressDetailVo detail = iShopAddressService.detail(id);
        return AjaxResult.success(detail);
    }

    @Log(title = "用户地址新增")
    @PostMapping("/add")
    @ApiOperation(value="用户地址新增")
    public AjaxResult<Object> add(@Validated @RequestBody ShopAddressCreateValidate createValidate) {
        iShopAddressService.add(createValidate);
        return AjaxResult.success();
    }

    @Log(title = "用户地址编辑")
    @PostMapping("/edit")
    @ApiOperation(value="用户地址编辑")
    public AjaxResult<Object> edit(@Validated @RequestBody ShopAddressUpdateValidate updateValidate) {
        iShopAddressService.edit(updateValidate);
        return AjaxResult.success();
    }

    @Log(title = "用户地址删除")
    @PostMapping("/del")
    @ApiOperation(value="用户地址删除")
    public AjaxResult<Object> del(@Validated @RequestBody IdValidate idValidate) {
        iShopAddressService.del(idValidate.getId());
        return AjaxResult.success();
    }

}
