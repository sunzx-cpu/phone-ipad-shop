package com.mdd.admin.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.mdd.admin.service.IShopGoodsAttrService;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.validate.shop.ShopGoodsAttrCreateValidate;
import com.mdd.admin.validate.shop.ShopGoodsAttrSearchValidate;
import com.mdd.admin.validate.shop.ShopGoodsAttrUpdateValidate;
import com.mdd.admin.vo.shop.ShopGoodsAttrDetailVo;
import com.mdd.admin.vo.shop.ShopGoodsAttrListedVo;
import com.mdd.common.core.PageResult;
import com.mdd.common.entity.shop.ShopGoodsAttr;
import com.mdd.common.mapper.shop.ShopGoodsAttrMapper;
import com.mdd.common.util.TimeUtils;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;
import org.springframework.util.Assert;

import javax.annotation.Resource;
import java.util.Arrays;
import java.util.LinkedList;
import java.util.List;

/**
 * 商品属性实现类
 * @author LikeAdmin
 */
@Service
public class ShopGoodsAttrServiceImpl implements IShopGoodsAttrService {
        
    @Resource
    ShopGoodsAttrMapper shopGoodsAttrMapper;

    /**
     * 商品属性列表
     *
     * @author LikeAdmin
     * @param pageValidate 分页参数
     * @param searchValidate 搜索参数
     * @return PageResult<ShopGoodsAttrListedVo>
     */
    @Override
    public PageResult<ShopGoodsAttrListedVo> list(PageValidate pageValidate, ShopGoodsAttrSearchValidate searchValidate) {
        Integer page  = pageValidate.getPageNo();
        Integer limit = pageValidate.getPageSize();

        QueryWrapper<ShopGoodsAttr> queryWrapper = new QueryWrapper<>();
        queryWrapper.orderByDesc(Arrays.asList("sort", "id"));

        shopGoodsAttrMapper.setSearch(queryWrapper, searchValidate, new String[]{
            "=:goodsId@goods_id:str",
            "like:attrName@attr_name:str",
            "=:attrValue@attr_value:str",
            "=:stock:long",
            "=:price:str",
            "=:sort:long",
        });

        IPage<ShopGoodsAttr> iPage = shopGoodsAttrMapper.selectPage(new Page<>(page, limit), queryWrapper);

        List<ShopGoodsAttrListedVo> list = new LinkedList<>();
        for(ShopGoodsAttr item : iPage.getRecords()) {
            ShopGoodsAttrListedVo vo = new ShopGoodsAttrListedVo();
            BeanUtils.copyProperties(item, vo);
            vo.setCreateTime(TimeUtils.timestampToDate(item.getCreateTime()));
            vo.setUpdateTime(TimeUtils.timestampToDate(item.getUpdateTime()));
            list.add(vo);
        }

        return PageResult.iPageHandle(iPage.getTotal(), iPage.getCurrent(), iPage.getSize(), list);
    }

    /**
     * 商品属性详情
     *
     * @author LikeAdmin
     * @param id 主键参数
     * @return ShopGoodsAttr
     */
    @Override
    public ShopGoodsAttrDetailVo detail(Integer id) {
        ShopGoodsAttr model = shopGoodsAttrMapper.selectOne(
                new QueryWrapper<ShopGoodsAttr>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在");

        ShopGoodsAttrDetailVo vo = new ShopGoodsAttrDetailVo();
        BeanUtils.copyProperties(model, vo);
        return vo;
    }

    /**
     * 商品属性新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    @Override
    public void add(ShopGoodsAttrCreateValidate createValidate) {
        ShopGoodsAttr model = new ShopGoodsAttr();
        model.setGoodsId(createValidate.getGoodsId());
        model.setAttrName(createValidate.getAttrName());
        model.setAttrValue(createValidate.getAttrValue());
        model.setStock(createValidate.getStock());
        model.setPrice(createValidate.getPrice());
        model.setSort(createValidate.getSort());
        model.setCreateTime(System.currentTimeMillis() / 1000);
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopGoodsAttrMapper.insert(model);
    }

    /**
     * 商品属性编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    @Override
    public void edit(ShopGoodsAttrUpdateValidate updateValidate) {
        ShopGoodsAttr model = shopGoodsAttrMapper.selectOne(
                new QueryWrapper<ShopGoodsAttr>()
                    .eq("id",  updateValidate.getId())
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        model.setId(updateValidate.getId());
        model.setGoodsId(updateValidate.getGoodsId());
        model.setAttrName(updateValidate.getAttrName());
        model.setAttrValue(updateValidate.getAttrValue());
        model.setStock(updateValidate.getStock());
        model.setPrice(updateValidate.getPrice());
        model.setSort(updateValidate.getSort());
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopGoodsAttrMapper.updateById(model);
    }

    /**
     * 商品属性删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    @Override
    public void del(Integer id) {
        ShopGoodsAttr model = shopGoodsAttrMapper.selectOne(
                new QueryWrapper<ShopGoodsAttr>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        shopGoodsAttrMapper.delete(new QueryWrapper<ShopGoodsAttr>().eq("id", id));
    }

}
