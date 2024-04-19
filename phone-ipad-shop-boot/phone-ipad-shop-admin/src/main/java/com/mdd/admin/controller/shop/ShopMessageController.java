package com.mdd.admin.controller.shop;

import com.mdd.admin.aop.Log;
import com.mdd.admin.service.IShopMessageService;
import com.mdd.admin.validate.commons.IdValidate;
import com.mdd.admin.validate.shop.ShopMessageCreateValidate;
import com.mdd.admin.validate.shop.ShopMessageUpdateValidate;
import com.mdd.admin.validate.shop.ShopMessageSearchValidate;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.vo.shop.ShopMessageListedVo;
import com.mdd.admin.vo.shop.ShopMessageDetailVo;
import com.mdd.common.core.AjaxResult;
import com.mdd.common.core.PageResult;
import com.mdd.common.validator.annotation.IDMust;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;

@RestController
@RequestMapping("api/message")
@Api(tags = "留言管理")
public class ShopMessageController {

    @Resource
    IShopMessageService iShopMessageService;

    @GetMapping("/list")
    @ApiOperation(value="留言列表")
    public AjaxResult<PageResult<ShopMessageListedVo>> list(@Validated PageValidate pageValidate,
                                                     @Validated ShopMessageSearchValidate searchValidate) {
        PageResult<ShopMessageListedVo> list = iShopMessageService.list(pageValidate, searchValidate);
        return AjaxResult.success(list);
    }

    @GetMapping("/detail")
    @ApiOperation(value="留言详情")
    public AjaxResult<ShopMessageDetailVo> detail(@Validated @IDMust() @RequestParam("id") Integer id) {
        ShopMessageDetailVo detail = iShopMessageService.detail(id);
        return AjaxResult.success(detail);
    }

    @Log(title = "留言新增")
    @PostMapping("/add")
    @ApiOperation(value="留言新增")
    public AjaxResult<Object> add(@Validated @RequestBody ShopMessageCreateValidate createValidate) {
        iShopMessageService.add(createValidate);
        return AjaxResult.success();
    }

    @Log(title = "留言编辑")
    @PostMapping("/edit")
    @ApiOperation(value="留言编辑")
    public AjaxResult<Object> edit(@Validated @RequestBody ShopMessageUpdateValidate updateValidate) {
        iShopMessageService.edit(updateValidate);
        return AjaxResult.success();
    }

    @Log(title = "留言删除")
    @PostMapping("/del")
    @ApiOperation(value="留言删除")
    public AjaxResult<Object> del(@Validated @RequestBody IdValidate idValidate) {
        iShopMessageService.del(idValidate.getId());
        return AjaxResult.success();
    }

}
