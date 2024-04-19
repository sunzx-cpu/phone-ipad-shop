package com.mdd.admin.service;

import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.validate.shop.ShopCouponUserCreateValidate;
import com.mdd.admin.validate.shop.ShopCouponUserSearchValidate;
import com.mdd.admin.validate.shop.ShopCouponUserUpdateValidate;
import com.mdd.admin.vo.shop.ShopCouponUserDetailVo;
import com.mdd.admin.vo.shop.ShopCouponUserListedVo;
import com.mdd.common.core.PageResult;

/**
 * 优惠券用户服务接口类
 * @author LikeAdmin
 */
public interface IShopCouponUserService {

    /**
     * 优惠券用户列表
     *
     * @author LikeAdmin
     * @param pageValidate 分页参数
     * @param searchValidate 搜索参数
     * @return PageResult<ShopCouponUserListedVo>
     */
    PageResult<ShopCouponUserListedVo> list(PageValidate pageValidate, ShopCouponUserSearchValidate searchValidate);

    /**
     * 优惠券用户详情
     *
     * @author LikeAdmin
     * @param id 主键ID
     * @return ShopCouponUserDetailVo
     */
    ShopCouponUserDetailVo detail(Integer id);

    /**
     * 优惠券用户新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    void add(ShopCouponUserCreateValidate createValidate);

    /**
     * 优惠券用户编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    void edit(ShopCouponUserUpdateValidate updateValidate);

    /**
     * 优惠券用户删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    void del(Integer id);

}
