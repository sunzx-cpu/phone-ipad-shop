package com.mdd.admin.controller.shop;

import com.mdd.admin.aop.Log;
import com.mdd.admin.service.IShopOrderService;
import com.mdd.admin.validate.commons.IdValidate;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.validate.shop.ShopOrderCreateValidate;
import com.mdd.admin.validate.shop.ShopOrderSearchValidate;
import com.mdd.admin.validate.shop.ShopOrderUpdateValidate;
import com.mdd.admin.vo.shop.ShopOrderDetailVo;
import com.mdd.admin.vo.shop.ShopOrderListedVo;
import com.mdd.common.core.AjaxResult;
import com.mdd.common.core.PageResult;
import com.mdd.common.validator.annotation.IDMust;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;

@RestController
@RequestMapping("api/order")
@Api(tags = "商品订单管理")
public class ShopOrderController {

    @Resource
    IShopOrderService iShopOrderService;

    @GetMapping("/list")
    @ApiOperation(value = "商品订单列表")
    public AjaxResult<PageResult<ShopOrderListedVo>> list(@Validated PageValidate pageValidate,
                                                          @Validated ShopOrderSearchValidate searchValidate) {
        PageResult<ShopOrderListedVo> list = iShopOrderService.list(pageValidate, searchValidate);
        return AjaxResult.success(list);
    }

    @GetMapping("/detail")
    @ApiOperation(value = "商品订单详情")
    public AjaxResult<ShopOrderDetailVo> detail(@Validated @IDMust() @RequestParam("id") Integer id) {
        ShopOrderDetailVo detail = iShopOrderService.detail(id);
        return AjaxResult.success(detail);
    }

    @Log(title = "商品订单新增")
    @PostMapping("/add")
    @ApiOperation(value = "商品订单新增")
    public AjaxResult<Object> add(@Validated @RequestBody ShopOrderCreateValidate createValidate) {
        iShopOrderService.add(createValidate);
        return AjaxResult.success();
    }

    @Log(title = "商品订单编辑")
    @PostMapping("/edit")
    @ApiOperation(value = "商品订单编辑")
    public AjaxResult<Object> edit(@Validated @RequestBody ShopOrderUpdateValidate updateValidate) {
        iShopOrderService.edit(updateValidate);
        return AjaxResult.success();
    }

    @Log(title = "商品订单删除")
    @PostMapping("/del")
    @ApiOperation(value = "商品订单删除")
    public AjaxResult<Object> del(@Validated @RequestBody IdValidate idValidate) {
        iShopOrderService.del(idValidate.getId());
        return AjaxResult.success();
    }

    /**
     * 发货
     *
     * @param updateValidate
     * @return
     */
    @PostMapping("/deliveryOrder")
    @ApiOperation(value = "发货")
    public AjaxResult<Boolean> deliveryOrder(@Validated @RequestBody ShopOrderUpdateValidate updateValidate) {
        iShopOrderService.deliveryOrder(updateValidate);
        return AjaxResult.success(true);
    }

    /**
     * 退货退款
     *
     * @param updateValidate
     * @return
     */
    @PostMapping("/refundOrder")
    @ApiOperation(value = "退货退款")
    public AjaxResult<Boolean> refundOrder(@Validated @RequestBody ShopOrderUpdateValidate updateValidate) {
        iShopOrderService.refundOrder(updateValidate);
        return AjaxResult.success(true);
    }
}
