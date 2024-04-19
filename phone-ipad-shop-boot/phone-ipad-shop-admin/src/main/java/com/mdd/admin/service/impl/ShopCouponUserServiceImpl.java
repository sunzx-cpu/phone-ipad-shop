package com.mdd.admin.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.mdd.admin.service.IShopCouponUserService;
import com.mdd.admin.validate.shop.ShopCouponUserCreateValidate;
import com.mdd.admin.validate.shop.ShopCouponUserSearchValidate;
import com.mdd.admin.validate.shop.ShopCouponUserUpdateValidate;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.vo.shop.ShopCouponUserDetailVo;
import com.mdd.admin.vo.shop.ShopCouponUserListedVo;
import com.mdd.common.core.PageResult;
import com.mdd.common.entity.shop.ShopCouponUser;
import com.mdd.common.mapper.shop.ShopCouponUserMapper;
import com.mdd.common.util.TimeUtils;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;
import org.springframework.util.Assert;

import javax.annotation.Resource;
import java.util.LinkedList;
import java.util.List;

/**
 * 优惠券用户实现类
 * @author LikeAdmin
 */
@Service
public class ShopCouponUserServiceImpl implements IShopCouponUserService {
        
    @Resource
    ShopCouponUserMapper shopCouponUserMapper;

    /**
     * 优惠券用户列表
     *
     * @author LikeAdmin
     * @param pageValidate 分页参数
     * @param searchValidate 搜索参数
     * @return PageResult<ShopCouponUserListedVo>
     */
    @Override
    public PageResult<ShopCouponUserListedVo> list(PageValidate pageValidate, ShopCouponUserSearchValidate searchValidate) {
        Integer page  = pageValidate.getPageNo();
        Integer limit = pageValidate.getPageSize();

        QueryWrapper<ShopCouponUser> queryWrapper = new QueryWrapper<>();
        queryWrapper.orderByDesc("id");

        shopCouponUserMapper.setSearch(queryWrapper, searchValidate, new String[]{
            "=:userId@user_id:str",
            "=:couponId@coupon_id:long",
            "=:status@status:str",
        });

        IPage<ShopCouponUser> iPage = shopCouponUserMapper.selectPage(new Page<>(page, limit), queryWrapper);

        List<ShopCouponUserListedVo> list = new LinkedList<>();
        for(ShopCouponUser item : iPage.getRecords()) {
            ShopCouponUserListedVo vo = new ShopCouponUserListedVo();
            BeanUtils.copyProperties(item, vo);
            vo.setCreateTime(TimeUtils.timestampToDate(item.getCreateTime()));
            vo.setUpdateTime(TimeUtils.timestampToDate(item.getUpdateTime()));
            list.add(vo);
        }

        return PageResult.iPageHandle(iPage.getTotal(), iPage.getCurrent(), iPage.getSize(), list);
    }

    /**
     * 优惠券用户详情
     *
     * @author LikeAdmin
     * @param id 主键参数
     * @return ShopCouponUser
     */
    @Override
    public ShopCouponUserDetailVo detail(Integer id) {
        ShopCouponUser model = shopCouponUserMapper.selectOne(
                new QueryWrapper<ShopCouponUser>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在");

        ShopCouponUserDetailVo vo = new ShopCouponUserDetailVo();
        BeanUtils.copyProperties(model, vo);
        return vo;
    }

    /**
     * 优惠券用户新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    @Override
    public void add(ShopCouponUserCreateValidate createValidate) {
        ShopCouponUser model = new ShopCouponUser();
        model.setUserId(createValidate.getUserId());
        model.setCouponId(createValidate.getCouponId());
        model.setStatus(createValidate.getStatus());
        model.setCreateTime(System.currentTimeMillis() / 1000);
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopCouponUserMapper.insert(model);
    }

    /**
     * 优惠券用户编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    @Override
    public void edit(ShopCouponUserUpdateValidate updateValidate) {
        ShopCouponUser model = shopCouponUserMapper.selectOne(
                new QueryWrapper<ShopCouponUser>()
                    .eq("id",  updateValidate.getId())
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        model.setId(updateValidate.getId());
        model.setUserId(updateValidate.getUserId());
        model.setCouponId(updateValidate.getCouponId());
        model.setStatus(updateValidate.getStatus());
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopCouponUserMapper.updateById(model);
    }

    /**
     * 优惠券用户删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    @Override
    public void del(Integer id) {
        ShopCouponUser model = shopCouponUserMapper.selectOne(
                new QueryWrapper<ShopCouponUser>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        shopCouponUserMapper.delete(new QueryWrapper<ShopCouponUser>().eq("id", id));
    }

}
