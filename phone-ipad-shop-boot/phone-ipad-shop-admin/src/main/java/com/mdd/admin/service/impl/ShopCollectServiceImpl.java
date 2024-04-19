package com.mdd.admin.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.github.yulichang.query.MPJQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.service.IShopCollectService;
import com.mdd.admin.validate.shop.ShopCollectCreateValidate;
import com.mdd.admin.validate.shop.ShopCollectUpdateValidate;
import com.mdd.admin.validate.shop.ShopCollectSearchValidate;
import com.mdd.admin.vo.shop.ShopCollectListedVo;
import com.mdd.admin.vo.shop.ShopCollectDetailVo;
import com.mdd.common.config.GlobalConfig;
import com.mdd.common.core.PageResult;
import com.mdd.common.entity.shop.ShopCollect;
import com.mdd.common.mapper.shop.ShopCollectMapper;
import com.mdd.common.util.TimeUtils;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;
import org.springframework.util.Assert;

import javax.annotation.Resource;

/**
 * 商品收藏实现类
 * @author LikeAdmin
 */
@Service
public class ShopCollectServiceImpl implements IShopCollectService {
        
    @Resource
    ShopCollectMapper shopCollectMapper;

    /**
     * 商品收藏列表
     *
     * @author LikeAdmin
     * @param pageValidate 分页参数
     * @param searchValidate 搜索参数
     * @return PageResult<ShopCollectListedVo>
     */
    @Override
    public PageResult<ShopCollectListedVo> list(PageValidate pageValidate, ShopCollectSearchValidate searchValidate) {
        Integer page  = pageValidate.getPageNo();
        Integer limit = pageValidate.getPageSize();

        MPJQueryWrapper<ShopCollect> mpjQueryWrapper = new MPJQueryWrapper<>();
        mpjQueryWrapper.selectAll(ShopCollect.class);
        mpjQueryWrapper.innerJoin("?_shop_goods sf ON sf.id=t.goods_id".replace("?_", GlobalConfig.tablePrefix));
        mpjQueryWrapper.orderByDesc("id");

        shopCollectMapper.setSearch(mpjQueryWrapper, searchValidate, new String[]{
            "=:userId@user_id:str",
            "=:goodsId@goods_id:str",
        });

        IPage<ShopCollectListedVo> iPage = shopCollectMapper.selectJoinPage(
                new Page<>(page, limit),
                ShopCollectListedVo.class,
                mpjQueryWrapper);

        for(ShopCollectListedVo item : iPage.getRecords()) {
            item.setCreateTime(TimeUtils.timestampToDate(item.getCreateTime()));
            item.setUpdateTime(TimeUtils.timestampToDate(item.getUpdateTime()));
        }

        return PageResult.iPageHandle(iPage);
    }

    /**
     * 商品收藏详情
     *
     * @author LikeAdmin
     * @param id 主键参数
     * @return ShopCollect
     */
    @Override
    public ShopCollectDetailVo detail(Integer id) {
        ShopCollect model = shopCollectMapper.selectOne(
                new QueryWrapper<ShopCollect>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在");

        ShopCollectDetailVo vo = new ShopCollectDetailVo();
        BeanUtils.copyProperties(model, vo);
        return vo;
    }

    /**
     * 商品收藏新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    @Override
    public void add(ShopCollectCreateValidate createValidate) {
        ShopCollect model = new ShopCollect();
        model.setUserId(createValidate.getUserId());
        model.setGoodsId(createValidate.getGoodsId());
        model.setCreateTime(System.currentTimeMillis() / 1000);
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopCollectMapper.insert(model);
    }

    /**
     * 商品收藏编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    @Override
    public void edit(ShopCollectUpdateValidate updateValidate) {
        ShopCollect model = shopCollectMapper.selectOne(
                new QueryWrapper<ShopCollect>()
                    .eq("id",  updateValidate.getId())
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        model.setId(updateValidate.getId());
        model.setUserId(updateValidate.getUserId());
        model.setGoodsId(updateValidate.getGoodsId());
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopCollectMapper.updateById(model);
    }

    /**
     * 商品收藏删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    @Override
    public void del(Integer id) {
        ShopCollect model = shopCollectMapper.selectOne(
                new QueryWrapper<ShopCollect>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        shopCollectMapper.delete(new QueryWrapper<ShopCollect>().eq("id", id));
    }

}
