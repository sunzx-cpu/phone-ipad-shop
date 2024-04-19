package com.mdd.admin.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.service.IShopOrderInfoService;
import com.mdd.admin.validate.shop.ShopOrderInfoCreateValidate;
import com.mdd.admin.validate.shop.ShopOrderInfoUpdateValidate;
import com.mdd.admin.validate.shop.ShopOrderInfoSearchValidate;
import com.mdd.admin.vo.shop.ShopOrderInfoListedVo;
import com.mdd.admin.vo.shop.ShopOrderInfoDetailVo;
import com.mdd.common.core.PageResult;
import com.mdd.common.entity.shop.ShopOrderInfo;
import com.mdd.common.mapper.shop.ShopOrderInfoMapper;
import com.mdd.common.util.TimeUtils;
import com.mdd.common.util.UrlUtils;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;
import org.springframework.util.Assert;

import javax.annotation.Resource;
import java.util.*;

/**
 * 商品订单详情实现类
 * @author LikeAdmin
 */
@Service
public class ShopOrderInfoServiceImpl implements IShopOrderInfoService {
        
    @Resource
    ShopOrderInfoMapper shopOrderInfoMapper;

    /**
     * 商品订单详情列表
     *
     * @author LikeAdmin
     * @param pageValidate 分页参数
     * @param searchValidate 搜索参数
     * @return PageResult<ShopOrderInfoListedVo>
     */
    @Override
    public PageResult<ShopOrderInfoListedVo> list(PageValidate pageValidate, ShopOrderInfoSearchValidate searchValidate) {
        Integer page  = pageValidate.getPageNo();
        Integer limit = pageValidate.getPageSize();

        QueryWrapper<ShopOrderInfo> queryWrapper = new QueryWrapper<>();
        queryWrapper.orderByDesc("id");

        shopOrderInfoMapper.setSearch(queryWrapper, searchValidate, new String[]{
            "like:orderNo@order_no:str",
            "like:goodsName@goods_name:str",
        });

        IPage<ShopOrderInfo> iPage = shopOrderInfoMapper.selectPage(new Page<>(page, limit), queryWrapper);

        List<ShopOrderInfoListedVo> list = new LinkedList<>();
        for(ShopOrderInfo item : iPage.getRecords()) {
            ShopOrderInfoListedVo vo = new ShopOrderInfoListedVo();
            BeanUtils.copyProperties(item, vo);
            vo.setImage(UrlUtils.toAbsoluteUrl(item.getImage()));
            vo.setCreateTime(TimeUtils.timestampToDate(item.getCreateTime()));
            list.add(vo);
        }

        return PageResult.iPageHandle(iPage.getTotal(), iPage.getCurrent(), iPage.getSize(), list);
    }

    /**
     * 商品订单详情详情
     *
     * @author LikeAdmin
     * @param id 主键参数
     * @return ShopOrderInfo
     */
    @Override
    public ShopOrderInfoDetailVo detail(Integer id) {
        ShopOrderInfo model = shopOrderInfoMapper.selectOne(
                new QueryWrapper<ShopOrderInfo>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在");

        ShopOrderInfoDetailVo vo = new ShopOrderInfoDetailVo();
        BeanUtils.copyProperties(model, vo);
        vo.setImage(UrlUtils.toAbsoluteUrl(model.getImage()));
        return vo;
    }

    /**
     * 商品订单详情新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    @Override
    public void add(ShopOrderInfoCreateValidate createValidate) {
        ShopOrderInfo model = new ShopOrderInfo();
        model.setOrderId(createValidate.getOrderId());
        model.setOrderNo(createValidate.getOrderNo());
        model.setGoodsId(createValidate.getGoodsId());
        model.setGoodsName(createValidate.getGoodsName());
        model.setImage(UrlUtils.toRelativeUrl(createValidate.getImage()));
        model.setPrice(createValidate.getPrice());
        model.setPayNum(createValidate.getPayNum());
        model.setIsReply(createValidate.getIsReply());
        model.setCreateTime(System.currentTimeMillis() / 1000);
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopOrderInfoMapper.insert(model);
    }

    /**
     * 商品订单详情编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    @Override
    public void edit(ShopOrderInfoUpdateValidate updateValidate) {
        ShopOrderInfo model = shopOrderInfoMapper.selectOne(
                new QueryWrapper<ShopOrderInfo>()
                    .eq("id",  updateValidate.getId())
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        model.setGoodsName(updateValidate.getGoodsName());
        model.setImage(UrlUtils.toRelativeUrl(updateValidate.getImage()));
        model.setPrice(updateValidate.getPrice());
        model.setPayNum(updateValidate.getPayNum());
        model.setIsReply(updateValidate.getIsReply());
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopOrderInfoMapper.updateById(model);
    }

    /**
     * 商品订单详情删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    @Override
    public void del(Integer id) {
        ShopOrderInfo model = shopOrderInfoMapper.selectOne(
                new QueryWrapper<ShopOrderInfo>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        shopOrderInfoMapper.delete(new QueryWrapper<ShopOrderInfo>().eq("id", id));
    }

}
