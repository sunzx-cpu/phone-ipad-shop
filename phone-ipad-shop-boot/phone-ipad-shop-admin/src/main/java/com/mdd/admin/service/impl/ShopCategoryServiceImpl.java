package com.mdd.admin.service.impl;

import com.alibaba.fastjson2.JSONArray;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.mdd.admin.service.IShopCategoryService;
import com.mdd.admin.validate.shop.ShopCategoryCreateValidate;
import com.mdd.admin.validate.shop.ShopCategorySearchValidate;
import com.mdd.admin.validate.shop.ShopCategoryUpdateValidate;
import com.mdd.admin.vo.shop.ShopCategoryDetailVo;
import com.mdd.admin.vo.shop.ShopCategoryListedVo;
import com.mdd.common.entity.shop.ShopCategory;
import com.mdd.common.mapper.shop.ShopCategoryMapper;
import com.mdd.common.util.ListUtils;
import com.mdd.common.util.TimeUtils;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;
import org.springframework.util.Assert;

import javax.annotation.Resource;
import java.util.Arrays;
import java.util.LinkedList;
import java.util.List;

/**
 * 商品分类实现类
 * @author LikeAdmin
 */
@Service
public class ShopCategoryServiceImpl implements IShopCategoryService {
        
    @Resource
    ShopCategoryMapper shopCategoryMapper;

    /**
     * 商品分类列表
     *
     * @author LikeAdmin
     * @param searchValidate 搜索参数
     * @return JSONArray
     */
    @Override
    public JSONArray list(ShopCategorySearchValidate searchValidate) {

        QueryWrapper<ShopCategory> queryWrapper = new QueryWrapper<>();
        queryWrapper.orderByDesc(Arrays.asList("sort", "id"));

        shopCategoryMapper.setSearch(queryWrapper, searchValidate, new String[]{
            "like:name:str",
        });

        List<ShopCategory> array = shopCategoryMapper.selectList(queryWrapper);

        List<ShopCategoryListedVo> list = new LinkedList<>();
        for(ShopCategory item : array) {
            ShopCategoryListedVo vo = new ShopCategoryListedVo();
            BeanUtils.copyProperties(item, vo);
            vo.setCreateTime(TimeUtils.timestampToDate(item.getCreateTime()));
            vo.setUpdateTime(TimeUtils.timestampToDate(item.getUpdateTime()));
            list.add(vo);
        }

        JSONArray jsonArray = JSONArray.parseArray(JSONArray.toJSONString(array));
        return ListUtils.listToTree(jsonArray, "id", "pid", "children");
    }

    /**
     * 商品分类详情
     *
     * @author LikeAdmin
     * @param id 主键参数
     * @return ShopCategory
     */
    @Override
    public ShopCategoryDetailVo detail(Integer id) {
        ShopCategory model = shopCategoryMapper.selectOne(
                new QueryWrapper<ShopCategory>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在");

        ShopCategoryDetailVo vo = new ShopCategoryDetailVo();
        BeanUtils.copyProperties(model, vo);
        return vo;
    }

    /**
     * 商品分类新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    @Override
    public void add(ShopCategoryCreateValidate createValidate) {
        ShopCategory model = new ShopCategory();
        model.setName(createValidate.getName());
        model.setPid(createValidate.getPid());
        model.setSort(createValidate.getSort());
        model.setCreateTime(System.currentTimeMillis() / 1000);
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopCategoryMapper.insert(model);
    }

    /**
     * 商品分类编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    @Override
    public void edit(ShopCategoryUpdateValidate updateValidate) {
        ShopCategory model = shopCategoryMapper.selectOne(
                new QueryWrapper<ShopCategory>()
                    .eq("id",  updateValidate.getId())
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        model.setId(updateValidate.getId());
        model.setName(updateValidate.getName());
        model.setPid(updateValidate.getPid());
        model.setSort(updateValidate.getSort());
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopCategoryMapper.updateById(model);
    }

    /**
     * 商品分类删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    @Override
    public void del(Integer id) {
        ShopCategory model = shopCategoryMapper.selectOne(
                new QueryWrapper<ShopCategory>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        shopCategoryMapper.delete(new QueryWrapper<ShopCategory>().eq("id", id));
    }

}
