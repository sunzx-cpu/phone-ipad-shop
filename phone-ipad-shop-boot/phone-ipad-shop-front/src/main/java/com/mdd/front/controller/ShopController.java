package com.mdd.front.controller;

import com.alibaba.fastjson2.JSON;
import com.alibaba.fastjson2.JSONArray;
import com.mdd.common.aop.NotLogin;
import com.mdd.common.core.AjaxResult;
import com.mdd.common.core.PageResult;
import com.mdd.common.entity.shop.*;
import com.mdd.common.validator.annotation.IDMust;
import com.mdd.front.LikeFrontThreadLocal;
import com.mdd.front.service.IShopService;
import com.mdd.front.validate.common.PageValidate;
import com.mdd.front.validate.shop.ShopCollectCreateValidate;
import com.mdd.front.validate.shop.ShopGoodsSearchValidate;
import com.mdd.front.validate.shop.ShopOrderSearchValidate;
import com.mdd.front.vo.shop.*;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.List;

@RestController
@RequestMapping("/api/shop")
@Api(tags = "app接口")
public class ShopController {

    @Resource
    IShopService shopService;

    /**
     * 查询商品分类
     *
     * @return
     */
    @NotLogin
    @GetMapping("/category")
    @ApiOperation(value = "商品分类")
    public AjaxResult<JSONArray> category(ShopCategory shopCategory) {
        JSONArray jsonArray = shopService.category(shopCategory);
        return AjaxResult.success(jsonArray);
    }

    /**
     * 查询商品列表
     *
     * @param pageValidate
     * @param searchValidate
     * @return
     */
    @NotLogin
    @GetMapping("/goodsList")
    @ApiOperation(value = "商品列表")
    public AjaxResult<PageResult<ShopGoodsListedVo>> goodsList(@Validated PageValidate pageValidate,
                                                               @Validated ShopGoodsSearchValidate searchValidate) {
        PageResult<ShopGoodsListedVo> list = shopService.goodsList(pageValidate, searchValidate);
        return AjaxResult.success(list);
    }

    /**
     * 查询商品详情
     *
     * @param id
     * @return
     */
    @GetMapping("/goodsDetail")
    @ApiOperation(value = "商品详情")
    public AjaxResult<ShopGoodsDetailVo> goodsDetail(@Validated @IDMust() @RequestParam("id") Integer id) {
        Integer userId = LikeFrontThreadLocal.getUserId();
        ShopGoodsDetailVo detail = shopService.goodsDetail(id, userId);
        return AjaxResult.success(detail);
    }

    /**
     * 加入购物车
     *
     * @param shopCart
     * @return
     */
    @PostMapping("/addCart")
    @ApiOperation(value = "加入购物车")
    public AjaxResult<Boolean> addCart(@Validated @RequestBody ShopCart shopCart) {
        Integer userId = LikeFrontThreadLocal.getUserId();
        shopCart.setUserId(userId);
        shopService.addCart(shopCart);
        return AjaxResult.success(true);
    }

    /**
     * 查询购物车
     *
     * @return
     */
    @GetMapping("/cartList")
    @ApiOperation(value = "查询购物车")
    public AjaxResult<List<ShopCartListedVo>> cartList() {
        Integer userId = LikeFrontThreadLocal.getUserId();
        return AjaxResult.success(shopService.cartList(userId));
    }

    /**
     * 修改购物车选中状态
     *
     * @param shopCart
     * @return
     */
    @PostMapping("/updateCartChecked")
    @ApiOperation(value = "修改购物车选中状态")
    public AjaxResult<Boolean> updateCartChecked(@Validated @RequestBody ShopCart shopCart) {
        Integer userId = LikeFrontThreadLocal.getUserId();
        shopCart.setUserId(userId);
        shopService.updateCartChecked(shopCart);
        return AjaxResult.success(true);
    }

    /**
     * 删除购物车
     *
     * @param ids
     * @return
     */
    @GetMapping("/deleteCart")
    @ApiOperation(value = "删除购物车")
    public AjaxResult<Boolean> deleteCart(@Validated @IDMust() @RequestParam("ids") String ids) {
        shopService.deleteCart(ids.split(","));
        return AjaxResult.success(true);
    }

    /**
     * 预下单
     *
     * @param shopOrder
     * @return
     */
    @PostMapping("/previewOrder")
    @ApiOperation(value = "预下单")
    public AjaxResult<ShopOrder> previewOrder(@Validated @RequestBody ShopOrder shopOrder) {
        shopOrder.setUserId(LikeFrontThreadLocal.getUserId());
        return AjaxResult.success(shopService.previewOrder(shopOrder));
    }

    /**
     * 创建订单
     *
     * @param shopOrder
     * @return
     */
    @PostMapping("/createOrder")
    @ApiOperation(value = "创建订单")
    public AjaxResult<ShopOrder> updateCartChecked(@Validated @RequestBody ShopOrder shopOrder) {
        shopOrder.setUserId(LikeFrontThreadLocal.getUserId());
        return AjaxResult.success(shopService.createOrder(shopOrder));
    }

    /**
     * 添加用户地址
     *
     * @return
     */
    @PostMapping("/addUserAddress")
    @ApiOperation(value = "添加用户地址")
    public AjaxResult<Boolean> addUserAddress(@Validated @RequestBody ShopAddress shopAddress) {
        shopAddress.setUserId(LikeFrontThreadLocal.getUserId());
        shopService.addUserAddress(shopAddress);
        return AjaxResult.success(true);
    }

    /**
     * 查询用户地址列表
     *
     * @return
     */
    @GetMapping("/userAddressList")
    @ApiOperation(value = "查询用户地址列表")
    public AjaxResult<List<ShopAddressListedVo>> userAddressList() {
        return AjaxResult.success(shopService.userAddressList(LikeFrontThreadLocal.getUserId()));
    }

    /**
     * 查询用户地址信息
     *
     * @return
     */
    @GetMapping("/userAddress")
    @ApiOperation(value = "查询用户地址信息")
    public AjaxResult<ShopAddressDetailVo> userAddress(@Validated @IDMust() @RequestParam("id") Integer id) {
        return AjaxResult.success(shopService.userAddress(id));
    }

    /**
     * 删除用户地址信息
     *
     * @return
     */
    @GetMapping("/deleteUserAddress")
    @ApiOperation(value = "查询用户地址信息")
    public AjaxResult<Boolean> deleteUserAddress(@Validated @IDMust() @RequestParam("id") Integer id) {
        shopService.deleteUserAddress(id);
        return AjaxResult.success(true);
    }

    /**
     * 订单支付
     *
     * @param shopOrder
     * @return
     */
    @PostMapping("/payOrder")
    @ApiOperation(value = "订单支付")
    public AjaxResult<Boolean> payOrder(@Validated @RequestBody ShopOrder shopOrder) {
        shopService.payOrder(shopOrder);
        return AjaxResult.success(true);
    }

    /**
     * 订单列表
     *
     * @return
     */
    @GetMapping("/orderList")
    @ApiOperation(value = "订单列表")
    public AjaxResult<PageResult<ShopOrderListedVo>> orderList(@Validated PageValidate pageValidate,
                                                               @Validated ShopOrderSearchValidate shopOrderSearchValidate) {
        Integer userId = LikeFrontThreadLocal.getUserId();
        shopOrderSearchValidate.setUserId(userId);
        PageResult<ShopOrderListedVo> list = shopService.orderList(pageValidate, shopOrderSearchValidate);
        return AjaxResult.success(list);
    }

    /**
     * 收藏列表
     *
     * @param pageValidate
     * @return
     */
    @GetMapping("/collectList")
    @ApiOperation(value = "收藏列表")
    public AjaxResult<PageResult<ShopCollectListedVo>> collectList(@Validated PageValidate pageValidate) {
        Integer userId = LikeFrontThreadLocal.getUserId();

        PageResult<ShopCollectListedVo> list = shopService.collectList(pageValidate, userId);
        return AjaxResult.success(list);
    }

    /**
     * 收藏加入
     *
     * @param shopCollectCreateValidate
     * @return
     */
    @PostMapping("/addCollect")
    @ApiOperation(value = "收藏加入")
    public AjaxResult<Object> addCollect(@Validated @RequestBody ShopCollectCreateValidate shopCollectCreateValidate) {
        Integer goodsId = shopCollectCreateValidate.getGoodsId();
        Integer userId = LikeFrontThreadLocal.getUserId();

        shopService.addCollect(goodsId, userId);
        return AjaxResult.success();
    }

    /**
     * 收藏取消
     *
     * @param shopCollectCreateValidate
     * @return
     */
    @PostMapping("/cancelCollect")
    @ApiOperation(value = "收藏取消")
    public AjaxResult<Object> cancelCollect(@Validated @RequestBody ShopCollectCreateValidate shopCollectCreateValidate) {
        Integer goodsId = shopCollectCreateValidate.getGoodsId();
        Integer userId = LikeFrontThreadLocal.getUserId();

        shopService.cancelCollect(goodsId, userId);
        return AjaxResult.success();
    }

    /**
     * 取消订单
     *
     * @param shopOrder
     * @return
     */
    @PostMapping("/cancelOrder")
    @ApiOperation(value = "取消订单")
    public AjaxResult<Boolean> cancelOrder(@Validated @RequestBody ShopOrder shopOrder) {
        shopService.cancelOrder(shopOrder);
        return AjaxResult.success(true);
    }

    /**
     * 确认收货
     *
     * @param shopOrder
     * @return
     */
    @PostMapping("/receiveOrder")
    @ApiOperation(value = "确认收货")
    public AjaxResult<Boolean> receiveOrder(@Validated @RequestBody ShopOrder shopOrder) {
        shopService.receiveOrder(shopOrder);
        return AjaxResult.success(true);
    }

    /**
     * 订单评价
     *
     * @param shopAppraises
     * @return
     */
    @PostMapping("/orderEvaluation")
    @ApiOperation(value = "订单评价")
    public AjaxResult<Boolean> orderEvaluation(@Validated @RequestBody String shopAppraises) {
        Integer userId = LikeFrontThreadLocal.getUserId();
        List<ShopAppraise> shopAppraisesList = JSON.parseArray(shopAppraises, ShopAppraise.class);
        shopService.orderEvaluation(shopAppraisesList, userId);
        return AjaxResult.success(true);
    }

    /**
     * 评价列表
     *
     * @param goodsId
     * @return
     */
    @GetMapping("/evaluateList")
    @ApiOperation(value = "评价列表")
    public AjaxResult<List<ShopAppraiseListedVo>> evaluateList(@Validated @IDMust() @RequestParam("goodsId") Integer goodsId) {
        List<ShopAppraiseListedVo> list = shopService.evaluateList(goodsId);
        return AjaxResult.success(list);
    }

    /**
     * 添加留言
     *
     * @param shopMessage
     * @return
     */
    @PostMapping("/addMessage")
    @ApiOperation(value = "添加留言")
    public AjaxResult<Boolean> addMessage(@Validated @RequestBody ShopMessage shopMessage) {
        Integer userId = LikeFrontThreadLocal.getUserId();
        shopMessage.setUserId(userId);
        shopService.addMessage(shopMessage);
        return AjaxResult.success(true);
    }

    /**
     * 留言列表
     *
     * @return
     */
    @GetMapping("/messageList")
    @ApiOperation(value = "留言列表")
    public AjaxResult<List<ShopMessageListedVo>> messageList() {
        List<ShopMessageListedVo> list = shopService.messageList();
        return AjaxResult.success(list);
    }

    /**
     * 优惠券列表
     *
     * @return
     */
    @GetMapping("/couponList")
    @ApiOperation(value = "优惠券列表")
    public AjaxResult<List<ShopCouponListedVo>> couponList(@Validated ShopCoupon shopCoupon) {
        List<ShopCouponListedVo> list = shopService.getCouponList(shopCoupon);
        return AjaxResult.success(list);
    }

    /**
     * 领取优惠券
     *
     * @return
     */
    @PostMapping("/claimCoupons")
    @ApiOperation(value = "领取优惠券")
    public AjaxResult<Boolean> claimCoupons(@Validated @RequestBody ShopCouponUser shopCouponUser) {
        shopCouponUser.setUserId(LikeFrontThreadLocal.getUserId());
        shopService.claimCoupons(shopCouponUser);
        return AjaxResult.success(true);
    }

    /**
     * 我的优惠券列表
     *
     * @return
     */
    @GetMapping("/myCouponList")
    @ApiOperation(value = "我的优惠券列表")
    public AjaxResult<List<ShopCouponUserListedVo>> myCouponList() {
        List<ShopCouponUserListedVo> list = shopService.getMyCouponList();
        return AjaxResult.success(list);
    }

    /**
     * 申请退款
     *
     * @param shopOrder
     * @return
     */
    @PostMapping("/applyRefund")
    @ApiOperation(value = "申请退款")
    public AjaxResult<Boolean> applyRefund(@Validated @RequestBody ShopOrder shopOrder) {
        shopService.applyRefund(shopOrder);
        return AjaxResult.success(true);
    }


    /**
     * 查询秒杀商品列表
     *
     * @return
     */
    @NotLogin
    @GetMapping("/secKillGoodsList")
    @ApiOperation(value = "商品列表")
    public AjaxResult<List<ShopGoodsActivityListedVo>> secKillGoodsList(@RequestParam(name = "name", required = false) String name) {
        List<ShopGoodsActivityListedVo> list = shopService.secKillGoodsList(name);
        return AjaxResult.success(list);
    }

    /**
     * 删除订单
     *
     * @param shopOrder
     * @return
     */
    @PostMapping("/deleteOrder")
    @ApiOperation(value = "删除订单")
    public AjaxResult<Boolean> deleteOrder(@Validated @RequestBody ShopOrder shopOrder) {
        shopService.deleteOrder(shopOrder);
        return AjaxResult.success(true);
    }
}
