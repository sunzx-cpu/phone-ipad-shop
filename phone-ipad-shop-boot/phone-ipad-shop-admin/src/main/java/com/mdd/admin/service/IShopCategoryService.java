package com.mdd.admin.service;

import com.alibaba.fastjson2.JSONArray;
import com.mdd.admin.validate.shop.ShopCategoryCreateValidate;
import com.mdd.admin.validate.shop.ShopCategoryUpdateValidate;
import com.mdd.admin.validate.shop.ShopCategorySearchValidate;
import com.mdd.admin.vo.shop.ShopCategoryDetailVo;

/**
 * 商品分类服务接口类
 * @author LikeAdmin
 */
public interface IShopCategoryService {

    /**
     * 商品分类列表
     *
     * @author LikeAdmin
     * @param searchValidate 搜索参数
     * @return JSONArray
    */
    JSONArray list(ShopCategorySearchValidate searchValidate);

    /**
     * 商品分类详情
     *
     * @author LikeAdmin
     * @param id 主键ID
     * @return ShopCategoryDetailVo
     */
    ShopCategoryDetailVo detail(Integer id);

    /**
     * 商品分类新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    void add(ShopCategoryCreateValidate createValidate);

    /**
     * 商品分类编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    void edit(ShopCategoryUpdateValidate updateValidate);

    /**
     * 商品分类删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    void del(Integer id);

}
