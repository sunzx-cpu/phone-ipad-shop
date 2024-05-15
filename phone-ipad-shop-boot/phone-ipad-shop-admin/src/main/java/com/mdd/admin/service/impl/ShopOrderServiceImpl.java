package com.mdd.admin.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.github.yulichang.query.MPJQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.service.IShopOrderService;
import com.mdd.admin.validate.shop.ShopOrderCreateValidate;
import com.mdd.admin.validate.shop.ShopOrderUpdateValidate;
import com.mdd.admin.validate.shop.ShopOrderSearchValidate;
import com.mdd.admin.vo.shop.ShopOrderListedVo;
import com.mdd.admin.vo.shop.ShopOrderDetailVo;
import com.mdd.common.config.GlobalConfig;
import com.mdd.common.core.PageResult;
import com.mdd.common.entity.shop.ShopOrder;
import com.mdd.common.entity.shop.ShopOrderInfo;
import com.mdd.common.entity.user.User;
import com.mdd.common.mapper.shop.ShopOrderInfoMapper;
import com.mdd.common.mapper.shop.ShopOrderMapper;
import com.mdd.common.mapper.user.UserMapper;
import com.mdd.common.util.TimeUtils;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;
import org.springframework.util.Assert;

import javax.annotation.Resource;

/**
 * 商品订单实现类
 * @author LikeAdmin
 */
@Service
public class ShopOrderServiceImpl implements IShopOrderService {
        
    @Resource
    ShopOrderMapper shopOrderMapper;
    @Resource
    ShopOrderInfoMapper shopOrderInfoMapper;
    @Resource
    UserMapper userMapper;

    /**
     * 商品订单列表
     *
     * @author LikeAdmin
     * @param pageValidate 分页参数
     * @param searchValidate 搜索参数
     * @return PageResult<ShopOrderListedVo>
     */
    @Override
    public PageResult<ShopOrderListedVo> list(PageValidate pageValidate, ShopOrderSearchValidate searchValidate) {
        Integer page  = pageValidate.getPageNo();
        Integer limit = pageValidate.getPageSize();

        MPJQueryWrapper<ShopOrder> mpjQueryWrapper = new MPJQueryWrapper<>();
        mpjQueryWrapper.selectAll(ShopOrder.class);
        mpjQueryWrapper.innerJoin("?_shop_order_info soi ON soi.order_id=t.id".replace("?_", GlobalConfig.tablePrefix));
        mpjQueryWrapper.orderByDesc("id");

        shopOrderMapper.setSearch(mpjQueryWrapper, searchValidate, new String[]{
            "like:orderNo@t.order_no:str",
            "=:t.status:int",
            "=:payType@t.pay_type:int",
        });

        IPage<ShopOrderListedVo> iPage = shopOrderMapper.selectJoinPage(
                new Page<>(page, limit),
                ShopOrderListedVo.class,
                mpjQueryWrapper);

        for(ShopOrderListedVo item : iPage.getRecords()) {
            item.setCreateTime(TimeUtils.timestampToDate(item.getCreateTime()));
            item.setCancelTime(TimeUtils.timestampToDate(item.getCancelTime()));
            item.setPayTime(TimeUtils.timestampToDate(item.getPayTime()));
            item.setFinishTime(TimeUtils.timestampToDate(item.getFinishTime()));
        }

        return PageResult.iPageHandle(iPage);
    }

    /**
     * 商品订单详情
     *
     * @author LikeAdmin
     * @param id 主键参数
     * @return ShopOrder
     */
    @Override
    public ShopOrderDetailVo detail(Integer id) {
        ShopOrder model = shopOrderMapper.selectOne(
                new QueryWrapper<ShopOrder>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在");

        ShopOrderDetailVo vo = new ShopOrderDetailVo();
        BeanUtils.copyProperties(model, vo);
        User user = userMapper.selectById(model.getUserId());
        vo.setNickName(user.getNickname());
        vo.setMobile(user.getMobile());
        vo.setCreateTime(TimeUtils.timestampToDate(model.getCreateTime()));
        vo.setCancelTime(TimeUtils.timestampToDate(model.getCancelTime()));
        vo.setPayTime(TimeUtils.timestampToDate(model.getPayTime()));
        vo.setFinishTime(TimeUtils.timestampToDate(model.getFinishTime()));
        vo.setOrderInfos(shopOrderInfoMapper.selectList(Wrappers.<ShopOrderInfo>lambdaQuery().eq(ShopOrderInfo::getOrderId, id)));
        return vo;
    }

    /**
     * 商品订单新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    @Override
    public void add(ShopOrderCreateValidate createValidate) {
        ShopOrder model = new ShopOrder();
        model.setCreateTime(System.currentTimeMillis() / 1000);
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopOrderMapper.insert(model);
    }

    /**
     * 商品订单编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    @Override
    public void edit(ShopOrderUpdateValidate updateValidate) {
        ShopOrder model = shopOrderMapper.selectOne(
                new QueryWrapper<ShopOrder>()
                    .eq("id",  updateValidate.getId())
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        model.setId(updateValidate.getId());
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopOrderMapper.updateById(model);
    }

    /**
     * 商品订单删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    @Override
    public void del(Integer id) {
        ShopOrder model = shopOrderMapper.selectOne(
                new QueryWrapper<ShopOrder>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        shopOrderMapper.delete(new QueryWrapper<ShopOrder>().eq("id", id));
    }

    @Override
    public void deliveryOrder(ShopOrderUpdateValidate updateValidate) {
        ShopOrder shopOrder = shopOrderMapper.selectById(updateValidate.getId());
        shopOrder.setStatus(2);
        shopOrder.setUpdateTime(System.currentTimeMillis() / 1000);
        shopOrder.setDeliveryAddress(updateValidate.getDeliveryAddress());
        shopOrder.setDeliveryPhone(updateValidate.getDeliveryPhone());
        shopOrder.setDeliveryName(updateValidate.getDeliveryName());
        shopOrderMapper.updateById(shopOrder);
    }

    @Override
    public void refundOrder(ShopOrderUpdateValidate updateValidate) {
        ShopOrder shopOrder = shopOrderMapper.selectById(updateValidate.getId());
        shopOrder.setStatus(4);
        shopOrder.setUpdateTime(System.currentTimeMillis() / 1000);
        shopOrderMapper.updateById(shopOrder);
    }

}
