package com.mdd.front.service;

import com.alibaba.fastjson2.JSONArray;
import com.mdd.common.core.PageResult;
import com.mdd.common.entity.shop.*;
import com.mdd.front.validate.common.PageValidate;
import com.mdd.front.validate.shop.ShopGoodsSearchValidate;
import com.mdd.front.validate.shop.ShopOrderSearchValidate;
import com.mdd.front.vo.shop.*;

import java.util.List;

/**
 * 商品接口类
 */
public interface IShopService {

    /**
     * 商品分类
     */
    JSONArray category(ShopCategory shopCategory);

    /**
     * 商品列表
     */
    PageResult<ShopGoodsListedVo> goodsList(PageValidate pageValidate, ShopGoodsSearchValidate searchValidate);

    /**
     * 商品详情
     *
     * @param id
     * @return
     */
    ShopGoodsDetailVo goodsDetail(Integer id, Integer userId);

    /**
     * 添加购物车
     *
     * @param shopCart
     */
    void addCart(ShopCart shopCart);

    /**
     * 查询购物车
     *
     * @param userId
     * @return
     */
    List<ShopCartListedVo> cartList(Integer userId);

    /**
     * 修改购物车选中状态
     *
     * @param shopCart
     */
    void updateCartChecked(ShopCart shopCart);

    /**
     * 预下单
     *
     * @param shopOrder
     * @return
     */
    ShopOrder previewOrder(ShopOrder shopOrder);

    /**
     * 创建订单
     *
     * @param shopOrder
     * @return
     */
    ShopOrder createOrder(ShopOrder shopOrder);

    /**
     * 添加用户地址
     *
     * @param shopAddress
     * @return
     */
    void addUserAddress(ShopAddress shopAddress);

    /**
     * 查询用户地址列表
     *
     * @return
     */
    List<ShopAddressListedVo> userAddressList(Integer userId);

    /**
     * 查询用户地址信息
     *
     * @param id
     * @return
     */
    ShopAddressDetailVo userAddress(Integer id);

    /**
     * 删除用户地址信息
     *
     * @param id
     */
    void deleteUserAddress(Integer id);

    /**
     * 订单支付
     *
     * @param shopOrder
     */
    void payOrder(ShopOrder shopOrder);

    /**
     * 订单列表
     *
     * @param pageValidate
     * @param shopOrderSearchValidate
     * @return
     */
    PageResult<ShopOrderListedVo> orderList(PageValidate pageValidate, ShopOrderSearchValidate shopOrderSearchValidate);

    /**
     * 收藏列表
     *
     * @param pageValidate
     * @param userId
     * @return
     */
    PageResult<ShopCollectListedVo> collectList(PageValidate pageValidate, Integer userId);

    /**
     * 收藏加入
     *
     * @param goodsId
     * @param userId
     */
    void addCollect(Integer goodsId, Integer userId);

    /**
     * 收藏取消
     *
     * @param goodsId
     * @param userId
     */
    void cancelCollect(Integer goodsId, Integer userId);

    /**
     * 取消订单
     *
     * @param shopOrder
     */
    void cancelOrder(ShopOrder shopOrder);

    /**
     * 确认收货
     *
     * @param shopOrder
     */
    void receiveOrder(ShopOrder shopOrder);

    /**
     * 订单评价
     *
     * @param shopAppraises
     * @param userId
     */
    void orderEvaluation(List<ShopAppraise> shopAppraises, Integer userId);

    /**
     * 评价列表
     *
     * @param goodsId
     * @return
     */
    List<ShopAppraiseListedVo> evaluateList(Integer goodsId);

    /**
     * 添加留言
     *
     * @param shopMessage
     */
    void addMessage(ShopMessage shopMessage);

    /**
     * 留言列表
     * @return
     */
    List<ShopMessageListedVo> messageList();

    /**
     * 优惠券列表
     *
     * @param shopCoupon
     * @return
     */
    List<ShopCouponListedVo> getCouponList(ShopCoupon shopCoupon);

    /**
     * 领取优惠券
     *
     * @param shopCouponUser
     */
    void claimCoupons(ShopCouponUser shopCouponUser);

    /**
     * 我的优惠券列表
     * @return
     */
    List<ShopCouponUserListedVo> getMyCouponList();

    /**
     * 申请退款
     * @param shopOrder
     */
    void applyRefund(ShopOrder shopOrder);

    List<ShopGoodsActivityListedVo> secKillGoodsList(String name);

    void deleteOrder(ShopOrder shopOrder);

    void deleteCart(String[] id);
}
