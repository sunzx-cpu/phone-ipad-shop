package com.mdd.admin.service;

import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.validate.shop.ShopGoodsSpecCreateValidate;
import com.mdd.admin.validate.shop.ShopGoodsSpecSearchValidate;
import com.mdd.admin.validate.shop.ShopGoodsSpecUpdateValidate;
import com.mdd.admin.vo.shop.ShopGoodsSpecDetailVo;
import com.mdd.admin.vo.shop.ShopGoodsSpecListedVo;
import com.mdd.common.core.PageResult;

/**
 * 商品规格服务接口类
 * @author LikeAdmin
 */
public interface IShopGoodsSpecService {

    /**
     * 商品规格列表
     *
     * @author LikeAdmin
     * @param pageValidate 分页参数
     * @param searchValidate 搜索参数
     * @return PageResult<ShopGoodsSpecListedVo>
     */
    PageResult<ShopGoodsSpecListedVo> list(PageValidate pageValidate, ShopGoodsSpecSearchValidate searchValidate);

    /**
     * 商品规格详情
     *
     * @author LikeAdmin
     * @param id 主键ID
     * @return ShopGoodsSpecDetailVo
     */
    ShopGoodsSpecDetailVo detail(Integer id);

    /**
     * 商品规格新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    void add(ShopGoodsSpecCreateValidate createValidate);

    /**
     * 商品规格编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    void edit(ShopGoodsSpecUpdateValidate updateValidate);

    /**
     * 商品规格删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    void del(Integer id);

}
