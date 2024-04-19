package com.mdd.admin.service;

import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.validate.shop.ShopGoodsAttrCreateValidate;
import com.mdd.admin.validate.shop.ShopGoodsAttrSearchValidate;
import com.mdd.admin.validate.shop.ShopGoodsAttrUpdateValidate;
import com.mdd.admin.vo.shop.ShopGoodsAttrDetailVo;
import com.mdd.admin.vo.shop.ShopGoodsAttrListedVo;
import com.mdd.common.core.PageResult;

/**
 * 商品属性服务接口类
 * @author LikeAdmin
 */
public interface IShopGoodsAttrService {

    /**
     * 商品属性列表
     *
     * @author LikeAdmin
     * @param pageValidate 分页参数
     * @param searchValidate 搜索参数
     * @return PageResult<ShopGoodsAttrListedVo>
     */
    PageResult<ShopGoodsAttrListedVo> list(PageValidate pageValidate, ShopGoodsAttrSearchValidate searchValidate);

    /**
     * 商品属性详情
     *
     * @author LikeAdmin
     * @param id 主键ID
     * @return ShopGoodsAttrDetailVo
     */
    ShopGoodsAttrDetailVo detail(Integer id);

    /**
     * 商品属性新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    void add(ShopGoodsAttrCreateValidate createValidate);

    /**
     * 商品属性编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    void edit(ShopGoodsAttrUpdateValidate updateValidate);

    /**
     * 商品属性删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    void del(Integer id);

}
