package com.mdd.admin.controller.shop;

import com.github.yulichang.wrapper.MPJLambdaWrapper;
import com.mdd.admin.aop.Log;
import com.mdd.admin.service.IShopGoodsSpecService;
import com.mdd.admin.validate.commons.IdValidate;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.validate.shop.ShopGoodsSpecCreateValidate;
import com.mdd.admin.validate.shop.ShopGoodsSpecSearchValidate;
import com.mdd.admin.validate.shop.ShopGoodsSpecUpdateValidate;
import com.mdd.admin.vo.shop.ShopGoodsSpecDetailVo;
import com.mdd.admin.vo.shop.ShopGoodsSpecListedVo;
import com.mdd.common.core.AjaxResult;
import com.mdd.common.core.PageResult;
import com.mdd.common.entity.shop.ShopGoodsSpec;
import com.mdd.common.mapper.shop.ShopGoodsSpecMapper;
import com.mdd.common.validator.annotation.IDMust;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.List;

@RestController
@RequestMapping("api/spec")
@Api(tags = "商品规格管理")
public class ShopGoodsSpecController {

    @Resource
    IShopGoodsSpecService iShopGoodsSpecService;
    @Resource
    ShopGoodsSpecMapper shopGoodsSpecMapper;

    @GetMapping("/list")
    @ApiOperation(value = "商品规格列表")
    public AjaxResult<PageResult<ShopGoodsSpecListedVo>> list(@Validated PageValidate pageValidate,
                                                              @Validated ShopGoodsSpecSearchValidate searchValidate) {
        PageResult<ShopGoodsSpecListedVo> list = iShopGoodsSpecService.list(pageValidate, searchValidate);
        return AjaxResult.success(list);
    }

    @GetMapping("/detail")
    @ApiOperation(value = "商品规格详情")
    public AjaxResult<ShopGoodsSpecDetailVo> detail(@Validated @IDMust() @RequestParam("id") Integer id) {
        ShopGoodsSpecDetailVo detail = iShopGoodsSpecService.detail(id);
        return AjaxResult.success(detail);
    }

    @Log(title = "商品规格新增")
    @PostMapping("/add")
    @ApiOperation(value = "商品规格新增")
    public AjaxResult<Object> add(@Validated @RequestBody ShopGoodsSpecCreateValidate createValidate) {
        iShopGoodsSpecService.add(createValidate);
        return AjaxResult.success();
    }

    @Log(title = "商品规格编辑")
    @PostMapping("/edit")
    @ApiOperation(value = "商品规格编辑")
    public AjaxResult<Object> edit(@Validated @RequestBody ShopGoodsSpecUpdateValidate updateValidate) {
        iShopGoodsSpecService.edit(updateValidate);
        return AjaxResult.success();
    }

    @Log(title = "商品规格删除")
    @PostMapping("/del")
    @ApiOperation(value = "商品规格删除")
    public AjaxResult<Object> del(@Validated @RequestBody IdValidate idValidate) {
        iShopGoodsSpecService.del(idValidate.getId());
        return AjaxResult.success();
    }

    @GetMapping("/selectList")
    @ApiOperation(value = "商品规格列表")
    public AjaxResult<List<ShopGoodsSpecListedVo>> list() {
        MPJLambdaWrapper<ShopGoodsSpec> wrapper = new MPJLambdaWrapper<ShopGoodsSpec>()
                .select(ShopGoodsSpec::getSpecName)
                .groupBy(ShopGoodsSpec::getSpecName);
        List<ShopGoodsSpecListedVo> list = shopGoodsSpecMapper.selectJoinList(ShopGoodsSpecListedVo.class, wrapper);
        return AjaxResult.success(list);
    }
}
