package com.mdd.admin.controller.shop;

import com.mdd.admin.aop.Log;
import com.mdd.admin.service.IShopAppraiseService;
import com.mdd.admin.validate.commons.IdValidate;
import com.mdd.admin.validate.shop.ShopAppraiseCreateValidate;
import com.mdd.admin.validate.shop.ShopAppraiseUpdateValidate;
import com.mdd.admin.validate.shop.ShopAppraiseSearchValidate;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.vo.shop.ShopAppraiseListedVo;
import com.mdd.admin.vo.shop.ShopAppraiseDetailVo;
import com.mdd.common.core.AjaxResult;
import com.mdd.common.core.PageResult;
import com.mdd.common.validator.annotation.IDMust;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;

@RestController
@RequestMapping("api/appraise")
@Api(tags = "评价管理")
public class ShopAppraiseController {

    @Resource
    IShopAppraiseService iShopAppraiseService;

    @GetMapping("/list")
    @ApiOperation(value="评价列表")
    public AjaxResult<PageResult<ShopAppraiseListedVo>> list(@Validated PageValidate pageValidate,
                                                     @Validated ShopAppraiseSearchValidate searchValidate) {
        PageResult<ShopAppraiseListedVo> list = iShopAppraiseService.list(pageValidate, searchValidate);
        return AjaxResult.success(list);
    }

    @GetMapping("/detail")
    @ApiOperation(value="评价详情")
    public AjaxResult<ShopAppraiseDetailVo> detail(@Validated @IDMust() @RequestParam("id") Integer id) {
        ShopAppraiseDetailVo detail = iShopAppraiseService.detail(id);
        return AjaxResult.success(detail);
    }

    @Log(title = "评价新增")
    @PostMapping("/add")
    @ApiOperation(value="评价新增")
    public AjaxResult<Object> add(@Validated @RequestBody ShopAppraiseCreateValidate createValidate) {
        iShopAppraiseService.add(createValidate);
        return AjaxResult.success();
    }

    @Log(title = "评价编辑")
    @PostMapping("/edit")
    @ApiOperation(value="评价编辑")
    public AjaxResult<Object> edit(@Validated @RequestBody ShopAppraiseUpdateValidate updateValidate) {
        iShopAppraiseService.edit(updateValidate);
        return AjaxResult.success();
    }

    @Log(title = "评价删除")
    @PostMapping("/del")
    @ApiOperation(value="评价删除")
    public AjaxResult<Object> del(@Validated @RequestBody IdValidate idValidate) {
        iShopAppraiseService.del(idValidate.getId());
        return AjaxResult.success();
    }

}
