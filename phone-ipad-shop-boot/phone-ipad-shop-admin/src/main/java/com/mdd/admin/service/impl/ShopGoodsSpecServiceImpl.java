package com.mdd.admin.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.mdd.admin.service.IShopGoodsSpecService;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.validate.shop.ShopGoodsSpecCreateValidate;
import com.mdd.admin.validate.shop.ShopGoodsSpecSearchValidate;
import com.mdd.admin.validate.shop.ShopGoodsSpecUpdateValidate;
import com.mdd.admin.vo.shop.ShopGoodsSpecDetailVo;
import com.mdd.admin.vo.shop.ShopGoodsSpecListedVo;
import com.mdd.common.core.PageResult;
import com.mdd.common.entity.shop.ShopGoodsSpec;
import com.mdd.common.mapper.shop.ShopGoodsSpecMapper;
import com.mdd.common.util.TimeUtils;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;
import org.springframework.util.Assert;

import javax.annotation.Resource;
import java.util.Arrays;
import java.util.LinkedList;
import java.util.List;

/**
 * 商品规格实现类
 * @author LikeAdmin
 */
@Service
public class ShopGoodsSpecServiceImpl implements IShopGoodsSpecService {
        
    @Resource
    ShopGoodsSpecMapper shopGoodsSpecMapper;

    /**
     * 商品规格列表
     *
     * @author LikeAdmin
     * @param pageValidate 分页参数
     * @param searchValidate 搜索参数
     * @return PageResult<ShopGoodsSpecListedVo>
     */
    @Override
    public PageResult<ShopGoodsSpecListedVo> list(PageValidate pageValidate, ShopGoodsSpecSearchValidate searchValidate) {
        Integer page  = pageValidate.getPageNo();
        Integer limit = pageValidate.getPageSize();

        QueryWrapper<ShopGoodsSpec> queryWrapper = new QueryWrapper<>();
        queryWrapper.orderByDesc(Arrays.asList("sort", "id"));

        shopGoodsSpecMapper.setSearch(queryWrapper, searchValidate, new String[]{
            "like:specName@spec_name:str",
            "=:specValue@spec_value:str",
            "=:sort:long",
        });

        IPage<ShopGoodsSpec> iPage = shopGoodsSpecMapper.selectPage(new Page<>(page, limit), queryWrapper);

        List<ShopGoodsSpecListedVo> list = new LinkedList<>();
        for(ShopGoodsSpec item : iPage.getRecords()) {
            ShopGoodsSpecListedVo vo = new ShopGoodsSpecListedVo();
            BeanUtils.copyProperties(item, vo);
            vo.setCreateTime(TimeUtils.timestampToDate(item.getCreateTime()));
            vo.setUpdateTime(TimeUtils.timestampToDate(item.getUpdateTime()));
            list.add(vo);
        }

        return PageResult.iPageHandle(iPage.getTotal(), iPage.getCurrent(), iPage.getSize(), list);
    }

    /**
     * 商品规格详情
     *
     * @author LikeAdmin
     * @param id 主键参数
     * @return ShopGoodsSpec
     */
    @Override
    public ShopGoodsSpecDetailVo detail(Integer id) {
        ShopGoodsSpec model = shopGoodsSpecMapper.selectOne(
                new QueryWrapper<ShopGoodsSpec>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在");

        ShopGoodsSpecDetailVo vo = new ShopGoodsSpecDetailVo();
        BeanUtils.copyProperties(model, vo);
        return vo;
    }

    /**
     * 商品规格新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    @Override
    public void add(ShopGoodsSpecCreateValidate createValidate) {
        ShopGoodsSpec model = new ShopGoodsSpec();
        model.setSpecName(createValidate.getSpecName());
        model.setSpecValue(createValidate.getSpecValue());
        model.setSort(createValidate.getSort());
        model.setCreateTime(System.currentTimeMillis() / 1000);
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopGoodsSpecMapper.insert(model);
    }

    /**
     * 商品规格编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    @Override
    public void edit(ShopGoodsSpecUpdateValidate updateValidate) {
        ShopGoodsSpec model = shopGoodsSpecMapper.selectOne(
                new QueryWrapper<ShopGoodsSpec>()
                    .eq("id",  updateValidate.getId())
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        model.setId(updateValidate.getId());
        model.setSpecName(updateValidate.getSpecName());
        model.setSpecValue(updateValidate.getSpecValue());
        model.setSort(updateValidate.getSort());
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopGoodsSpecMapper.updateById(model);
    }

    /**
     * 商品规格删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    @Override
    public void del(Integer id) {
        ShopGoodsSpec model = shopGoodsSpecMapper.selectOne(
                new QueryWrapper<ShopGoodsSpec>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        shopGoodsSpecMapper.delete(new QueryWrapper<ShopGoodsSpec>().eq("id", id));
    }

}
