package com.mdd.admin.service;

import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.validate.shop.ShopCollectCreateValidate;
import com.mdd.admin.validate.shop.ShopCollectUpdateValidate;
import com.mdd.admin.validate.shop.ShopCollectSearchValidate;
import com.mdd.admin.vo.shop.ShopCollectListedVo;
import com.mdd.admin.vo.shop.ShopCollectDetailVo;
import com.mdd.common.core.PageResult;

/**
 * 商品收藏服务接口类
 * @author LikeAdmin
 */
public interface IShopCollectService {

    /**
     * 商品收藏列表
     *
     * @author LikeAdmin
     * @param pageValidate 分页参数
     * @param searchValidate 搜索参数
     * @return PageResult<ShopCollectListedVo>
     */
    PageResult<ShopCollectListedVo> list(PageValidate pageValidate, ShopCollectSearchValidate searchValidate);

    /**
     * 商品收藏详情
     *
     * @author LikeAdmin
     * @param id 主键ID
     * @return ShopCollectDetailVo
     */
    ShopCollectDetailVo detail(Integer id);

    /**
     * 商品收藏新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    void add(ShopCollectCreateValidate createValidate);

    /**
     * 商品收藏编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    void edit(ShopCollectUpdateValidate updateValidate);

    /**
     * 商品收藏删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    void del(Integer id);

}
