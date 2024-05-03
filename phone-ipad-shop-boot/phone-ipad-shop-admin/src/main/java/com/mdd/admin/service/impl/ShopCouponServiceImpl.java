package com.mdd.admin.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.mdd.admin.service.IShopCouponService;
import com.mdd.admin.validate.shop.ShopCouponCreateValidate;
import com.mdd.admin.validate.shop.ShopCouponSearchValidate;
import com.mdd.admin.validate.shop.ShopCouponUpdateValidate;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.vo.shop.ShopCouponDetailVo;
import com.mdd.admin.vo.shop.ShopCouponListedVo;
import com.mdd.common.core.PageResult;
import com.mdd.common.entity.shop.ShopCoupon;
import com.mdd.common.mapper.shop.ShopCouponMapper;
import com.mdd.common.util.TimeUtils;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;
import org.springframework.util.Assert;

import javax.annotation.Resource;
import java.util.LinkedList;
import java.util.List;

/**
 * 优惠券实现类
 * @author LikeAdmin
 */
@Service
public class ShopCouponServiceImpl implements IShopCouponService {
        
    @Resource
    ShopCouponMapper shopCouponMapper;

    /**
     * 优惠券列表
     *
     * @author LikeAdmin
     * @param pageValidate 分页参数
     * @param searchValidate 搜索参数
     * @return PageResult<ShopCouponListedVo>
     */
    @Override
    public PageResult<ShopCouponListedVo> list(PageValidate pageValidate, ShopCouponSearchValidate searchValidate) {
        Integer page  = pageValidate.getPageNo();
        Integer limit = pageValidate.getPageSize();

        QueryWrapper<ShopCoupon> queryWrapper = new QueryWrapper<>();
        queryWrapper.orderByDesc("id");

        shopCouponMapper.setSearch(queryWrapper, searchValidate, new String[]{
            "like:name:str",
            "=:status:int",
        });

        IPage<ShopCoupon> iPage = shopCouponMapper.selectPage(new Page<>(page, limit), queryWrapper);

        List<ShopCouponListedVo> list = new LinkedList<>();
        for(ShopCoupon item : iPage.getRecords()) {
            ShopCouponListedVo vo = new ShopCouponListedVo();
            BeanUtils.copyProperties(item, vo);
            vo.setCreateTime(TimeUtils.timestampToDate(item.getCreateTime()));
            vo.setUpdateTime(TimeUtils.timestampToDate(item.getUpdateTime()));
            list.add(vo);
        }

        return PageResult.iPageHandle(iPage.getTotal(), iPage.getCurrent(), iPage.getSize(), list);
    }

    /**
     * 优惠券详情
     *
     * @author LikeAdmin
     * @param id 主键参数
     * @return ShopCoupon
     */
    @Override
    public ShopCouponDetailVo detail(Integer id) {
        ShopCoupon model = shopCouponMapper.selectOne(
                new QueryWrapper<ShopCoupon>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在");

        ShopCouponDetailVo vo = new ShopCouponDetailVo();
        BeanUtils.copyProperties(model, vo);
        return vo;
    }

    /**
     * 优惠券新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    @Override
    public void add(ShopCouponCreateValidate createValidate) {
        ShopCoupon model = new ShopCoupon();
        model.setName(createValidate.getName());
        model.setTag(createValidate.getTag());
        model.setPrice(createValidate.getPrice());
        model.setMinPrice(createValidate.getMinPrice());
        model.setInstr(createValidate.getInstr());
        model.setStartTime(createValidate.getStartTime());
        model.setEndTime(createValidate.getEndTime());
        model.setCreateTime(System.currentTimeMillis() / 1000);
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopCouponMapper.insert(model);
    }

    /**
     * 优惠券编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    @Override
    public void edit(ShopCouponUpdateValidate updateValidate) {
        ShopCoupon model = shopCouponMapper.selectOne(
                new QueryWrapper<ShopCoupon>()
                    .eq("id",  updateValidate.getId())
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        model.setId(updateValidate.getId());
        model.setName(updateValidate.getName());
        model.setTag(updateValidate.getTag());
        model.setPrice(updateValidate.getPrice());
        model.setMinPrice(updateValidate.getMinPrice());
        model.setInstr(updateValidate.getInstr());
        model.setStartTime(updateValidate.getStartTime());
        model.setEndTime(updateValidate.getEndTime());
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopCouponMapper.updateById(model);
    }

    /**
     * 优惠券删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    @Override
    public void del(Integer id) {
        ShopCoupon model = shopCouponMapper.selectOne(
                new QueryWrapper<ShopCoupon>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        shopCouponMapper.delete(new QueryWrapper<ShopCoupon>().eq("id", id));
    }

}
