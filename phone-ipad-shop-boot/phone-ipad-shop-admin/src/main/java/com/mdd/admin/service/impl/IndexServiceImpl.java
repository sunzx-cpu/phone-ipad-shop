package com.mdd.admin.service.impl;

import cn.hutool.core.date.DateUtil;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.mdd.admin.service.IIndexService;
import com.mdd.common.config.GlobalConfig;
import com.mdd.common.entity.shop.ShopOrder;
import com.mdd.common.mapper.shop.ShopOrderMapper;
import com.mdd.common.util.*;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.math.BigDecimal;
import java.util.*;

/**
 * 主页服务实现类
 */
@Service
public class IndexServiceImpl implements IIndexService {
    @Resource
    ShopOrderMapper shopOrderMapper;

    /**
     * 控制台数据
     *
     * @return Map<String, Object>
     * @author fzr
     */
    @Override
    public Map<String, Object> console() {
        Map<String, Object> console = new LinkedHashMap<>();

        // 版本信息
        Map<String, Object> version = new LinkedHashMap<>();
        version.put("name", ConfigUtils.get("website", "name", "LikeAdmin-Java"));
        version.put("version", GlobalConfig.version);
        version.put("website", "www.likeadmin.cn");
        version.put("based", "Vue3.x、ElementUI、MySQL");
        Map<String, String> channel = new LinkedHashMap<>();
        channel.put("gitee", "https://gitee.com/likeadmin/likeadmin_java");
        channel.put("website", "https://www.likeadmin.cn");
        version.put("channel", channel);
        console.put("version", version);

        // 今日数据
        Map<String, Object> today = new LinkedHashMap<>();
        List<ShopOrder> todaySales = shopOrderMapper.selectList(Wrappers.<ShopOrder>lambdaQuery()
                .ne(ShopOrder::getStatus, 0)
                .apply("TO_DAYS(NOW())-TO_DAYS(create_time) = 0"));

        List<ShopOrder> totalSales = shopOrderMapper.selectList(Wrappers.<ShopOrder>lambdaQuery()
                .ne(ShopOrder::getStatus, 0));

        List<ShopOrder> todayOrder = shopOrderMapper.selectList(Wrappers.<ShopOrder>lambdaQuery()
                .apply("TO_DAYS(NOW())-TO_DAYS(create_time) = 0"));

        List<ShopOrder> totalOrder = shopOrderMapper.selectList(new QueryWrapper<>());
        today.put("time", DateUtil.format(new Date(), "YYYY-MM-dd HH:mm:ss"));
        today.put("todayVisits", 10);   // 访问量(人)
        today.put("totalVisits", 100);  // 总访问量
        today.put("todaySales", todaySales.size() == 0 ? 0 : todaySales.stream().map(ShopOrder::getTotalPrice).reduce(BigDecimal::add));    // 销售额(元)
        today.put("totalSales", totalSales.size() == 0 ? 0 : totalSales.stream().map(ShopOrder::getTotalPrice).reduce(BigDecimal::add));    // 总销售额
        today.put("todayOrder", todayOrder.size());    // 订单量(笔)
        today.put("totalOrder", totalOrder.size());   // 总订单量
        today.put("todayUsers", 120);   // 新增用户
        today.put("totalUsers", 360);   // 总访用户
        console.put("today", today);

        // 访客图表
        Map<String, Object> visitor = new LinkedHashMap<>();
        List<String> date = TimeUtils.daysAgoDate(7);
        visitor.put("date", date);
        List<BigDecimal> list = new ArrayList<>();
        date.forEach(item -> {
            List<ShopOrder> orders = shopOrderMapper.selectList(Wrappers.<ShopOrder>lambdaQuery()
                    .apply("DATE_FORMAT(FROM_UNIXTIME(create_time) , '%Y-%m-%d') = '" + item + "'"));
            BigDecimal sum = orders.size() == 0 ? BigDecimal.ZERO : orders.stream().map(ShopOrder::getTotalPrice).reduce(BigDecimal::add).get();
            list.add(sum);
        });
        visitor.put("list", list);
        console.put("visitor", visitor);

        return console;
    }

    /**
     * 公共配置
     *
     * @return Map<String, Object>
     * @author fzr
     */
    @Override
    public Map<String, Object> config() {
        Map<String, String> website = ConfigUtils.get("website");
        String copyright = ConfigUtils.get("website", "copyright", "");

        String captchaStatus = YmlUtils.get("like.captcha.status");

        Map<String, Object> map = new LinkedHashMap<>();
        map.put("loginCaptcha", StringUtils.isNotNull(captchaStatus) && captchaStatus.equals("true"));
        map.put("webName", website.getOrDefault("name", ""));
        map.put("webLogo", UrlUtils.toAbsoluteUrl(website.getOrDefault("logo", "")));
        map.put("webFavicon", UrlUtils.toAbsoluteUrl(website.getOrDefault("favicon", "")));
        map.put("webBackdrop", UrlUtils.toAbsoluteUrl(website.getOrDefault("backdrop", "")));
        map.put("ossDomain", UrlUtils.domain());
        map.put("copyright", ListUtils.stringToListAsMapStr(copyright));

        return map;
    }

}
