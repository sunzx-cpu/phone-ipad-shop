package com.mdd.admin.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.github.yulichang.query.MPJQueryWrapper;
import com.mdd.admin.service.IShopAppraiseService;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.validate.shop.ShopAppraiseCreateValidate;
import com.mdd.admin.validate.shop.ShopAppraiseSearchValidate;
import com.mdd.admin.validate.shop.ShopAppraiseUpdateValidate;
import com.mdd.admin.vo.shop.ShopAppraiseDetailVo;
import com.mdd.admin.vo.shop.ShopAppraiseListedVo;
import com.mdd.common.config.GlobalConfig;
import com.mdd.common.core.PageResult;
import com.mdd.common.entity.shop.ShopAppraise;
import com.mdd.common.mapper.shop.ShopAppraiseMapper;
import com.mdd.common.util.TimeUtils;
import com.mdd.common.util.UrlUtils;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;
import org.springframework.util.Assert;

import javax.annotation.Resource;
import java.util.ArrayList;
import java.util.List;

/**
 * 评价实现类
 * @author LikeAdmin
 */
@Service
public class ShopAppraiseServiceImpl implements IShopAppraiseService {
        
    @Resource
    ShopAppraiseMapper shopAppraiseMapper;

    /**
     * 评价列表
     *
     * @author LikeAdmin
     * @param pageValidate 分页参数
     * @param searchValidate 搜索参数
     * @return PageResult<ShopAppraiseListedVo>
     */
    @Override
    public PageResult<ShopAppraiseListedVo> list(PageValidate pageValidate, ShopAppraiseSearchValidate searchValidate) {
        Integer page  = pageValidate.getPageNo();
        Integer limit = pageValidate.getPageSize();

        MPJQueryWrapper<ShopAppraise> mpjQueryWrapper = new MPJQueryWrapper<>();
        mpjQueryWrapper.selectAll(ShopAppraise.class);
        mpjQueryWrapper.innerJoin("?_shop_goods sf ON sf.id=t.goods_id".replace("?_", GlobalConfig.tablePrefix));
        mpjQueryWrapper.orderByDesc("id");

        shopAppraiseMapper.setSearch(mpjQueryWrapper, searchValidate, new String[]{
            "=:orderNo@order_no:str",
            "=:comment:str",
        });

        IPage<ShopAppraiseListedVo> iPage = shopAppraiseMapper.selectJoinPage(
                new Page<>(page, limit),
                ShopAppraiseListedVo.class,
                mpjQueryWrapper);

        for(ShopAppraiseListedVo item : iPage.getRecords()) {
            item.setCreateTime(TimeUtils.timestampToDate(item.getCreateTime()));
            List<String> pics = new ArrayList<>();
            for (String s : item.getPics().split(",")) {
                pics.add(UrlUtils.toAbsoluteUrl(s));
            }
            item.setPics(String.join(",", pics));
        }

        return PageResult.iPageHandle(iPage);
    }

    /**
     * 评价详情
     *
     * @author LikeAdmin
     * @param id 主键参数
     * @return ShopAppraise
     */
    @Override
    public ShopAppraiseDetailVo detail(Integer id) {
        ShopAppraise model = shopAppraiseMapper.selectOne(
                new QueryWrapper<ShopAppraise>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在");

        ShopAppraiseDetailVo vo = new ShopAppraiseDetailVo();
        BeanUtils.copyProperties(model, vo);
        return vo;
    }

    /**
     * 评价新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    @Override
    public void add(ShopAppraiseCreateValidate createValidate) {
        ShopAppraise model = new ShopAppraise();
        model.setCreateTime(System.currentTimeMillis() / 1000);
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopAppraiseMapper.insert(model);
    }

    /**
     * 评价编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    @Override
    public void edit(ShopAppraiseUpdateValidate updateValidate) {
        ShopAppraise model = shopAppraiseMapper.selectOne(
                new QueryWrapper<ShopAppraise>()
                    .eq("id",  updateValidate.getId())
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");
        model.setReplay(updateValidate.getReplay());
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopAppraiseMapper.updateById(model);
    }

    /**
     * 评价删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    @Override
    public void del(Integer id) {
        ShopAppraise model = shopAppraiseMapper.selectOne(
                new QueryWrapper<ShopAppraise>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        shopAppraiseMapper.delete(new QueryWrapper<ShopAppraise>().eq("id", id));
    }

}
