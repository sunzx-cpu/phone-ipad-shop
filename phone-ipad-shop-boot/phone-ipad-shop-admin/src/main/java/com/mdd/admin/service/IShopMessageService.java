package com.mdd.admin.service;

import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.validate.shop.ShopMessageCreateValidate;
import com.mdd.admin.validate.shop.ShopMessageUpdateValidate;
import com.mdd.admin.validate.shop.ShopMessageSearchValidate;
import com.mdd.admin.vo.shop.ShopMessageListedVo;
import com.mdd.admin.vo.shop.ShopMessageDetailVo;
import com.mdd.common.core.PageResult;

/**
 * 留言服务接口类
 * @author LikeAdmin
 */
public interface IShopMessageService {

    /**
     * 留言列表
     *
     * @author LikeAdmin
     * @param pageValidate 分页参数
     * @param searchValidate 搜索参数
     * @return PageResult<ShopMessageListedVo>
     */
    PageResult<ShopMessageListedVo> list(PageValidate pageValidate, ShopMessageSearchValidate searchValidate);

    /**
     * 留言详情
     *
     * @author LikeAdmin
     * @param id 主键ID
     * @return ShopMessageDetailVo
     */
    ShopMessageDetailVo detail(Integer id);

    /**
     * 留言新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    void add(ShopMessageCreateValidate createValidate);

    /**
     * 留言编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    void edit(ShopMessageUpdateValidate updateValidate);

    /**
     * 留言删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    void del(Integer id);

}
