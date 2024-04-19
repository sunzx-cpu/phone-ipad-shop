package com.mdd.admin.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.mdd.admin.service.IShopCartService;
import com.mdd.admin.validate.shop.ShopCartCreateValidate;
import com.mdd.admin.validate.shop.ShopCartSearchValidate;
import com.mdd.admin.validate.shop.ShopCartUpdateValidate;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.vo.shop.ShopCartDetailVo;
import com.mdd.admin.vo.shop.ShopCartListedVo;
import com.mdd.common.core.PageResult;
import com.mdd.common.entity.shop.ShopCart;
import com.mdd.common.mapper.shop.ShopCartMapper;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;
import org.springframework.util.Assert;

import javax.annotation.Resource;
import java.util.LinkedList;
import java.util.List;

/**
 * 购物车实现类
 * @author LikeAdmin
 */
@Service
public class ShopCartServiceImpl implements IShopCartService {
        
    @Resource
    ShopCartMapper shopCartMapper;

    /**
     * 购物车列表
     *
     * @author LikeAdmin
     * @param pageValidate 分页参数
     * @return PageResult<ShopCartListedVo>
     */
    @Override
    public PageResult<ShopCartListedVo> list(PageValidate pageValidate, ShopCartSearchValidate searchValidate) {
        Integer page  = pageValidate.getPageNo();
        Integer limit = pageValidate.getPageSize();

        QueryWrapper<ShopCart> queryWrapper = new QueryWrapper<>();
        queryWrapper.orderByDesc("id");


        IPage<ShopCart> iPage = shopCartMapper.selectPage(new Page<>(page, limit), queryWrapper);

        List<ShopCartListedVo> list = new LinkedList<>();
        for(ShopCart item : iPage.getRecords()) {
            ShopCartListedVo vo = new ShopCartListedVo();
            BeanUtils.copyProperties(item, vo);
            list.add(vo);
        }

        return PageResult.iPageHandle(iPage.getTotal(), iPage.getCurrent(), iPage.getSize(), list);
    }

    /**
     * 购物车详情
     *
     * @author LikeAdmin
     * @param id 主键参数
     * @return ShopCart
     */
    @Override
    public ShopCartDetailVo detail(Integer id) {
        ShopCart model = shopCartMapper.selectOne(
                new QueryWrapper<ShopCart>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在");

        ShopCartDetailVo vo = new ShopCartDetailVo();
        BeanUtils.copyProperties(model, vo);
        return vo;
    }

    /**
     * 购物车新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    @Override
    public void add(ShopCartCreateValidate createValidate) {
        ShopCart model = new ShopCart();
        model.setCreateTime(System.currentTimeMillis() / 1000);
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopCartMapper.insert(model);
    }

    /**
     * 购物车编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    @Override
    public void edit(ShopCartUpdateValidate updateValidate) {
        ShopCart model = shopCartMapper.selectOne(
                new QueryWrapper<ShopCart>()
                    .eq("id",  updateValidate.getId())
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopCartMapper.updateById(model);
    }

    /**
     * 购物车删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    @Override
    public void del(Integer id) {
        ShopCart model = shopCartMapper.selectOne(
                new QueryWrapper<ShopCart>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        shopCartMapper.delete(new QueryWrapper<ShopCart>().eq("id", id));
    }

}
