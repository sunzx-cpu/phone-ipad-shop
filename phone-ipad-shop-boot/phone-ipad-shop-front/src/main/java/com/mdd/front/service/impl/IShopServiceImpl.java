package com.mdd.front.service.impl;

import cn.hutool.core.bean.BeanUtil;
import cn.hutool.core.date.DateUtil;
import cn.hutool.core.util.RandomUtil;
import cn.hutool.core.util.StrUtil;
import com.alibaba.fastjson2.JSONArray;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.core.toolkit.Assert;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.github.yulichang.query.MPJQueryWrapper;
import com.github.yulichang.wrapper.MPJLambdaWrapper;
import com.mdd.common.config.GlobalConfig;
import com.mdd.common.core.PageResult;
import com.mdd.common.entity.shop.*;
import com.mdd.common.entity.user.User;
import com.mdd.common.mapper.shop.*;
import com.mdd.common.mapper.user.UserMapper;
import com.mdd.common.util.ListUtils;
import com.mdd.common.util.StringUtils;
import com.mdd.common.util.TimeUtils;
import com.mdd.common.util.UrlUtils;
import com.mdd.front.LikeFrontThreadLocal;
import com.mdd.front.service.IShopService;
import com.mdd.front.validate.common.PageValidate;
import com.mdd.front.validate.shop.ShopGoodsAttrUpdateValidate;
import com.mdd.front.validate.shop.ShopGoodsSearchValidate;
import com.mdd.front.validate.shop.ShopOrderSearchValidate;
import com.mdd.front.vo.shop.*;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class IShopServiceImpl implements IShopService {
    @Resource
    ShopCategoryMapper shopCategoryMapper;
    @Resource
    ShopGoodsMapper shopGoodsMapper;
    @Resource
    ShopCartMapper shopCartMapper;
    @Resource
    ShopOrderMapper shopOrderMapper;
    @Resource
    ShopOrderInfoMapper shopOrderInfoMapper;
    @Resource
    ShopAddressMapper shopAddressMapper;
    @Resource
    ShopCollectMapper shopCollectMapper;
    @Resource
    ShopAppraiseMapper shopAppraiseMapper;
    @Resource
    UserMapper userMapper;
    @Resource
    ShopMessageMapper shopMessageMapper;
    @Resource
    ShopGoodsAttrMapper shopGoodsAttrMapper;
    @Resource
    ShopCouponMapper shopCouponMapper;
    @Resource
    ShopCouponUserMapper shopCouponUserMapper;
    @Resource
    ShopGoodsActivityMapper shopGoodsActivityMapper;

    @Override
    public JSONArray category(ShopCategory shopCategory) {
        QueryWrapper<ShopCategory> queryWrapper = new QueryWrapper<>();
        queryWrapper.orderByDesc(Arrays.asList("sort", "id"));
        shopCategoryMapper.setSearch(queryWrapper, shopCategory, new String[]{
                "like:name:str",
        });

        List<ShopCategory> array = shopCategoryMapper.selectList(queryWrapper);
        JSONArray jsonArray = JSONArray.parseArray(JSONArray.toJSONString(array));
        return ListUtils.listToTree(jsonArray, "id", "pid", "children");
    }

    @Override
    public PageResult<ShopGoodsListedVo> goodsList(PageValidate pageValidate, ShopGoodsSearchValidate searchValidate) {
        Integer page = pageValidate.getPageNo();
        Integer limit = pageValidate.getPageSize();

        MPJQueryWrapper<ShopGoods> mpjQueryWrapper = new MPJQueryWrapper<>();
        mpjQueryWrapper.selectAll(ShopGoods.class);
        mpjQueryWrapper.select("sc.name as categoryName");
        mpjQueryWrapper.innerJoin("?_shop_category sc ON sc.id=t.category_id".replace("?_", GlobalConfig.tablePrefix));
        mpjQueryWrapper.eq("t.verify_status", "1");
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

        for (ShopGoodsListedVo item : iPage.getRecords()) {
            item.setImage(UrlUtils.toAbsoluteUrl(item.getImage()));
            item.setCreateTime(TimeUtils.timestampToDate(item.getCreateTime()));
        }

        return PageResult.iPageHandle(iPage);
    }

    @Override
    public ShopGoodsDetailVo goodsDetail(Integer id, Integer userId) {
        ShopGoods model = shopGoodsMapper.selectOne(
                new QueryWrapper<ShopGoods>()
                        .eq("id", id)
                        .last("limit 1"));

        Assert.notNull(model, "数据不存在");

        ShopGoodsDetailVo vo = new ShopGoodsDetailVo();
        BeanUtils.copyProperties(model, vo);

        if (userId != null) {
            ShopCollect shopCollect = shopCollectMapper.selectOne(new QueryWrapper<ShopCollect>()
                    .eq("user_id", userId)
                    .eq("goods_id", id)
                    .eq("is_delete", 0)
                    .last("limit 1"));
            vo.setCollect(shopCollect != null);
        }
        vo.setImage(UrlUtils.toAbsoluteUrl(model.getImage()));
        List<ShopGoodsAttr> shopGoodsAttrs = shopGoodsAttrMapper.selectList(Wrappers.<ShopGoodsAttr>lambdaQuery().eq(ShopGoodsAttr::getAttrName, model.getSpecName()));
        vo.setAttrs(BeanUtil.copyToList(shopGoodsAttrs, ShopGoodsAttrUpdateValidate.class));
        return vo;
    }

    @Override
    public void addCart(ShopCart shopCart) {
        ShopGoods goods = shopGoodsMapper.selectById(shopCart.getGoodsId());
        Assert.notNull(goods, "未找到对应商品!");
        if (goods.getStock() <= 0) {
            Assert.isFalse(goods.getStock() <= 0, "库存不足!");
        }
        ShopCart cart = shopCartMapper.selectOne(Wrappers.<ShopCart>lambdaQuery()
                .eq(ShopCart::getUserId, shopCart.getUserId())
                .eq(ShopCart::getGoodsId, shopCart.getGoodsId())
                .eq(shopCart.getAttrId() != null, ShopCart::getAttrId, shopCart.getAttrId())
                .eq(shopCart.getCprice() != null, ShopCart::getCprice, shopCart.getCprice()));
        // 添加购物车数量
        if (cart != null) {
            cart.setCartNum(shopCart.getCartNum());
            cart.setUpdateTime(System.currentTimeMillis() / 1000);
            Assert.isFalse(shopCartMapper.updateById(cart) == 0, "添加购物车失败!");
        } else {
            // 新增购物车
            cart = new ShopCart();
            BeanUtils.copyProperties(shopCart, cart);
            cart.setCreateTime(System.currentTimeMillis() / 1000);
            cart.setUpdateTime(System.currentTimeMillis() / 1000);
            Assert.isFalse(shopCartMapper.insert(cart) == 0, "添加购物车失败!");
        }
    }

    @Override
    public List<ShopCartListedVo> cartList(Integer userId) {
        MPJLambdaWrapper<ShopCart> wrapper = new MPJLambdaWrapper<ShopCart>()
                .selectAll(ShopCart.class)
                .selectAll(ShopGoods.class)
                .selectFunc(() -> "IF(%s=1,true,false)", ShopCart::getChecked)
                .leftJoin(ShopGoods.class, ShopGoods::getId, ShopCart::getGoodsId)
                .eq(ShopCart::getUserId, userId);
        List<ShopCartListedVo> list = shopCartMapper.selectJoinList(ShopCartListedVo.class, wrapper);
        for (ShopCartListedVo item : list) {
            item.setImage(UrlUtils.toAbsoluteUrl(item.getImage()));
            item.setCreateTime(TimeUtils.timestampToDate(item.getCreateTime()));
            if (item.getAttrId() != null) {
                item.setPrice(shopGoodsAttrMapper.selectById(item.getAttrId()).getPrice());
            }
        }
        return list;
    }

    @Override
    public void updateCartChecked(ShopCart shopCart) {
        shopCartMapper.updateById(shopCart);
    }

    @Override
    public ShopOrder previewOrder(ShopOrder shopOrder) {
        String format = DateUtil.format(new Date(), "yyyyMMddHHmmss");
        String numbers = RandomUtil.randomNumbers(5);
        String orderNo = format + numbers;
        shopOrder.setOrderNo(orderNo);
        BigDecimal totalPrice = new BigDecimal(0);
        int totalNum = 0;
        for (ShopOrderInfo orderInfo : shopOrder.getOrderInfos()) {
            totalPrice = totalPrice.add(orderInfo.getPrice().multiply(new BigDecimal(orderInfo.getPayNum())));
            totalNum += orderInfo.getPayNum();
        }
        shopOrder.setTotalPrice(totalPrice);
        shopOrder.setTotalNum(totalNum);
        // 查询收货地址信息
        ShopAddress shopAddress = shopAddressMapper.selectOne(Wrappers.<ShopAddress>lambdaQuery()
                .eq(ShopAddress::getUserId, shopOrder.getUserId())
                .eq(ShopAddress::getIsDefault, 1));
        if (shopAddress != null) {
            shopOrder.setDeliveryName(shopAddress.getRealName());
            shopOrder.setDeliveryPhone(shopAddress.getPhone());
            shopOrder.setDeliveryAddress(shopAddress.getProvince() + shopAddress.getCity() + shopAddress.getDistrict() + shopAddress.getDetail());
        }
        return shopOrder;
    }

    @Override
    @Transactional
    public ShopOrder createOrder(ShopOrder shopOrder) {
        shopOrder.setCreateTime(System.currentTimeMillis() / 1000);
        shopOrder.setUpdateTime(System.currentTimeMillis() / 1000);
        shopOrder.setOrderNo(shopOrder.getOrderNo());
        shopOrder.setStatus(0);
        shopOrder.setRemark(shopOrder.getRemark());
        shopOrderMapper.insert(shopOrder);
        // 订单明细
        shopOrder.getOrderInfos().forEach(item -> {
            item.setOrderId(shopOrder.getId());
            item.setOrderNo(shopOrder.getOrderNo());
            item.setCreateTime(System.currentTimeMillis() / 1000);
            item.setUpdateTime(System.currentTimeMillis() / 1000);
            shopOrderInfoMapper.insert(item);
            // 创建订单后删除该订单的购物车商品
            shopCartMapper.delete(Wrappers.<ShopCart>lambdaQuery()
                    .eq(ShopCart::getUserId, shopOrder.getUserId())
                    .eq(ShopCart::getGoodsId, item.getGoodsId())
                    .eq(item.getAttrId() != null, ShopCart::getAttrId, item.getAttrId()));
        });
        return shopOrder;
    }

    @Override
    @Transactional
    public void addUserAddress(ShopAddress shopAddress) {
        if (shopAddress.getId() == null) {
            shopAddress.setCreateTime(System.currentTimeMillis() / 1000);
            shopAddress.setUpdateTime(System.currentTimeMillis() / 1000);
            ShopAddress address = shopAddressMapper.selectOne(Wrappers.<ShopAddress>lambdaQuery()
                    .eq(ShopAddress::getUserId, shopAddress.getUserId())
                    .eq(ShopAddress::getIsDefault, 1));
            if (address != null) {
                address.setIsDefault(0);
                shopAddressMapper.updateById(address);
                shopAddressMapper.insert(shopAddress);
            } else {
                shopAddress.setIsDefault(1);
                shopAddressMapper.insert(shopAddress);
            }
        } else {
            shopAddressMapper.updateById(shopAddress);
        }
    }

    @Override
    public List<ShopAddressListedVo> userAddressList(Integer userId) {
        List<ShopAddress> shopAddresses = shopAddressMapper.selectList(Wrappers.<ShopAddress>lambdaQuery()
                .eq(ShopAddress::getUserId, userId));
        List<ShopAddressListedVo> shopAddressListedVos = BeanUtil.copyToList(shopAddresses, ShopAddressListedVo.class);
        for (ShopAddressListedVo item : shopAddressListedVos) {
            item.setCreateTime(TimeUtils.timestampToDate(item.getCreateTime()));
        }
        return shopAddressListedVos;
    }

    @Override
    public ShopAddressDetailVo userAddress(Integer id) {
        ShopAddress shopAddress = shopAddressMapper.selectById(id);
        return BeanUtil.copyProperties(shopAddress, ShopAddressDetailVo.class);
    }

    @Override
    public void deleteUserAddress(Integer id) {
        shopAddressMapper.deleteById(id);
    }

    @Override
    public void payOrder(ShopOrder shopOrder) {
        Integer couponId = shopOrder.getCouponId();
        Integer payType = shopOrder.getPayType();
        shopOrder = shopOrderMapper.selectById(shopOrder.getId());
        shopOrder.setPayType(payType);
        shopOrder.setStatus(1);
        shopOrder.setPayTime(System.currentTimeMillis() / 1000);
        shopOrderMapper.updateById(shopOrder);
        // 使用了优惠券更改优惠券状态
        shopCouponUserMapper.update(new ShopCouponUser(), Wrappers.<ShopCouponUser>lambdaUpdate()
                .set(ShopCouponUser::getStatus, "1")
                .eq(ShopCouponUser::getUserId, LikeFrontThreadLocal.getUserId())
                .eq(ShopCouponUser::getCouponId, couponId));
    }

    @Override
    public PageResult<ShopOrderListedVo> orderList(PageValidate pageValidate, ShopOrderSearchValidate searchValidate) {
        Integer page = pageValidate.getPageNo();
        Integer limit = pageValidate.getPageSize();

        MPJQueryWrapper<ShopOrder> mpjQueryWrapper = new MPJQueryWrapper<>();
        mpjQueryWrapper.selectAll(ShopOrder.class);
        mpjQueryWrapper.orderByDesc("create_time");

        shopOrderMapper.setSearch(mpjQueryWrapper, searchValidate, new String[]{
                "like:orderNo@order_no:str",
                "=:status:int",
                "=:payType@pay_type:int",
                "=:userId@user_id:int",
        });

        IPage<ShopOrderListedVo> iPage = shopOrderMapper.selectJoinPage(
                new Page<>(page, limit),
                ShopOrderListedVo.class,
                mpjQueryWrapper);

        for (ShopOrderListedVo item : iPage.getRecords()) {
            item.setCreateTime(TimeUtils.timestampToDate(item.getCreateTime()));
            List<ShopOrderInfo> shopOrderInfos = shopOrderInfoMapper.selectList(Wrappers.<ShopOrderInfo>lambdaQuery().eq(ShopOrderInfo::getOrderId, item.getId()));
            item.setOrderInfos(BeanUtil.copyToList(shopOrderInfos, ShopOrderInfoListedVo.class));
        }

        return PageResult.iPageHandle(iPage);
    }

    @Override
    public PageResult<ShopCollectListedVo> collectList(PageValidate pageValidate, Integer userId) {
        Integer page = pageValidate.getPageNo();
        Integer limit = pageValidate.getPageSize();

        MPJQueryWrapper<ShopCollect> mpjQueryWrapper = new MPJQueryWrapper<>();
        mpjQueryWrapper.selectAll(ShopCollect.class)
                .select("sf.goods_name", "sf.image", "sf.descript", "sf.id as goods_id")
                .eq("t.user_id", userId)
                .eq("t.is_delete", 0)
                .eq("sf.is_on_sale", 1)
                .innerJoin("?_shop_goods sf ON sf.id=t.goods_id".replace("?_", GlobalConfig.tablePrefix))
                .orderByDesc("t.id");

        IPage<ShopCollectListedVo> iPage = shopCollectMapper.selectJoinPage(
                new Page<>(page, limit),
                ShopCollectListedVo.class,
                mpjQueryWrapper);

        for (ShopCollectListedVo item : iPage.getRecords()) {
            item.setCreateTime(TimeUtils.timestampToDate(item.getCreateTime()));
            item.setUpdateTime(TimeUtils.timestampToDate(item.getUpdateTime()));
            item.setImage(UrlUtils.toAbsoluteUrl(item.getImage()));
        }

        return PageResult.iPageHandle(iPage);
    }

    @Override
    public void addCollect(Integer goodsId, Integer userId) {
        ShopCollect shopCollect = shopCollectMapper.selectOne(
                new QueryWrapper<ShopCollect>()
                        .eq("goods_id", goodsId)
                        .eq("user_id", userId)
                        .last("limit 1"));

        if (StringUtils.isNotNull(shopCollect)) {
            shopCollect.setIsDelete(0);
            shopCollect.setUpdateTime(System.currentTimeMillis() / 1000);
            shopCollectMapper.updateById(shopCollect);
        } else {
            ShopCollect model = new ShopCollect();
            model.setGoodsId(goodsId);
            model.setUserId(userId);
            model.setIsDelete(0);
            model.setCreateTime(System.currentTimeMillis() / 1000);
            model.setUpdateTime(System.currentTimeMillis() / 1000);
            shopCollectMapper.insert(model);
        }
    }

    @Override
    public void cancelCollect(Integer goodsId, Integer userId) {
        ShopCollect shopCollect = shopCollectMapper.selectOne(
                new QueryWrapper<ShopCollect>()
                        .eq("goods_id", goodsId)
                        .eq("user_id", userId)
                        .eq("is_delete", 0)
                        .last("limit 1"));

        Assert.notNull(shopCollect, "收藏不存在!");

        shopCollect.setIsDelete(1);
        shopCollect.setUpdateTime(System.currentTimeMillis() / 1000);
        shopCollectMapper.updateById(shopCollect);
    }

    @Override
    public void cancelOrder(ShopOrder shopOrder) {
        shopOrder = shopOrderMapper.selectById(shopOrder.getId());
        shopOrder.setStatus(5);
        shopOrder.setCancelTime(System.currentTimeMillis() / 1000);
        shopOrderMapper.updateById(shopOrder);
    }

    @Override
    public void receiveOrder(ShopOrder shopOrder) {
        shopOrder = shopOrderMapper.selectById(shopOrder.getId());
        shopOrder.setStatus(3);
        shopOrder.setUpdateTime(System.currentTimeMillis() / 1000);
        shopOrderMapper.updateById(shopOrder);
    }

    @Override
    public void orderEvaluation(List<ShopAppraise> shopAppraises, Integer userId) {
        if (shopAppraises.size() > 0) {
            shopAppraises.forEach(item -> {
                item.setCreateTime(System.currentTimeMillis() / 1000);
                item.setUpdateTime(System.currentTimeMillis() / 1000);
                item.setUserId(userId);
                shopAppraiseMapper.insert(item);
            });
            // 更新订单状态
            ShopOrder shopOrder = new ShopOrder();
            shopOrder.setId(shopAppraises.get(0).getOrderId());
            shopOrder.setStatus(4);
            shopOrder.setFinishTime(System.currentTimeMillis() / 1000);
            shopOrderMapper.updateById(shopOrder);
        }
    }

    @Override
    public List<ShopAppraiseListedVo> evaluateList(Integer goodsId) {
        List<ShopAppraise> shopAppraises = shopAppraiseMapper.selectList(Wrappers.<ShopAppraise>lambdaQuery()
                .eq(ShopAppraise::getGoodsId, goodsId));
        List<ShopAppraiseListedVo> shopAppraiseListedVos = new ArrayList<>();
        shopAppraises.forEach(item -> {
            User user = userMapper.selectById(item.getUserId());
            ShopAppraiseListedVo shopAppraiseListedVo = BeanUtil.copyProperties(item, ShopAppraiseListedVo.class);
            shopAppraiseListedVo.setCreateTime(TimeUtils.timestampToDate(item.getCreateTime()));
            shopAppraiseListedVo.setNickName(user.getNickname());
            shopAppraiseListedVo.setAvatar(UrlUtils.toAbsoluteUrl(user.getAvatar()));
            List<String> picList = new ArrayList<>();
            for (String pic : item.getPics().split(",")) {
                picList.add(UrlUtils.toAbsoluteUrl(pic));
            }
            shopAppraiseListedVo.setPics(picList);
            shopAppraiseListedVos.add(shopAppraiseListedVo);
        });
        return shopAppraiseListedVos;
    }

    @Override
    public void addMessage(ShopMessage shopMessage) {
        shopMessage.setCreateTime(System.currentTimeMillis() / 1000);
        shopMessage.setUpdateTime(System.currentTimeMillis() / 1000);
        shopMessageMapper.insert(shopMessage);
    }

    @Override
    public List<ShopMessageListedVo> messageList() {
        List<ShopMessage> shopMessages = shopMessageMapper.selectList(new QueryWrapper<ShopMessage>());
        List<ShopMessageListedVo> shopMessageListedVos = new ArrayList<>();
        shopMessages.forEach(item -> {
            User user = userMapper.selectById(item.getUserId());
            ShopMessageListedVo shopMessageListedVo = BeanUtil.copyProperties(item, ShopMessageListedVo.class);
            shopMessageListedVo.setCreateTime(TimeUtils.timestampToDate(item.getCreateTime()));
            shopMessageListedVo.setNickName(user.getNickname());
            shopMessageListedVo.setAvatar(UrlUtils.toAbsoluteUrl(user.getAvatar()));
            shopMessageListedVos.add(shopMessageListedVo);
        });
        return shopMessageListedVos;
    }

    @Override
    public List<ShopCouponListedVo> getCouponList(ShopCoupon shopCoupon) {
        List<ShopCoupon> shopCoupons = shopCouponMapper.selectList(Wrappers.lambdaQuery());
        List<ShopCouponListedVo> list = BeanUtil.copyToList(shopCoupons, ShopCouponListedVo.class);
        list.forEach(item -> {
            ShopCouponUser shopCouponUser = shopCouponUserMapper.selectOne(Wrappers.<ShopCouponUser>lambdaQuery()
                    .eq(ShopCouponUser::getCouponId, item.getId())
                    .eq(ShopCouponUser::getUserId, LikeFrontThreadLocal.getUserId()));
            if (shopCouponUser != null) {
                item.setReceiveCoupon(true);
            } else {
                item.setReceiveCoupon(false);
            }
        });
        return list;
    }

    @Override
    public void claimCoupons(ShopCouponUser shopCouponUser) {
        ShopCouponUser coupon = shopCouponUserMapper.selectOne(Wrappers.<ShopCouponUser>lambdaQuery()
                .eq(ShopCouponUser::getCouponId, shopCouponUser.getCouponId())
                .eq(ShopCouponUser::getUserId, LikeFrontThreadLocal.getUserId()));
        Assert.isFalse(coupon != null, "您已领取过!");
        shopCouponUserMapper.insert(shopCouponUser);
    }

    @Override
    public List<ShopCouponUserListedVo> getMyCouponList() {
        List<ShopCouponUser> couponUserList = shopCouponUserMapper.selectList(Wrappers.<ShopCouponUser>lambdaQuery()
                .eq(ShopCouponUser::getStatus, "0")
                .eq(ShopCouponUser::getUserId, LikeFrontThreadLocal.getUserId()));
        List<ShopCouponUserListedVo> list = BeanUtil.copyToList(couponUserList, ShopCouponUserListedVo.class);
        list.forEach(item -> {
            ShopCoupon shopCoupon = shopCouponMapper.selectById(item.getCouponId());
            item.setName(shopCoupon.getName());
            item.setTag(shopCoupon.getTag());
            item.setPrice(shopCoupon.getPrice());
            item.setMinPrice(shopCoupon.getMinPrice());
            item.setInstr(shopCoupon.getInstr());
            item.setStartTime(shopCoupon.getStartTime());
            item.setEndTime(shopCoupon.getEndTime());
        });
        return list;
    }

    @Override
    public void applyRefund(ShopOrder shopOrder) {
        ShopOrder order = shopOrderMapper.selectById(shopOrder.getId());
        shopOrder.setId(order.getId());
        shopOrder.setStatus(6);
        shopOrder.setUpdateTime(System.currentTimeMillis() / 1000);
        shopOrderMapper.updateById(shopOrder);
    }

    @Override
    public List<ShopGoodsActivityListedVo> secKillGoodsList(String name) {
        List<ShopGoodsActivity> activityList = shopGoodsActivityMapper.selectList(Wrappers.<ShopGoodsActivity>lambdaQuery()
                .eq(StrUtil.isNotBlank(name),ShopGoodsActivity::getName, name)
                .eq(ShopGoodsActivity::getEndFlag, "0"));
        List<ShopGoodsActivityListedVo> list = BeanUtil.copyToList(activityList, ShopGoodsActivityListedVo.class);
        list.forEach(item -> {
            ShopGoods goods = shopGoodsMapper.selectById(item.getGoodsId());
            item.setGoodsName(goods.getGoodsName());
            item.setImage(UrlUtils.toAbsoluteUrl(goods.getImage()));
            item.setDescript(goods.getDescript());
            item.setDetail(goods.getDetail());
            item.setPrice(goods.getPrice());
            item.setSales(goods.getSales());
            item.setStock(goods.getStock());
            item.setIsOnSale(goods.getIsOnSale());
            item.setIsHot(goods.getIsHot());
            item.setCategoryId(goods.getCategoryId());
            item.setVerifyStatus(goods.getVerifyStatus());
            item.setSpecName(goods.getSpecName());
            item.setSpecType(goods.getSpecType());
            ShopCart shopCart = shopCartMapper.selectOne(Wrappers.<ShopCart>lambdaQuery()
                    .eq(ShopCart::getUserId, LikeFrontThreadLocal.getUserId())
                    .eq(ShopCart::getGoodsId, item.getId()));
            item.setCartNum(shopCart != null ? shopCart.getCartNum() : 0);

            List<ShopOrderInfo> shopOrderInfos = shopOrderInfoMapper.selectList(Wrappers.<ShopOrderInfo>lambdaQuery()
                    .eq(ShopOrderInfo::getGoodsId, item.getId()));
            if (shopOrderInfos.size() > 0) {
                MPJLambdaWrapper<ShopGoods> wrapper = new MPJLambdaWrapper<>();
                wrapper.distinct();
                wrapper.select(ShopOrder::getUserId);
                wrapper.in(ShopOrder::getId, shopOrderInfos.stream().map(ShopOrderInfo::getOrderId).collect(Collectors.toList()));
                item.setBuyNum(shopOrderMapper.selectJoinList(ShopOrder.class, wrapper).size());
            } else {
                item.setBuyNum(0);
            }
        });
        return list;
    }

    @Override
    public void deleteOrder(ShopOrder shopOrder) {
        shopOrderMapper.deleteById(shopOrder.getId());
    }

    @Override
    public void deleteCart(String[] ids) {
        shopCartMapper.deleteBatchIds(Arrays.asList(ids));
    }
}
