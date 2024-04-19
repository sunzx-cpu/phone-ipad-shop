package com.mdd.admin.service;

import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.validate.shop.ShopGoodsCreateValidate;
import com.mdd.admin.validate.shop.ShopGoodsUpdateValidate;
import com.mdd.admin.validate.shop.ShopGoodsSearchValidate;
import com.mdd.admin.vo.shop.ShopGoodsListedVo;
import com.mdd.admin.vo.shop.ShopGoodsDetailVo;
import com.mdd.common.core.PageResult;

/**
 * 商品服务接口类
 * @author LikeAdmin
 */
public interface IShopGoodsService {

    /**
     * 商品列表
     *
     * @author LikeAdmin
     * @param pageValidate 分页参数
     * @param searchValidate 搜索参数
     * @return PageResult<ShopGoodsListedVo>
     */
    PageResult<ShopGoodsListedVo> list(PageValidate pageValidate, ShopGoodsSearchValidate searchValidate);

    /**
     * 商品详情
     *
     * @author LikeAdmin
     * @param id 主键ID
     * @return ShopGoodsDetailVo
     */
    ShopGoodsDetailVo detail(Integer id);

    /**
     * 商品新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    void add(ShopGoodsCreateValidate createValidate);

    /**
     * 商品编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    void edit(ShopGoodsUpdateValidate updateValidate);

    /**
     * 商品删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    void del(Integer id);

}
