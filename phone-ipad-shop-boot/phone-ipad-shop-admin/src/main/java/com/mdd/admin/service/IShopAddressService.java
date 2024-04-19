package com.mdd.admin.service;

import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.validate.shop.ShopAddressCreateValidate;
import com.mdd.admin.validate.shop.ShopAddressSearchValidate;
import com.mdd.admin.validate.shop.ShopAddressUpdateValidate;
import com.mdd.admin.vo.shop.ShopAddressDetailVo;
import com.mdd.admin.vo.shop.ShopAddressListedVo;
import com.mdd.common.core.PageResult;

/**
 * 用户地址服务接口类
 * @author LikeAdmin
 */
public interface IShopAddressService {

    /**
     * 用户地址列表
     *
     * @author LikeAdmin
     * @param pageValidate 分页参数
     * @param searchValidate 搜索参数
     * @return PageResult<ShopAddressListedVo>
     */
    PageResult<ShopAddressListedVo> list(PageValidate pageValidate, ShopAddressSearchValidate searchValidate);

    /**
     * 用户地址详情
     *
     * @author LikeAdmin
     * @param id 主键ID
     * @return ShopAddressDetailVo
     */
    ShopAddressDetailVo detail(Integer id);

    /**
     * 用户地址新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    void add(ShopAddressCreateValidate createValidate);

    /**
     * 用户地址编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    void edit(ShopAddressUpdateValidate updateValidate);

    /**
     * 用户地址删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    void del(Integer id);

}
