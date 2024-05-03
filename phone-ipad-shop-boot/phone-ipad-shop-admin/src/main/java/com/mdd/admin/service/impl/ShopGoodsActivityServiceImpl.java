package com.mdd.admin.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.mdd.admin.service.IShopGoodsActivityService;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.validate.shop.ShopGoodsActivityCreateValidate;
import com.mdd.admin.validate.shop.ShopGoodsActivitySearchValidate;
import com.mdd.admin.validate.shop.ShopGoodsActivityUpdateValidate;
import com.mdd.admin.vo.shop.ShopGoodsActivityDetailVo;
import com.mdd.admin.vo.shop.ShopGoodsActivityListedVo;
import com.mdd.common.core.PageResult;
import com.mdd.common.entity.shop.ShopGoodsActivity;
import com.mdd.common.mapper.shop.ShopGoodsActivityMapper;
import com.mdd.common.util.TimeUtils;
import org.springframework.beans.BeanUtils;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;
import org.springframework.util.Assert;

import javax.annotation.Resource;
import java.util.Arrays;
import java.util.Date;
import java.util.LinkedList;
import java.util.List;

/**
 * 商品活动实现类
 *
 * @author LikeAdmin
 */
@Service
public class ShopGoodsActivityServiceImpl implements IShopGoodsActivityService {

    @Resource
    ShopGoodsActivityMapper shopGoodsActivityMapper;

    /**
     * 商品活动列表
     *
     * @param pageValidate   分页参数
     * @param searchValidate 搜索参数
     * @return PageResult<ShopGoodsActivityListedVo>
     * @author LikeAdmin
     */
    @Override
    public PageResult<ShopGoodsActivityListedVo> list(PageValidate pageValidate, ShopGoodsActivitySearchValidate searchValidate) {
        Integer page = pageValidate.getPageNo();
        Integer limit = pageValidate.getPageSize();

        QueryWrapper<ShopGoodsActivity> queryWrapper = new QueryWrapper<>();
        queryWrapper.orderByDesc(Arrays.asList("sort", "id"));

        shopGoodsActivityMapper.setSearch(queryWrapper, searchValidate, new String[]{
                "=:goodsId@goods_id:str",
                "like:name:str",
                "datetime:startTimeStart-startTimeEnd@start_time:str",
                "datetime:endTimeStart-endTimeEnd@end_time:str",
                "=:endFlag@end_flag:long",
                "=:sort:long",
        });

        IPage<ShopGoodsActivity> iPage = shopGoodsActivityMapper.selectPage(new Page<>(page, limit), queryWrapper);

        List<ShopGoodsActivityListedVo> list = new LinkedList<>();
        for (ShopGoodsActivity item : iPage.getRecords()) {
            ShopGoodsActivityListedVo vo = new ShopGoodsActivityListedVo();
            BeanUtils.copyProperties(item, vo);
            vo.setCreateTime(TimeUtils.timestampToDate(item.getCreateTime()));
            vo.setUpdateTime(TimeUtils.timestampToDate(item.getUpdateTime()));
            list.add(vo);
        }

        return PageResult.iPageHandle(iPage.getTotal(), iPage.getCurrent(), iPage.getSize(), list);
    }

    /**
     * 商品活动详情
     *
     * @param id 主键参数
     * @return ShopGoodsActivity
     * @author LikeAdmin
     */
    @Override
    public ShopGoodsActivityDetailVo detail(Integer id) {
        ShopGoodsActivity model = shopGoodsActivityMapper.selectOne(
                new QueryWrapper<ShopGoodsActivity>()
                        .eq("id", id)
                        .last("limit 1"));

        Assert.notNull(model, "数据不存在");

        ShopGoodsActivityDetailVo vo = new ShopGoodsActivityDetailVo();
        BeanUtils.copyProperties(model, vo);
        return vo;
    }

    /**
     * 商品活动新增
     *
     * @param createValidate 参数
     * @author LikeAdmin
     */
    @Override
    public void add(ShopGoodsActivityCreateValidate createValidate) {
        ShopGoodsActivity model = new ShopGoodsActivity();
        model.setGoodsId(createValidate.getGoodsId());
        model.setName(createValidate.getName());
        model.setEndFlag(createValidate.getEndFlag());
        model.setSort(createValidate.getSort());
        model.setStartTime(createValidate.getStartTime());
        model.setEndTime(createValidate.getEndTime());
        model.setLimitBuy(createValidate.getLimitBuy());
        model.setCprice(createValidate.getCprice());
        model.setCreateTime(System.currentTimeMillis() / 1000);
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopGoodsActivityMapper.insert(model);
    }

    /**
     * 商品活动编辑
     *
     * @param updateValidate 参数
     * @author LikeAdmin
     */
    @Override
    public void edit(ShopGoodsActivityUpdateValidate updateValidate) {
        ShopGoodsActivity model = shopGoodsActivityMapper.selectOne(
                new QueryWrapper<ShopGoodsActivity>()
                        .eq("id", updateValidate.getId())
                        .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        model.setId(updateValidate.getId());
        model.setGoodsId(updateValidate.getGoodsId());
        model.setName(updateValidate.getName());
        model.setEndFlag(updateValidate.getEndFlag());
        model.setSort(updateValidate.getSort());
        model.setStartTime(updateValidate.getStartTime());
        model.setEndTime(updateValidate.getEndTime());
        model.setLimitBuy(updateValidate.getLimitBuy());
        model.setCprice(updateValidate.getCprice());
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopGoodsActivityMapper.updateById(model);
    }

    /**
     * 商品活动删除
     *
     * @param id 主键ID
     * @author LikeAdmin
     */
    @Override
    public void del(Integer id) {
        ShopGoodsActivity model = shopGoodsActivityMapper.selectOne(
                new QueryWrapper<ShopGoodsActivity>()
                        .eq("id", id)
                        .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        shopGoodsActivityMapper.delete(new QueryWrapper<ShopGoodsActivity>().eq("id", id));
    }

    @Scheduled(fixedDelay = 3000)
    public void autoSetActivity() {
        List<ShopGoodsActivity> activityList = shopGoodsActivityMapper.selectList(Wrappers.<ShopGoodsActivity>lambdaQuery()
                .le(ShopGoodsActivity::getEndTime, new Date()));
        activityList.forEach(item -> {
            item.setEndFlag("1");
            shopGoodsActivityMapper.updateById(item);
        });
    }
}
