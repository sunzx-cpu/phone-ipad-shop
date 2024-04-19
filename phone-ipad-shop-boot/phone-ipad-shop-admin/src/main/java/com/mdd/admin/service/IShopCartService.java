package com.mdd.admin.service;

import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.validate.shop.ShopCartCreateValidate;
import com.mdd.admin.validate.shop.ShopCartUpdateValidate;
import com.mdd.admin.validate.shop.ShopCartSearchValidate;
import com.mdd.admin.vo.shop.ShopCartListedVo;
import com.mdd.admin.vo.shop.ShopCartDetailVo;
import com.mdd.common.core.PageResult;

/**
 * 购物车服务接口类
 * @author LikeAdmin
 */
public interface IShopCartService {

    /**
     * 购物车列表
     *
     * @author LikeAdmin
     * @param pageValidate 分页参数
     * @param searchValidate 搜索参数
     * @return PageResult<ShopCartListedVo>
     */
    PageResult<ShopCartListedVo> list(PageValidate pageValidate, ShopCartSearchValidate searchValidate);

    /**
     * 购物车详情
     *
     * @author LikeAdmin
     * @param id 主键ID
     * @return ShopCartDetailVo
     */
    ShopCartDetailVo detail(Integer id);

    /**
     * 购物车新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    void add(ShopCartCreateValidate createValidate);

    /**
     * 购物车编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    void edit(ShopCartUpdateValidate updateValidate);

    /**
     * 购物车删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    void del(Integer id);

}
