package com.mdd.admin.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.service.IShopMessageService;
import com.mdd.admin.validate.shop.ShopMessageCreateValidate;
import com.mdd.admin.validate.shop.ShopMessageUpdateValidate;
import com.mdd.admin.validate.shop.ShopMessageSearchValidate;
import com.mdd.admin.vo.shop.ShopMessageListedVo;
import com.mdd.admin.vo.shop.ShopMessageDetailVo;
import com.mdd.common.core.PageResult;
import com.mdd.common.entity.shop.ShopMessage;
import com.mdd.common.mapper.shop.ShopMessageMapper;
import com.mdd.common.util.TimeUtils;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;
import org.springframework.util.Assert;

import javax.annotation.Resource;
import java.util.*;

/**
 * 留言实现类
 * @author LikeAdmin
 */
@Service
public class ShopMessageServiceImpl implements IShopMessageService {
        
    @Resource
    ShopMessageMapper shopMessageMapper;

    /**
     * 留言列表
     *
     * @author LikeAdmin
     * @param pageValidate 分页参数
     * @param searchValidate 搜索参数
     * @return PageResult<ShopMessageListedVo>
     */
    @Override
    public PageResult<ShopMessageListedVo> list(PageValidate pageValidate, ShopMessageSearchValidate searchValidate) {
        Integer page  = pageValidate.getPageNo();
        Integer limit = pageValidate.getPageSize();

        QueryWrapper<ShopMessage> queryWrapper = new QueryWrapper<>();
        queryWrapper.orderByDesc("id");

        shopMessageMapper.setSearch(queryWrapper, searchValidate, new String[]{
            "=:content:str",
        });

        IPage<ShopMessage> iPage = shopMessageMapper.selectPage(new Page<>(page, limit), queryWrapper);

        List<ShopMessageListedVo> list = new LinkedList<>();
        for(ShopMessage item : iPage.getRecords()) {
            ShopMessageListedVo vo = new ShopMessageListedVo();
            BeanUtils.copyProperties(item, vo);
            vo.setCreateTime(TimeUtils.timestampToDate(item.getCreateTime()));
            list.add(vo);
        }

        return PageResult.iPageHandle(iPage.getTotal(), iPage.getCurrent(), iPage.getSize(), list);
    }

    /**
     * 留言详情
     *
     * @author LikeAdmin
     * @param id 主键参数
     * @return ShopMessage
     */
    @Override
    public ShopMessageDetailVo detail(Integer id) {
        ShopMessage model = shopMessageMapper.selectOne(
                new QueryWrapper<ShopMessage>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在");

        ShopMessageDetailVo vo = new ShopMessageDetailVo();
        BeanUtils.copyProperties(model, vo);
        return vo;
    }

    /**
     * 留言新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    @Override
    public void add(ShopMessageCreateValidate createValidate) {
        ShopMessage model = new ShopMessage();
        model.setCreateTime(System.currentTimeMillis() / 1000);
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopMessageMapper.insert(model);
    }

    /**
     * 留言编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    @Override
    public void edit(ShopMessageUpdateValidate updateValidate) {
        ShopMessage model = shopMessageMapper.selectOne(
                new QueryWrapper<ShopMessage>()
                    .eq("id",  updateValidate.getId())
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        model.setId(updateValidate.getId());
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopMessageMapper.updateById(model);
    }

    /**
     * 留言删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    @Override
    public void del(Integer id) {
        ShopMessage model = shopMessageMapper.selectOne(
                new QueryWrapper<ShopMessage>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        shopMessageMapper.delete(new QueryWrapper<ShopMessage>().eq("id", id));
    }

}
