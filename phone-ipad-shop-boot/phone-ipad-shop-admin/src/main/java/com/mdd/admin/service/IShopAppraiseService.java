package com.mdd.admin.service;

import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.validate.shop.ShopAppraiseCreateValidate;
import com.mdd.admin.validate.shop.ShopAppraiseUpdateValidate;
import com.mdd.admin.validate.shop.ShopAppraiseSearchValidate;
import com.mdd.admin.vo.shop.ShopAppraiseListedVo;
import com.mdd.admin.vo.shop.ShopAppraiseDetailVo;
import com.mdd.common.core.PageResult;

/**
 * 评价服务接口类
 * @author LikeAdmin
 */
public interface IShopAppraiseService {

    /**
     * 评价列表
     *
     * @author LikeAdmin
     * @param pageValidate 分页参数
     * @param searchValidate 搜索参数
     * @return PageResult<ShopAppraiseListedVo>
     */
    PageResult<ShopAppraiseListedVo> list(PageValidate pageValidate, ShopAppraiseSearchValidate searchValidate);

    /**
     * 评价详情
     *
     * @author LikeAdmin
     * @param id 主键ID
     * @return ShopAppraiseDetailVo
     */
    ShopAppraiseDetailVo detail(Integer id);

    /**
     * 评价新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    void add(ShopAppraiseCreateValidate createValidate);

    /**
     * 评价编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    void edit(ShopAppraiseUpdateValidate updateValidate);

    /**
     * 评价删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    void del(Integer id);

}
