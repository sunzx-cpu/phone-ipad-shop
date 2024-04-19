package com.mdd.admin.service;

import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.validate.shop.ShopCouponCreateValidate;
import com.mdd.admin.validate.shop.ShopCouponSearchValidate;
import com.mdd.admin.validate.shop.ShopCouponUpdateValidate;
import com.mdd.admin.vo.shop.ShopCouponDetailVo;
import com.mdd.admin.vo.shop.ShopCouponListedVo;
import com.mdd.common.core.PageResult;

/**
 * 优惠券服务接口类
 * @author LikeAdmin
 */
public interface IShopCouponService {

    /**
     * 优惠券列表
     *
     * @author LikeAdmin
     * @param pageValidate 分页参数
     * @param searchValidate 搜索参数
     * @return PageResult<ShopCouponListedVo>
     */
    PageResult<ShopCouponListedVo> list(PageValidate pageValidate, ShopCouponSearchValidate searchValidate);

    /**
     * 优惠券详情
     *
     * @author LikeAdmin
     * @param id 主键ID
     * @return ShopCouponDetailVo
     */
    ShopCouponDetailVo detail(Integer id);

    /**
     * 优惠券新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    void add(ShopCouponCreateValidate createValidate);

    /**
     * 优惠券编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    void edit(ShopCouponUpdateValidate updateValidate);

    /**
     * 优惠券删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    void del(Integer id);

}
