package com.mdd.admin.service;

import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.validate.shop.ShopGoodsActivityCreateValidate;
import com.mdd.admin.validate.shop.ShopGoodsActivitySearchValidate;
import com.mdd.admin.validate.shop.ShopGoodsActivityUpdateValidate;
import com.mdd.admin.vo.shop.ShopGoodsActivityDetailVo;
import com.mdd.admin.vo.shop.ShopGoodsActivityListedVo;
import com.mdd.common.core.PageResult;

/**
 * 商品活动服务接口类
 * @author LikeAdmin
 */
public interface IShopGoodsActivityService {

    /**
     * 商品活动列表
     *
     * @author LikeAdmin
     * @param pageValidate 分页参数
     * @param searchValidate 搜索参数
     * @return PageResult<ShopGoodsActivityListedVo>
     */
    PageResult<ShopGoodsActivityListedVo> list(PageValidate pageValidate, ShopGoodsActivitySearchValidate searchValidate);

    /**
     * 商品活动详情
     *
     * @author LikeAdmin
     * @param id 主键ID
     * @return ShopGoodsActivityDetailVo
     */
    ShopGoodsActivityDetailVo detail(Integer id);

    /**
     * 商品活动新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    void add(ShopGoodsActivityCreateValidate createValidate);

    /**
     * 商品活动编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    void edit(ShopGoodsActivityUpdateValidate updateValidate);

    /**
     * 商品活动删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    void del(Integer id);

}
