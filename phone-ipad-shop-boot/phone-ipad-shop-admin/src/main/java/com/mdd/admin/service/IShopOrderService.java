package com.mdd.admin.service;

import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.validate.shop.ShopOrderCreateValidate;
import com.mdd.admin.validate.shop.ShopOrderSearchValidate;
import com.mdd.admin.validate.shop.ShopOrderUpdateValidate;
import com.mdd.admin.vo.shop.ShopOrderDetailVo;
import com.mdd.admin.vo.shop.ShopOrderListedVo;
import com.mdd.common.core.PageResult;

/**
 * 商品订单服务接口类
 *
 * @author LikeAdmin
 */
public interface IShopOrderService {

    /**
     * 商品订单列表
     *
     * @param pageValidate   分页参数
     * @param searchValidate 搜索参数
     * @return PageResult<ShopOrderListedVo>
     * @author LikeAdmin
     */
    PageResult<ShopOrderListedVo> list(PageValidate pageValidate, ShopOrderSearchValidate searchValidate);

    /**
     * 商品订单详情
     *
     * @param id 主键ID
     * @return ShopOrderDetailVo
     * @author LikeAdmin
     */
    ShopOrderDetailVo detail(Integer id);

    /**
     * 商品订单新增
     *
     * @param createValidate 参数
     * @author LikeAdmin
     */
    void add(ShopOrderCreateValidate createValidate);

    /**
     * 商品订单编辑
     *
     * @param updateValidate 参数
     * @author LikeAdmin
     */
    void edit(ShopOrderUpdateValidate updateValidate);

    /**
     * 商品订单删除
     *
     * @param id 主键ID
     * @author LikeAdmin
     */
    void del(Integer id);

    /**
     * 发货
     *
     * @param updateValidate
     */
    void deliveryOrder(ShopOrderUpdateValidate updateValidate);

    void refundOrder(ShopOrderUpdateValidate updateValidate);
}
