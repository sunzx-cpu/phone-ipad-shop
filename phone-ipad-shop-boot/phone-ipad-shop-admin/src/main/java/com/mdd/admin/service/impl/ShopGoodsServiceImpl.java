package com.mdd.admin.service.impl;

import cn.hutool.core.bean.BeanUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.github.yulichang.query.MPJQueryWrapper;
import com.mdd.admin.service.IShopGoodsService;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.validate.shop.ShopGoodsAttrCreateValidate;
import com.mdd.admin.validate.shop.ShopGoodsCreateValidate;
import com.mdd.admin.validate.shop.ShopGoodsSearchValidate;
import com.mdd.admin.validate.shop.ShopGoodsUpdateValidate;
import com.mdd.admin.vo.shop.ShopGoodsDetailVo;
import com.mdd.admin.vo.shop.ShopGoodsListedVo;
import com.mdd.common.config.GlobalConfig;
import com.mdd.common.core.PageResult;
import com.mdd.common.entity.shop.ShopGoods;
import com.mdd.common.entity.shop.ShopGoodsAttr;
import com.mdd.common.mapper.shop.ShopGoodsAttrMapper;
import com.mdd.common.mapper.shop.ShopGoodsMapper;
import com.mdd.common.util.TimeUtils;
import com.mdd.common.util.UrlUtils;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;
import org.springframework.util.Assert;

import javax.annotation.Resource;
import java.util.Arrays;
import java.util.List;

/**
 * 商品实现类
 * @author LikeAdmin
 */
@Service
public class ShopGoodsServiceImpl implements IShopGoodsService {
        
    @Resource
    ShopGoodsMapper shopGoodsMapper;
    @Resource
    ShopGoodsAttrMapper shopGoodsAttrMapper;

    /**
     * 商品列表
     *
     * @author LikeAdmin
     * @param pageValidate 分页参数
     * @param searchValidate 搜索参数
     * @return PageResult<ShopGoodsListedVo>
     */
    @Override
    public PageResult<ShopGoodsListedVo> list(PageValidate pageValidate, ShopGoodsSearchValidate searchValidate) {
        Integer page  = pageValidate.getPageNo();
        Integer limit = pageValidate.getPageSize();

        MPJQueryWrapper<ShopGoods> mpjQueryWrapper = new MPJQueryWrapper<>();
        mpjQueryWrapper.selectAll(ShopGoods.class);
        mpjQueryWrapper.select("sc.name as categoryName");
        mpjQueryWrapper.innerJoin("?_shop_category sc ON sc.id=t.category_id".replace("?_", GlobalConfig.tablePrefix));
        mpjQueryWrapper.orderByDesc(Arrays.asList("t.sort", "t.id"));

        shopGoodsMapper.setSearch(mpjQueryWrapper, searchValidate, new String[]{
            "like:goodsName@goods_name:str",
            "=:categoryId@category_id:str",
            "=:isOnSale@is_on_sale:long",
        });

        IPage<ShopGoodsListedVo> iPage = shopGoodsMapper.selectJoinPage(
                new Page<>(page, limit),
                ShopGoodsListedVo.class,
                mpjQueryWrapper);

        for(ShopGoodsListedVo item : iPage.getRecords()) {
            item.setImage(UrlUtils.toAbsoluteUrl(item.getImage()));
            item.setCreateTime(TimeUtils.timestampToDate(item.getCreateTime()));
        }

        return PageResult.iPageHandle(iPage);
    }

    /**
     * 商品详情
     *
     * @author LikeAdmin
     * @param id 主键参数
     * @return ShopGoods
     */
    @Override
    public ShopGoodsDetailVo detail(Integer id) {
        ShopGoods model = shopGoodsMapper.selectOne(
                new QueryWrapper<ShopGoods>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在");

        ShopGoodsDetailVo vo = new ShopGoodsDetailVo();
        BeanUtils.copyProperties(model, vo);
        vo.setImage(UrlUtils.toAbsoluteUrl(model.getImage()));
        List<ShopGoodsAttr> shopGoodsAttrs = shopGoodsAttrMapper.selectList(Wrappers.<ShopGoodsAttr>lambdaQuery().eq(ShopGoodsAttr::getAttrName, model.getSpecName()));
        vo.setAttrs(BeanUtil.copyToList(shopGoodsAttrs, ShopGoodsAttrCreateValidate.class));
        return vo;
    }

    /**
     * 商品新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    @Override
    public void add(ShopGoodsCreateValidate createValidate) {
        ShopGoods model = new ShopGoods();
        model.setGoodsName(createValidate.getGoodsName());
        model.setImage(UrlUtils.toRelativeUrl(createValidate.getImage()));
        model.setDescript(createValidate.getDescript());
        model.setDetail(createValidate.getDetail());
        model.setCategoryId(createValidate.getCategoryId());
        model.setPrice(createValidate.getPrice());
        model.setSales(createValidate.getSales());
        model.setStock(createValidate.getStock());
        model.setSort(createValidate.getSort());
        model.setIsHot(createValidate.getIsHot());
        model.setIsOnSale(createValidate.getIsOnSale());
        model.setVerifyStatus(createValidate.getVerifyStatus());
        model.setSpecType(createValidate.getSpecType());
        model.setCreateTime(System.currentTimeMillis() / 1000);
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopGoodsMapper.insert(model);
        // 保存商品属性
        createValidate.getAttrs().forEach(item -> {
            ShopGoodsAttr shopGoodsAttr = new ShopGoodsAttr();
            shopGoodsAttr.setGoodsId(model.getId());
            shopGoodsAttr.setPrice(item.getPrice());
            shopGoodsAttr.setAttrName(item.getAttrName());
            shopGoodsAttr.setAttrValue(item.getAttrValue());
            shopGoodsAttr.setStock(item.getStock());
            shopGoodsAttrMapper.insert(shopGoodsAttr);
        });
    }

    /**
     * 商品编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    @Override
    public void edit(ShopGoodsUpdateValidate updateValidate) {
        ShopGoods model = shopGoodsMapper.selectOne(
                new QueryWrapper<ShopGoods>()
                    .eq("id",  updateValidate.getId())
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        model.setId(updateValidate.getId());
        model.setGoodsName(updateValidate.getGoodsName());
        model.setImage(UrlUtils.toRelativeUrl(updateValidate.getImage()));
        model.setDescript(updateValidate.getDescript());
        model.setDetail(updateValidate.getDetail());
        model.setCategoryId(updateValidate.getCategoryId());
        model.setPrice(updateValidate.getPrice());
        model.setSales(updateValidate.getSales());
        model.setStock(updateValidate.getStock());
        model.setSort(updateValidate.getSort());
        model.setIsHot(updateValidate.getIsHot());
        model.setIsOnSale(updateValidate.getIsOnSale());
        model.setVerifyStatus(updateValidate.getVerifyStatus());
        model.setSpecType(updateValidate.getSpecType());
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopGoodsMapper.updateById(model);
        // 保存商品属性
        updateValidate.getAttrs().forEach(item -> {
            LambdaQueryWrapper<ShopGoodsAttr> wrapper = new LambdaQueryWrapper<ShopGoodsAttr>()
                    .eq(ShopGoodsAttr::getGoodsId, model.getId())
                    .eq(ShopGoodsAttr::getAttrName, item.getAttrName())
                    .eq(ShopGoodsAttr::getAttrValue, item.getAttrValue());
            ShopGoodsAttr goodsAttr = shopGoodsAttrMapper.selectOne(wrapper);
            if (goodsAttr == null) {
                ShopGoodsAttr shopGoodsAttr = new ShopGoodsAttr();
                shopGoodsAttr.setGoodsId(model.getId());
                shopGoodsAttr.setPrice(item.getPrice());
                shopGoodsAttr.setAttrName(item.getAttrName());
                shopGoodsAttr.setAttrValue(item.getAttrValue());
                shopGoodsAttr.setStock(item.getStock());
                shopGoodsAttrMapper.insert(shopGoodsAttr);
            } else {
                ShopGoodsAttr shopGoodsAttr = new ShopGoodsAttr();
                shopGoodsAttr.setGoodsId(model.getId());
                shopGoodsAttr.setPrice(item.getPrice());
                shopGoodsAttr.setAttrName(item.getAttrName());
                shopGoodsAttr.setAttrValue(item.getAttrValue());
                shopGoodsAttr.setStock(item.getStock());
                shopGoodsAttrMapper.update(shopGoodsAttr, wrapper);
            }
        });
    }

    /**
     * 商品删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    @Override
    public void del(Integer id) {
        ShopGoods model = shopGoodsMapper.selectOne(
                new QueryWrapper<ShopGoods>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        shopGoodsMapper.delete(new QueryWrapper<ShopGoods>().eq("id", id));
    }

}
