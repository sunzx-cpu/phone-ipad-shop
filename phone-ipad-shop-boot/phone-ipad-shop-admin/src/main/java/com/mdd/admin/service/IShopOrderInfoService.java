package com.mdd.admin.service;

import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.validate.shop.ShopOrderInfoCreateValidate;
import com.mdd.admin.validate.shop.ShopOrderInfoUpdateValidate;
import com.mdd.admin.validate.shop.ShopOrderInfoSearchValidate;
import com.mdd.admin.vo.shop.ShopOrderInfoListedVo;
import com.mdd.admin.vo.shop.ShopOrderInfoDetailVo;
import com.mdd.common.core.PageResult;

/**
 * 商品订单详情服务接口类
 * @author LikeAdmin
 */
public interface IShopOrderInfoService {

    /**
     * 商品订单详情列表
     *
     * @author LikeAdmin
     * @param pageValidate 分页参数
     * @param searchValidate 搜索参数
     * @return PageResult<ShopOrderInfoListedVo>
     */
    PageResult<ShopOrderInfoListedVo> list(PageValidate pageValidate, ShopOrderInfoSearchValidate searchValidate);

    /**
     * 商品订单详情详情
     *
     * @author LikeAdmin
     * @param id 主键ID
     * @return ShopOrderInfoDetailVo
     */
    ShopOrderInfoDetailVo detail(Integer id);

    /**
     * 商品订单详情新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    void add(ShopOrderInfoCreateValidate createValidate);

    /**
     * 商品订单详情编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    void edit(ShopOrderInfoUpdateValidate updateValidate);

    /**
     * 商品订单详情删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    void del(Integer id);

}
