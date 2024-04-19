package com.mdd.admin.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.mdd.admin.service.IShopAddressService;
import com.mdd.admin.validate.commons.PageValidate;
import com.mdd.admin.validate.shop.ShopAddressCreateValidate;
import com.mdd.admin.validate.shop.ShopAddressSearchValidate;
import com.mdd.admin.validate.shop.ShopAddressUpdateValidate;
import com.mdd.admin.vo.shop.ShopAddressDetailVo;
import com.mdd.admin.vo.shop.ShopAddressListedVo;
import com.mdd.common.core.PageResult;
import com.mdd.common.entity.shop.ShopAddress;
import com.mdd.common.mapper.shop.ShopAddressMapper;
import com.mdd.common.util.TimeUtils;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;
import org.springframework.util.Assert;

import javax.annotation.Resource;
import java.util.LinkedList;
import java.util.List;

/**
 * 用户地址实现类
 * @author LikeAdmin
 */
@Service
public class ShopAddressServiceImpl implements IShopAddressService {
        
    @Resource
    ShopAddressMapper shopAddressMapper;

    /**
     * 用户地址列表
     *
     * @author LikeAdmin
     * @param pageValidate 分页参数
     * @param searchValidate 搜索参数
     * @return PageResult<ShopAddressListedVo>
     */
    @Override
    public PageResult<ShopAddressListedVo> list(PageValidate pageValidate, ShopAddressSearchValidate searchValidate) {
        Integer page  = pageValidate.getPageNo();
        Integer limit = pageValidate.getPageSize();

        QueryWrapper<ShopAddress> queryWrapper = new QueryWrapper<>();
        queryWrapper.orderByDesc("id");

        shopAddressMapper.setSearch(queryWrapper, searchValidate, new String[]{
            "like:realName@real_name:str",
            "=:phone:str",
            "=:isDefault@is_default:str",
        });

        IPage<ShopAddress> iPage = shopAddressMapper.selectPage(new Page<>(page, limit), queryWrapper);

        List<ShopAddressListedVo> list = new LinkedList<>();
        for(ShopAddress item : iPage.getRecords()) {
            ShopAddressListedVo vo = new ShopAddressListedVo();
            BeanUtils.copyProperties(item, vo);
            vo.setCreateTime(TimeUtils.timestampToDate(item.getCreateTime()));
            list.add(vo);
        }

        return PageResult.iPageHandle(iPage.getTotal(), iPage.getCurrent(), iPage.getSize(), list);
    }

    /**
     * 用户地址详情
     *
     * @author LikeAdmin
     * @param id 主键参数
     * @return ShopAddress
     */
    @Override
    public ShopAddressDetailVo detail(Integer id) {
        ShopAddress model = shopAddressMapper.selectOne(
                new QueryWrapper<ShopAddress>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在");

        ShopAddressDetailVo vo = new ShopAddressDetailVo();
        BeanUtils.copyProperties(model, vo);
        return vo;
    }

    /**
     * 用户地址新增
     *
     * @author LikeAdmin
     * @param createValidate 参数
     */
    @Override
    public void add(ShopAddressCreateValidate createValidate) {
        ShopAddress model = new ShopAddress();
        model.setUserId(createValidate.getUserId());
        model.setRealName(createValidate.getRealName());
        model.setPhone(createValidate.getPhone());
        model.setProvince(createValidate.getProvince());
        model.setCity(createValidate.getCity());
        model.setDistrict(createValidate.getDistrict());
        model.setDetail(createValidate.getDetail());
        model.setPostCode(createValidate.getPostCode());
        model.setIsDefault(createValidate.getIsDefault());
        model.setCreateTime(System.currentTimeMillis() / 1000);
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopAddressMapper.insert(model);
    }

    /**
     * 用户地址编辑
     *
     * @author LikeAdmin
     * @param updateValidate 参数
     */
    @Override
    public void edit(ShopAddressUpdateValidate updateValidate) {
        ShopAddress model = shopAddressMapper.selectOne(
                new QueryWrapper<ShopAddress>()
                    .eq("id",  updateValidate.getId())
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        model.setId(updateValidate.getId());
        model.setUserId(updateValidate.getUserId());
        model.setRealName(updateValidate.getRealName());
        model.setPhone(updateValidate.getPhone());
        model.setProvince(updateValidate.getProvince());
        model.setCity(updateValidate.getCity());
        model.setDistrict(updateValidate.getDistrict());
        model.setDetail(updateValidate.getDetail());
        model.setPostCode(updateValidate.getPostCode());
        model.setIsDefault(updateValidate.getIsDefault());
        model.setUpdateTime(System.currentTimeMillis() / 1000);
        shopAddressMapper.updateById(model);
    }

    /**
     * 用户地址删除
     *
     * @author LikeAdmin
     * @param id 主键ID
     */
    @Override
    public void del(Integer id) {
        ShopAddress model = shopAddressMapper.selectOne(
                new QueryWrapper<ShopAddress>()
                    .eq("id", id)
                    .last("limit 1"));

        Assert.notNull(model, "数据不存在!");

        shopAddressMapper.delete(new QueryWrapper<ShopAddress>().eq("id", id));
    }

}
