/*
 Navicat Premium Data Transfer

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 80100 (8.1.0)
 Source Host           : localhost:3306
 Source Schema         : phone_ipad_shop_db

 Target Server Type    : MySQL
 Target Server Version : 80100 (8.1.0)
 File Encoding         : 65001

 Date: 15/05/2024 14:42:09
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for la_album
-- ----------------------------
DROP TABLE IF EXISTS `la_album`;
CREATE TABLE `la_album`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `cid` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '类目ID',
  `aid` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '管理员ID',
  `uid` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户ID',
  `type` tinyint UNSIGNED NOT NULL DEFAULT 10 COMMENT '文件类型: [10=图片, 20=视频]',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '文件名称',
  `uri` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '文件路径',
  `ext` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '文件扩展',
  `size` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '文件大小',
  `is_delete` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否删除: 0=否, 1=是',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `delete_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_cid`(`cid` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 76 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '相册管理表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_album
-- ----------------------------
INSERT INTO `la_album` VALUES (1, 1, 1, 0, 10, 'xianhua_cardstyle.jpg', 'image/20231129/f0da2ec0-a79c-4528-970b-692497214147.jpg', 'jpg', 38844, 1, 1701229598, 1701229598, 1711857922);
INSERT INTO `la_album` VALUES (2, 1, 1, 0, 10, 'hua4.jpg', 'image/20231129/e0ec7241-38b0-40f3-883b-6671fdd92ef5.jpg', 'jpg', 155843, 1, 1701229598, 1701229598, 1711857922);
INSERT INTO `la_album` VALUES (3, 1, 1, 0, 10, 'hua3.jpg', 'image/20231129/e205e290-88b4-4ade-b413-3f9e5220ac6a.jpg', 'jpg', 183027, 1, 1701229598, 1701229598, 1711857922);
INSERT INTO `la_album` VALUES (4, 1, 1, 0, 10, 'by_20220424095209821.jpg', 'image/20231129/8cf2bc82-eb97-4079-91f9-b8832bcd7535.jpg', 'jpg', 70807, 1, 1701229598, 1701229598, 1711857922);
INSERT INTO `la_album` VALUES (5, 1, 1, 0, 10, 'p5.jpg', 'image/20231129/71dbc9ed-c5d8-4ea0-a939-64078455c151.jpg', 'jpg', 159423, 1, 1701229598, 1701229598, 1711857922);
INSERT INTO `la_album` VALUES (6, 1, 1, 0, 10, '9012578.jpg', 'image/20231129/42ea84c8-72dc-4881-bfe6-532e744cc9f1.jpg', 'jpg', 211474, 1, 1701229598, 1701229598, 1711857922);
INSERT INTO `la_album` VALUES (7, 1, 1, 0, 10, 'by_20220424095208515.jpg', 'image/20231129/b2c8e7f8-9c9a-4ac7-93a8-9674e9ed7671.jpg', 'jpg', 333232, 1, 1701229598, 1701229598, 1711857922);
INSERT INTO `la_album` VALUES (8, 1, 1, 0, 10, 'by_20220424095206787.jpg', 'image/20231129/a35e958e-1c9a-4a71-a8cc-0c0e30913a76.jpg', 'jpg', 440782, 1, 1701229598, 1701229598, 1711857922);
INSERT INTO `la_album` VALUES (9, 1, 1, 0, 10, 'by_20220424095209549.jpg', 'image/20231129/5f928a7b-f0a0-4dd3-8a07-ddcd9816a38c.jpg', 'jpg', 328665, 1, 1701229598, 1701229598, 1711857922);
INSERT INTO `la_album` VALUES (10, 3, 1, 0, 10, 'by_20220424095206787.jpg', 'image/20231129/62f891f2-9c9b-4968-a948-466f512fbb9d.jpg', 'jpg', 440782, 1, 1701229683, 1701229683, 1711857922);
INSERT INTO `la_album` VALUES (11, 3, 1, 0, 10, '9012706.jpg', 'image/20231129/cac637bd-3311-4abd-9736-d1ad044e3bcf.jpg', 'jpg', 330512, 1, 1701231388, 1701231388, 1711857922);
INSERT INTO `la_album` VALUES (12, 1, 1, 0, 10, 'by_20231127160358248.jpg', 'image/20231129/e8fd4a9c-6e8b-4e79-80f4-ff8439086463.jpg', 'jpg', 69307, 1, 1701231470, 1701231470, 1711857922);
INSERT INTO `la_album` VALUES (13, 4, 1, 0, 10, '031_我的 (1).png', 'image/20231129/2651fd5e-df00-4d57-9a88-27a181f4473f.png', 'png', 4787, 1, 1701233191, 1701233191, 1711857918);
INSERT INTO `la_album` VALUES (14, 4, 1, 0, 10, '031_我的.png', 'image/20231129/b8132392-de92-4766-9f92-c565a708f916.png', 'png', 4908, 1, 1701233191, 1701233191, 1711857918);
INSERT INTO `la_album` VALUES (15, 4, 1, 0, 10, '031_购物车.png', 'image/20231129/85dfc002-05b2-4637-86f2-5ee46f61703b.png', 'png', 4455, 1, 1701233191, 1701233191, 1711857918);
INSERT INTO `la_album` VALUES (16, 4, 1, 0, 10, '031_购物车 (1).png', 'image/20231129/3709a6dc-2a4a-410e-897a-06dd0d46f57a.png', 'png', 4368, 1, 1701233191, 1701233191, 1711857918);
INSERT INTO `la_album` VALUES (17, 4, 1, 0, 10, '031_订单.png', 'image/20231129/37e400c6-4e7b-4b58-941b-97aa7b77bb12.png', 'png', 4042, 1, 1701233191, 1701233191, 1711857918);
INSERT INTO `la_album` VALUES (18, 4, 1, 0, 10, '031_订单 (1).png', 'image/20231129/3610a8f3-9f38-49a4-815c-f96bb1d1fb93.png', 'png', 3951, 1, 1701233191, 1701233191, 1711857918);
INSERT INTO `la_album` VALUES (19, 4, 1, 0, 10, '031_我的主页.png', 'image/20231129/941c856a-74e1-401d-9b37-8a74e1407785.png', 'png', 3934, 1, 1701233191, 1701233191, 1711857918);
INSERT INTO `la_album` VALUES (20, 4, 1, 0, 10, '031_我的主页 (1).png', 'image/20231129/5751c228-47b0-4b91-9042-0d773620de06.png', 'png', 3824, 1, 1701233191, 1701233191, 1711857918);
INSERT INTO `la_album` VALUES (21, 5, 1, 0, 10, 'c9dc4ff46dcf6fc9a2f74bac26f13769.jpg', 'image/20231129/8e1a27fe-ace5-42a4-9a08-1293c8526145.jpg', 'jpg', 107843, 1, 1701234372, 1701234372, 1711857718);
INSERT INTO `la_album` VALUES (22, 5, 1, 0, 10, '4c3913e3f37eeeea5470cbec71bb1784.jpg', 'image/20231129/302de89c-1b8c-4c8e-9390-72f5c91c4c36.jpg', 'jpg', 165881, 1, 1701234372, 1701234372, 1711857720);
INSERT INTO `la_album` VALUES (23, 5, 1, 0, 10, '6381425e30e01c66b7661fa1c27b9e9e.jpeg', 'image/20231129/d3e39172-3fbf-4f9e-8356-a90a7ea1de3b.jpeg', 'jpeg', 69520, 1, 1701234372, 1701234372, 1711857722);
INSERT INTO `la_album` VALUES (24, 6, 1, 0, 10, '031_银行卡.png', 'image/20231129/e8de80e1-bae2-4f33-b978-321dad2d279e.png', 'png', 3419, 1, 1701234665, 1701234665, 1711857918);
INSERT INTO `la_album` VALUES (25, 6, 1, 0, 10, '031_设置.png', 'image/20231129/f4ff63a9-a1f5-45d6-88a6-a1d3e2862f4c.png', 'png', 5104, 1, 1701234665, 1701234665, 1711857918);
INSERT INTO `la_album` VALUES (26, 6, 1, 0, 10, '031_联系客服.png', 'image/20231129/f899147b-afe0-4ca9-be71-d280de9d1287.png', 'png', 4579, 1, 1701234665, 1701234665, 1711857918);
INSERT INTO `la_album` VALUES (27, 6, 1, 0, 10, '031_喜欢.png', 'image/20231129/c0c0e05b-1d0d-4b37-9551-0e2b0d27be50.png', 'png', 4964, 1, 1701234665, 1701234665, 1711857918);
INSERT INTO `la_album` VALUES (28, 0, 1, 0, 10, '031_疑问.png', 'image/20231201/07bc4c93-b363-4b5d-bcf8-a7ac64aed339.png', 'png', 7188, 1, 1701425695, 1701425695, 1711857918);
INSERT INTO `la_album` VALUES (29, 0, 1, 0, 10, '031_收藏.png', 'image/20231201/0e33d4f0-f9ac-431b-babb-787ae466eeed.png', 'png', 5097, 1, 1701425739, 1701425739, 1711857918);
INSERT INTO `la_album` VALUES (30, 0, 1, 0, 10, '031_消息.png', 'image/20231201/2fdbfffd-3b9e-4394-8ea5-249b04c5de90.png', 'png', 3805, 1, 1701425739, 1701425739, 1711857918);
INSERT INTO `la_album` VALUES (31, 0, 1, 0, 10, '031_购物.png', 'image/20231201/bf135182-88ed-412d-a794-5328e3c177c2.png', 'png', 4594, 1, 1701425868, 1701425868, 1711857918);
INSERT INTO `la_album` VALUES (32, 0, 1, 0, 10, '031_全部功能.png', 'image/20231201/40c92d84-af7d-46cd-8f39-8d9841398112.png', 'png', 7200, 1, 1701425868, 1701425868, 1711857918);
INSERT INTO `la_album` VALUES (33, 0, 1, 0, 10, '031_留言 (1).png', 'image/20240130/a97b9487-3d69-4f39-b36d-3a18a71170f1.png', 'png', 4848, 1, 1706580646, 1706580646, 1706580681);
INSERT INTO `la_album` VALUES (34, 4, 1, 0, 10, '031_留言.png', 'image/20240130/3d172ddd-694e-409f-bcd3-1e962c42f3b7.png', 'png', 4500, 1, 1706580694, 1706580694, 1711857918);
INSERT INTO `la_album` VALUES (35, 4, 1, 0, 10, '031_留言 (1).png', 'image/20240130/2ee402e1-34d4-4a3e-8686-52d5f6b6ed6b.png', 'png', 4848, 1, 1706580698, 1706580698, 1711857918);
INSERT INTO `la_album` VALUES (36, 6, 1, 0, 10, '031_地址簿 (1).png', 'image/20240130/1a5ea583-e82e-4959-b00a-fc5d66d1bba4.png', 'png', 5486, 1, 1706586351, 1706586351, 1711857918);
INSERT INTO `la_album` VALUES (37, 5, 1, 0, 10, 'f95d11fa1c42b394cde99cc87e8a6287.jpeg', 'image/20240331/cc478a0f-9284-4185-80c5-a633a07077d9.jpeg', 'jpeg', 157027, 1, 1711857957, 1711857957, 1713182403);
INSERT INTO `la_album` VALUES (38, 5, 1, 0, 10, '1ce3b4c6b9c06e0f1b6d9064918908fc.png', 'image/20240331/0b2c3758-c72f-4fbc-a7de-f532928b2f30.png', 'png', 1534143, 1, 1711857957, 1711857957, 1713182401);
INSERT INTO `la_album` VALUES (39, 5, 1, 0, 10, '56c41f07aedcfa8284118cd3a2d85ec8.jpeg', 'image/20240331/aabf4b32-a6cb-4678-9f62-9f80057f808f.jpeg', 'jpeg', 176652, 1, 1711857976, 1711857976, 1713182399);
INSERT INTO `la_album` VALUES (40, 5, 1, 0, 10, '4c71aac0c45c55f679c854002a684a76.jpg', 'image/20240331/111644eb-d87e-4c60-8432-6df93181e544.jpg', 'jpg', 204997, 1, 1711857984, 1711857984, 1713182398);
INSERT INTO `la_album` VALUES (41, 4, 1, 0, 10, '3.1订单.png', 'image/20240331/21ea197b-3df1-42d3-8c07-939ad62df82f.png', 'png', 3970, 0, 1711872904, 1711872904, 0);
INSERT INTO `la_album` VALUES (42, 4, 1, 0, 10, '3.1订单 (1).png', 'image/20240331/819394bc-a90c-4630-a2d9-2e523c6019fd.png', 'png', 4093, 0, 1711872904, 1711872904, 0);
INSERT INTO `la_album` VALUES (43, 4, 1, 0, 10, '3.1我的-选中.png', 'image/20240331/d22a72ad-3e52-475f-9ca2-02ba63d45b34.png', 'png', 3387, 0, 1711872904, 1711872904, 0);
INSERT INTO `la_album` VALUES (44, 4, 1, 0, 10, '3.1 评论.png', 'image/20240331/177aa560-5538-41d8-968e-66edd10365b4.png', 'png', 3918, 0, 1711872904, 1711872904, 0);
INSERT INTO `la_album` VALUES (45, 4, 1, 0, 10, '3.1我的.png', 'image/20240331/f8c2f34a-ee63-47a4-827a-5c4abd87c7ee.png', 'png', 3963, 0, 1711872904, 1711872904, 0);
INSERT INTO `la_album` VALUES (46, 4, 1, 0, 10, '3.1 评论 (1).png', 'image/20240331/36da0a87-f2d6-4530-968a-f2a39764f6d5.png', 'png', 3751, 0, 1711872904, 1711872904, 0);
INSERT INTO `la_album` VALUES (47, 4, 1, 0, 10, '3.1购物车-选中.png', 'image/20240331/79d8ad7b-bdfa-4dec-be40-47f9caafb417.png', 'png', 3924, 0, 1711872904, 1711872904, 0);
INSERT INTO `la_album` VALUES (48, 4, 1, 0, 10, '3.1首页.png', 'image/20240331/6c1b1aa2-9cf5-4eb1-94ce-98a8972d8903.png', 'png', 3550, 0, 1711872904, 1711872904, 0);
INSERT INTO `la_album` VALUES (49, 4, 1, 0, 10, '3.1购物车.png', 'image/20240331/3d4d21f9-01a1-4117-9cdd-9692ab0b4eae.png', 'png', 4145, 0, 1711872904, 1711872904, 0);
INSERT INTO `la_album` VALUES (50, 4, 1, 0, 10, '3.1首页-选中.png', 'image/20240331/0decbc48-f3e5-4aea-923b-ec080f575af7.png', 'png', 2957, 0, 1711872904, 1711872904, 0);
INSERT INTO `la_album` VALUES (51, 6, 1, 0, 10, '3.1定位.png', 'image/20240331/86a241f0-4c07-459d-b7ac-ba330e504484.png', 'png', 4232, 0, 1711873152, 1711873152, 0);
INSERT INTO `la_album` VALUES (52, 6, 1, 0, 10, '设置.png', 'image/20240331/f2a54b31-7373-49d2-a31b-db4d7ce68bd9.png', 'png', 5031, 0, 1711873152, 1711873152, 0);
INSERT INTO `la_album` VALUES (53, 6, 1, 0, 10, '3.1收藏-选中.png', 'image/20240331/d2dc9f40-76c7-4699-b556-d0c849471c88.png', 'png', 3292, 1, 1711873152, 1711873152, 1711886734);
INSERT INTO `la_album` VALUES (54, 6, 1, 0, 10, '3.1-客服 (1).png', 'image/20240331/044b8478-121a-45ef-a8f9-66d02160ee3b.png', 'png', 3367, 0, 1711873152, 1711873152, 0);
INSERT INTO `la_album` VALUES (55, 6, 1, 0, 10, '3.1-提示.png', 'image/20240331/61e77f6c-c85d-4a73-8c8e-debf6bb3c9db.png', 'png', 4235, 0, 1711873152, 1711873152, 0);
INSERT INTO `la_album` VALUES (56, 0, 1, 0, 10, '3.1 全部商品.png', 'image/20240331/a368f17d-3edc-4174-b740-6efd43b43834.png', 'png', 3460, 0, 1711873197, 1711873197, 0);
INSERT INTO `la_album` VALUES (57, 0, 1, 0, 10, '3.1列表.png', 'image/20240331/ba0c2055-47fa-4c2e-ab1e-935e74f176a9.png', 'png', 2375, 0, 1711873197, 1711873197, 0);
INSERT INTO `la_album` VALUES (58, 0, 1, 0, 10, '3.1类目.png', 'image/20240331/2c9e1b89-e901-42d3-800b-ba0003a613a4.png', 'png', 3004, 0, 1711873219, 1711873219, 0);
INSERT INTO `la_album` VALUES (59, 7, 1, 0, 10, '2656f6b3-ff6a-4b38-aa2c-33d8066fd863.jpg', 'image/20240331/f45f2a33-855a-4fd5-ab69-e1ac4e4c7bda.jpg', 'jpg', 267617, 1, 1711873483, 1711873483, 1713065944);
INSERT INTO `la_album` VALUES (60, 3, 1, 0, 10, 'Xw2ujNZi0BlCIQzkZXmuBw.jpg', 'image/20240331/c21afdd3-ae40-47e1-a965-d0e2028d4e47.jpg', 'jpg', 83871, 1, 1711874592, 1711874592, 1713181898);
INSERT INTO `la_album` VALUES (61, 3, 1, 0, 10, 'fjN7PBvp4mQ5rnm1BJwkaw.jpg', 'image/20240331/8e6acdcd-3132-43e4-bba2-b04e3da43e07.jpg', 'jpg', 81521, 1, 1711874926, 1711874926, 1713181894);
INSERT INTO `la_album` VALUES (62, 6, 1, 0, 10, 'logo.png', 'image/20240331/c5793a19-f079-4ff6-9cf3-25f48fd8732a.png', 'png', 166516, 1, 1711875566, 1711875566, 1713065791);
INSERT INTO `la_album` VALUES (63, 0, 1, 0, 10, '收藏.png', 'image/20240331/da33d327-dbb7-4263-9bc7-63421b33649f.png', 'png', 4003, 1, 1711886708, 1711886708, 1711886730);
INSERT INTO `la_album` VALUES (64, 0, 1, 0, 10, '3.1收藏.png', 'image/20240331/39045b65-6401-4574-a5d3-5f1afb2a65b5.png', 'png', 4050, 0, 1711886737, 1711886737, 0);
INSERT INTO `la_album` VALUES (65, 0, 1, 0, 10, 'ca8aac1328089d4ca268dbb9586bd68b.jpg', 'image/20240414/fd3115b3-1765-4516-8c2f-7999079a4d34.jpg', 'jpg', 14950, 0, 1713065873, 1713065873, 0);
INSERT INTO `la_album` VALUES (66, 0, 1, 0, 10, '6dd9668c7f5a1a3156577330670461ff.jpg', 'image/20240414/18857c25-9b86-434f-bf9d-54ec8870c691.jpg', 'jpg', 46157, 0, 1713065950, 1713065950, 0);
INSERT INTO `la_album` VALUES (67, 3, 1, 0, 10, 'B-BiBzaNkIeDRSi5DAaBfQ.jpg', 'image/20240415/5f56ae12-f8d7-4980-94b3-3c29b17a1989.jpg', 'jpg', 122949, 0, 1713181907, 1713181907, 0);
INSERT INTO `la_album` VALUES (68, 3, 1, 0, 10, 'YKuTnPShhnLrsA_KMwIM3A.jpg', 'image/20240415/2ec06d29-3a5c-4c48-8723-6450bac923cc.jpg', 'jpg', 269297, 0, 1713182121, 1713182121, 0);
INSERT INTO `la_album` VALUES (69, 5, 1, 0, 10, 'dd14283f098b30e6d5ff3d3f26addfca.jpeg', 'image/20240415/50aa8f3e-33d2-41ef-9070-2fe0a3f0711c.jpeg', 'jpeg', 283881, 0, 1713182407, 1713182407, 0);
INSERT INTO `la_album` VALUES (70, 5, 1, 0, 10, '427890c8b15a88b3f013fb2c700f7fa8.jpeg', 'image/20240415/66f2ca35-a5d3-4916-917d-fd75f5f6da14.jpeg', 'jpeg', 262463, 0, 1713182410, 1713182410, 0);
INSERT INTO `la_album` VALUES (71, 5, 1, 0, 10, '8876e6524849d593fae9254fb03d874a.jpeg', 'image/20240415/5a172fbd-d204-4e84-ae63-31b9e0adc22f.jpeg', 'jpeg', 15793, 0, 1713182413, 1713182413, 0);
INSERT INTO `la_album` VALUES (72, 5, 1, 0, 10, '1a9933b1ba8b75c67a00032776383880.jpeg', 'image/20240415/ff25f47b-3adb-4f30-8a16-425de826b6e5.jpeg', 'jpeg', 19800, 0, 1713182443, 1713182443, 0);
INSERT INTO `la_album` VALUES (73, 7, 1, 0, 10, '661cedbd8e9f097dd057069c_1024.jpg', 'image/20240415/c04e5b2f-ee1c-4263-898a-4fa1f10981ff.jpg', 'jpg', 29158, 0, 1713182573, 1713182573, 0);
INSERT INTO `la_album` VALUES (74, 7, 1, 0, 10, 'd009b3de9c82d15855808f78302265d5bd3e42ab.jpg', 'image/20240415/74e65f53-49ee-4a37-ab3b-a5dc18cf8dd9.jpg', 'jpg', 21632, 0, 1713182670, 1713182670, 0);
INSERT INTO `la_album` VALUES (75, 7, 1, 0, 10, 'b4e3afd1216f4844a333dce621aaa489.jpg', 'image/20240415/b5318340-a044-422d-a691-48b2f68a2984.jpg', 'jpg', 35620, 0, 1713182727, 1713182727, 0);

-- ----------------------------
-- Table structure for la_album_cate
-- ----------------------------
DROP TABLE IF EXISTS `la_album_cate`;
CREATE TABLE `la_album_cate`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `pid` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '父级ID',
  `type` tinyint UNSIGNED NOT NULL DEFAULT 10 COMMENT '类型: [10=图片, 20=视频]',
  `name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '分类名称',
  `is_delete` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否删除: [0=否, 1=是]',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `delete_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '相册分类表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_album_cate
-- ----------------------------
INSERT INTO `la_album_cate` VALUES (1, 0, 10, '鲜花详情', 1, 1701229586, 1701229586, 1711857926);
INSERT INTO `la_album_cate` VALUES (2, 0, 10, '鲜花图片', 1, 1701229649, 1701229649, 1701229668);
INSERT INTO `la_album_cate` VALUES (3, 0, 10, '商品图片', 0, 1701229673, 1711857943, 0);
INSERT INTO `la_album_cate` VALUES (4, 0, 10, '底部导航图标', 0, 1701233185, 1701233185, 0);
INSERT INTO `la_album_cate` VALUES (5, 0, 10, '轮播图', 0, 1701234358, 1701234358, 0);
INSERT INTO `la_album_cate` VALUES (6, 0, 10, '图标', 0, 1701234659, 1701234659, 0);
INSERT INTO `la_album_cate` VALUES (7, 0, 10, '文章', 0, 1711873464, 1711873472, 0);

-- ----------------------------
-- Table structure for la_article
-- ----------------------------
DROP TABLE IF EXISTS `la_article`;
CREATE TABLE `la_article`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `cid` int UNSIGNED NOT NULL COMMENT '分类',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '标题',
  `intro` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '简介',
  `summary` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '摘要',
  `image` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '封面',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '内容',
  `author` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '作者',
  `visit` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '浏览',
  `sort` int UNSIGNED NOT NULL DEFAULT 50 COMMENT '排序',
  `is_show` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否显示: 0=否, 1=是',
  `is_delete` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否删除: 0=否, 1=是',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `delete_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `cid_idx`(`cid` ASC) USING BTREE COMMENT '分类索引'
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '文章资讯表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_article
-- ----------------------------
INSERT INTO `la_article` VALUES (1, 1, 'TCL全新系列手机和平板亮相CES 2024, “未来纸”（NXTPAPER）技术进入3.0时代 ', '##好物推荐🔥', '2024年1月8日，全球领先的智慧科技品牌商TCL在国际消费类电子产品展览会（CES）上宣布推出升级的“未来纸”（NXTPAPER）3.0 护眼显示技术，为用户提供更健康的视觉体验。此外，搭载\"未来纸\"技术的TCL全新的平板电脑产品组合、TCL 50系列智能手机也在展会上亮相，进一步丰富了TCL 智能设备生态阵容，彰显出TCL\"让科技更加人性化\"的长期愿景。', 'image/20240415/b5318340-a044-422d-a691-48b2f68a2984.jpg', '<p><br></p><p style=\"text-align: left;\">TCL通讯CEO 张欣先生表示，\"在数字时代，技术已经融入用户日常生活的方式。在TCL，我们始终保持创新驱动力，通过对于用户的深刻洞察，提出\"未来纸\"（NXTPAPER）解决方案，提供真正能赋能大众的智慧健康生活方式。放眼未来，我们将继续洞察消费者需求，持续推进在5G普及化、科技人性化的思想领导力和长期愿景，用科技‘智\'敬健康生活。\"</p><p style=\"text-align: left;\">“未来纸”（NXTPAPER）3.0技术 – 让技术更人性化，提升用户数字视觉体验</p><p style=\"text-align: left;\">TCL认为，科技的创新不是性能的盲目叠加，而是使用技术为用户带来更加人性化的体验。基于这一理念，TCL深入研究了用户长时间使用设备时眼部疲劳的问题，并不断钻研开发护眼技术，为用户视力健康保驾护航。</p><p style=\"text-align: left;\">自2021年推出\"未来纸\"（NXTPAPER）技术以来，TCL已经在手机、平板、笔电等设备上实现了硬件级低蓝光和舒适无反射的体验，视觉体验成功结合电子阅读器的舒适和手机屏幕的流畅度，\"未来纸\"产品广受媒体和用户认可。2023年8月海外发布的TCL 40 NXTPAPER系列，首次将这一独有的护眼科技运用到手机屏幕上。正是凭借对消费者习惯的洞察和技术创新赋能智慧生活，TCL 40 NXTPAPER在手机这一品类上实现了全时刻舒适护眼，产品荣获由CES主办方颁发的CES 2024移动设备品类创新奖（The CES 2024 Innovation Award for Mobile Devices）。</p><p style=\"text-align: left;\"><img src=\"https://q7.itc.cn/q_70/images03/20240110/b5aaaf91e0b342b499d6ed8f0f3cad1b.jpeg\" alt=\"\" data-href=\"\" style=\"height: auto;\"></p><p style=\"text-align: left;\">TCL 40 NXTPAPER荣获CES 2024创新奖</p><p style=\"text-align: left;\">此次\"未来纸\" 3.0技术的发布，将这一开创性技术推向了一个全新的高度，标志着TCL护眼显示技术再一次升级。通过一系列软硬件的功能的优化，实现了数字视觉舒适体验的进一步飞跃。这一革新性技术以人为中心，不仅仅是一次性能的提升，更是科技人性化的典范。</p><p style=\"text-align: left;\">在硬件方面，\"未来纸\" 3.0技术新增了圆偏振光屏幕（CPL），模拟自然光的传播路径\"发射-反射-折射\"，打造一种在接近自然光下阅读书籍的体验，并进一步增强了屏幕的纸质观感，为用户的眼睛带来轻松舒适体验。</p><p style=\"text-align: left;\">此外，\"未来纸\" 3.0还整合了DC调光技术，能够实现在任何场景下屏幕均无闪烁，减轻眼睛疲劳。同时，更新的RGB传感器可以自适应色温，使NXTPAPER显示屏能够根据时间和环境光线的变化而自动调整最适合眼部舒适度的色温，让用户随时随地都能够享受沉浸式阅读。</p><p style=\"text-align: left;\">在软件方面，TCL 增加了一系列健康护眼功能。\"未来纸\" 3.0 根据专家对用眼健康的相关研究建议，设计了屏幕使用时间提醒功能，鼓励消费者养成更健康的用眼习惯。</p><p style=\"text-align: left;\">NXTPAPER平板电脑 – 重新定义视觉舒适度</p><p style=\"text-align: left;\">多年来，TCL不断推出具有创新设计和领先技术的平板电脑，满足用户对更高质量移动办公和日常娱乐的多种需求。此次发布的TCL NXTPAPER 14 Pro和TCL TAB 10 NXTPAPER 5G平板电脑，完美融合了数字视觉舒适性和设计感。每一款设备都代表着TCL专注于整合创新技术、以用户的体验和健康为中心的设计理念。</p><p style=\"text-align: left;\"><img src=\"https://q5.itc.cn/q_70/images03/20240110/1dc048555fb845d7b13f3ec52a11e9c5.jpeg\" alt=\"\" data-href=\"\" style=\"height: auto;\"></p><p style=\"text-align: left;\">TCL NXTPAPER 14 Pro</p><p style=\"text-align: left;\">作为此次发布的拳头产品，TCL NXTPAPER 14 Pro平板电脑搭载了14寸大尺寸高清2.8K“未来纸”3.0显示屏，在配备包括圆偏振光技术和DC调光技术的同时，实现120Hz高刷，营造全时流畅高清纸质阅读的视觉舒适感，为用户带来护眼且沉浸式的观看体验。性能方面，天玑8020主控平台和12GB RAM+512GB ROM带来高效处理速度，可轻松应对多任务处理、高清视频播放等场景。平板配备12000毫安时超大电池和33W快充，但仍保持超轻设计，用户可以畅享全天无忧使用。同时，作为首款搭载NXTPAPER模式的平板，它配备独特切换按钮，用户可一键轻松切换不同的显示模式，包括原彩、更低饱和度的彩墨模式或适合阅读的单色黑墨模式，首次将电子阅读器的舒适和平板电脑的流畅度结合，提供多样且便捷体验。</p><p style=\"text-align: left;\"><img src=\"https://q8.itc.cn/q_70/images03/20240110/8f16a5866447405b9efc1491d2b0d1e7.jpeg\" alt=\"\" data-href=\"\" style=\"height: auto;\"></p><p style=\"text-align: left;\">TCL TAB 10 NXTPAPER 5G</p><p style=\"text-align: left;\">TCL TAB 10 NXTPAPER 5G将高速互联网与\"未来纸\" 3.0技术相结合，提供安全、高速、可靠的上网体验，一个设备便能满足多种适用场景。用户外出时不必额外携带电子阅读器等多种设备，便可随时在高清舒适的\"未来纸\"屏幕上使用阅读、影音、娱乐和社交等多种功能，不论是聊天、看电影、还是浏览新闻，TAB 10 NXTPAPER 5G都能提供流畅且舒适的视觉效果和绝佳体验。最新的\"未来纸\"3.0技术还能进一步减轻眼部疲劳，让用户感受到技术对健康生活的赋能。</p><p style=\"text-align: left;\">TCL 50系列智能手机 – 全新升级体验，带来更多选择</p><p style=\"text-align: left;\">作为TCL第五代智能手机，全新的TCL 50系列阵容强大，共包括七款独特的产品。该系列产品为用户提供了从经济实惠的5G机型到NXTPAPER智能手机的多种选择，每款均配备了双扬声器，让用户不受网络环境、时间地点的限制，随时享受舒适且沉浸的视听盛宴。</p><p style=\"text-align: left;\">TCL 50 Series</p><p style=\"text-align: left;\">其中，有五款机型主要面向北美市场，计划于上半年在北美上市：TCL 50 XL NXTPAPER 5G, TCL 50 XE NXTPAPER 5G, TCL 50 XE 5G、TCL 50 XL 5G和TCL 50 LE。</p><p style=\"text-align: left;\">TCL 50 XL NXTPAPER 5G和TCL 50 XE NXTPAPER 5G是首批进入美国市场的两款NXTPAPER智能手机，均搭载TCL NXTPAPER显示屏与双扬声器的组合，观看效果清晰细腻，视听体验自然舒适。</p><p style=\"text-align: left;\">TCL 50 XE 5G以6.6英寸HD+ 90Hz显示屏和双扬声器脱颖而出，带来丰富的音频体验。包括一颗5000万像素主摄镜头的三摄系统能捕捉清晰、高质量的照片。同时，该款手机配备4GB RAM，且可拓展至8GB，为用户提供流畅用机体验。其搭载NXTURBO技术，进一步优化系统运行速度，并配有5010mAh电池，可供用户长时间流畅使用。</p><p style=\"text-align: left;\">TCL 50 XL 5G配备6.8英寸FHD+ 120Hz更大屏幕，将观看体验提升到全新的高度。同时，该机型搭载拥有DTS音效的双扬声器、三摄后置摄像头以及可扩展至8GB的RAM，集流畅、沉浸、便捷体验于一身。</p><p style=\"text-align: left;\">TCL 50 LE则是TCL 50系列中一款小巧而强大的新成员，拥有6.6英寸的HD+ 90Hz显示屏和双扬声器。它配备1300万像素的混合摄像头和NXTURBO技术，性能流畅，另含4000mAh电池，4GB的RAM和64GB的ROM，适合经常外出的用户人群。</p><p style=\"text-align: left;\">关于价格和具体上市时间，TCL预计会于今年二月在巴塞罗那公布更多详细信息。</p><p style=\"text-align: left;\">关于TCL通讯</p><p style=\"text-align: left;\">TCL通讯专注于智能手机、平板电脑和连接设备的研究、开发和制造。TCL通讯以为所有人提供5G为使命，通过行业领先的技术和解决方案帮助其客户在生活中\"激发伟大\"。TCL通讯是TCL电子的全资子公司。</p>', 'TCL@CES', 10, 0, 1, 0, 1711883090, 1713182748, 0);
INSERT INTO `la_article` VALUES (2, 1, '苹果安卓平板大乱斗！2024年“AI平板”要火了？', '', '大模型打开AI新世界，Vision Pro引领空间计算，智能电车超越油车，拼多多“新王”已立，智能手机狂卷创新，新硬件层出不穷，鸿蒙系统加速壮大，AI芯片驱动万物……2023年，科技产业发生了太多重大事件。', 'image/20240415/74e65f53-49ee-4a37-ab3b-a5dc18cf8dd9.jpg', '<p style=\"text-align: justify;\"><br></p><p style=\"text-align: justify;\"><br></p><p>作为专注“硬”科技的新媒体，雷科技以及旗下账号持续观察科技行业、追踪产业趋势、解析前沿技术、体验创新产品，给读者提供有价值的内容。开年，我们推出“雷科技·年度”专题，其中“2024瞭望台”系列将结合我们的洞察，对2024年的科技产业的行业、技术、公司与产品进行前瞻展望，一起窥探潮水的方向。欢迎订阅关注。</p><p><br></p><p>2023年，是安卓平板全面复兴的一年，各大品牌都推出了新品，完成了从入门到中高端产品的全面覆盖。不过，2023年平板市场，作为平板电脑缔造者的苹果却让人意外地缺位了一整年，没有发布任何一款新品。</p><p><br></p><p>2024年，一月份基本没有平板产品发布，但不少新品已有爆料消息释放。各大厂商都在摩拳擦掌，准备在2024年的平板市场上大展拳脚。</p><p><br></p><h2>iPad Pro领衔，一堆重磅平板在路上</h2><p><br></p><p><strong>1、苹果：iPad进一步高端化，定价创纪录</strong></p><p><br></p><p>2023年年底，彭博记者、知名苹果爆料人Mark Gurman表示，苹果将于2024年对iPad产品线做出重要调整。未来一年，苹果带来多款平板新品。</p><p><br></p><p>其中，OLED版iPad Pro可能是最让人期待的苹果平板，它将搭载显示效果更好、功耗更低、成本更高的OLED面板，起售价也将逼近万元，再次刷新iPad的定价。<strong>据韩媒The Elec报道，OLED版iPad Pro上的OLED面板已进入生产阶段，对应的iPad将于4月发布。新款iPad Pro很可能会是苹果2024年的开胃大菜。</strong></p><p><br></p><p>同时，下一代iPad Air的相关信息也被放出。91Mobiles报道称，新款iPad Air将会有12.9英寸版本，这是该系列首次采用12.9英寸大屏。外观设计方面，从渲染图来看，新iPad Air的变化不是特别大，采用四边等宽全面屏设计，背部摄像头增加了闪光灯。<strong>按照小雷的猜测，iPad Pro配备OLED屏幕进一步上探更高端定位后，iPad Air则要承接它留下来的位置，因此它有可能配备高刷LCD屏幕。</strong></p><p><img src=\"https://pics2.baidu.com/feed/d833c895d143ad4b58a45ec7382a26a2a50f06e0.jpeg@f_auto?token=e8fc1e1939654a694d4cacef70770d71\" alt=\"\" data-href=\"\" style=\"width: 699.734px;\"/></p><p><br></p><p>（图源：91Mobiles）</p><p><br></p><p>至于许久未更新的iPad mini系列，X平台科技博主Tech_Reve曾透露，iPad mini 7将升级芯片，但屏幕不会有太大变化，不会上高刷。iPad mini 7还没有曝光出确切的上市时间，比较可能的两个时间节点一个是三四月的春季发布会或六月份的WWDC。</p><p><br></p><p><strong>目前来看，iPad 2024年的主要动向是多款新品发布，同时上探更加高端的市场。</strong></p><p><br></p><p><strong>2、小米：高端新品将至，能和小米SU7汽车联动？</strong></p><p><br></p><p>近日，@数码闲聊站曝光了一款安卓平板的参数：12.45英寸144Hz LCD屏幕、骁龙8 Gen 2芯片、120W快充。更早些时候，一款型号为“24018RPACC”的小米平板电脑出现在了国家质量认证网站上，暴露出它的最高充电功率为120W。现在看来，它们是同一款产品。</p><p><img src=\"https://pics3.baidu.com/feed/d50735fae6cd7b8965a1b3b9be0c3eaad8330ef5.jpeg@f_auto?token=805df71d37dffdc1589cee4226a74507\" alt=\"\" data-href=\"\" style=\"width: 699.734px;\"/></p><p><br></p><p>（图源：微博）</p><p><br></p><p><strong>从芯片和快充参数来看，这款小米平板基本可以确定是高端产品，大概率是下一代新品小米平板7 Pro。</strong>2023年，小米平板6系列共推出了小米平板6、小米平板6 Pro、小米平板6 Max三款机型。如无意外的话，小米平板7系列应该也有至少三款机型。</p><p><img src=\"https://pics5.baidu.com/feed/203fb80e7bec54e73b526b2e0a10e75d4fc26a7d.jpeg@f_auto?token=83cead0df1cef9b922f20bbc83fbe72d\" alt=\"\" data-href=\"\" style=\"width: 699.734px;\"/></p><p><br></p><p>（图源：雷科技摄制）</p><p><br></p><p><strong>另外，@数码闲聊站还曾透露，小米平板还会有骁龙8 Gen 3机型，这应该是小米首次在平板上用最旗舰的芯片。</strong>这样来看，这款新品估计会突破现有产品的定位，上探更高端市场。而且，小米平板未来大概率可以和小米汽车联动，通过“妙享桌面”之类的功能，实现应用跨屏流转。</p><p><br></p><p><strong>3、vivo：吃上天玑9300，暗中酿大招</strong></p><p><br></p><p>目前，vivo Pad 3也有部分消息放出，@数码闲聊站表示它会采用天玑9300芯片、13英寸3K屏幕、80W快充。考虑到联发科和vivo的紧密合作关系，这条爆料还是比较靠谱的。当然，vivo越过天玑9200，直接上天玑9300这款联发科的最新旗舰芯片，也是有冲高端的意图。</p><p><img src=\"https://pics1.baidu.com/feed/6a600c338744ebf8b0a422396bd1ab276159a791.jpeg@f_auto?token=dfd6a3c816f126ca5162472e6a23ed8f\" alt=\"\" data-href=\"\" style=\"width: 699.734px;\"/></p><p><br></p><p>（图源：IT之家）</p><p><br></p><p>现在，其他品牌的平板新品爆料还不多，但从去年的情况来看，大部分品牌都会持续更新平板产品线。华为、三星、OPPO等品牌都会有相应的新品发布。</p><p><br></p><h2>2024年的平板：性能追平手机，AI平板要来了？</h2><p><br></p><p>在总结2023年的平板市场时，小雷发现大屏化是去年整个行业的大趋势，很多厂商都推出了超大屏产品，平板屏幕尺寸直追笔记本。2024年平板的产品发展趋势，也已经初露端倪。</p><p><br></p><p><strong>1.性能追平旗舰机，用上最新款芯片。</strong></p><p><br></p><p>最近几年，国内头部品牌给高端平板配备的芯片通常是上一代旗舰芯片，和主流旗舰手机上用的芯片往往差一代。比如，去年发布的小米平板6 Pro、OPPO Pad 2，搭载的芯片分别为骁龙8+、天玑9000，它们都是2022年的旗舰芯片，和2023年主流的旗舰手机芯片骁龙8 Gen 2、天玑9200有代差。</p><p><br></p><p><strong>安卓品牌们做这样的决策并不难理解，一方面是平板的定价低于旗舰手机，用旧款芯片可以降低成本；另一方面是平板的使用场景相对手机更加简单和聚焦，对极限性能没有那么高的需求。</strong></p><p><br></p><p>但从小米、vivo新款平板的爆料来看，2024年会出现很多用最新款旗舰芯片的平板产品。对于这种做法，小雷认为比较合理的解释是，安卓品牌们想要上探更高端平板市场，同时试图在平板上打造出更多场景。</p><p><img src=\"https://pics4.baidu.com/feed/7e3e6709c93d70cffc6b57144cf4ad0dbba12bc8.jpeg@f_auto?token=9f5f4238522ac9a418f591c393701b00\" alt=\"\" data-href=\"\" style=\"width: 699.734px;\"/></p><p><br></p><p>（图源：联发科）</p><p><br></p><p>目前，大部分安卓平板主攻2000-3000元价位段，属于甜点级产品，距离苹果、华为占据的高端市场仍然很遥远。而随着它们逐渐在中端市场站稳了脚跟，自然就有意愿尝试占领利润更客观的高端市场。<strong>这样一来，在硬件配置上继续堆料，把芯片卷到和旗舰手机一致，就是必然会发生在平板产品上的事情。</strong></p><p><br></p><p><strong>2.不甘只做追剧神器，不断拓宽使用场景。</strong></p><p><br></p><p>平板电脑最初主要被用于玩儿“切水果”等游戏，这让其具备很强的娱乐设备基因，今天很多人的平板电脑的重要用途之一，依然是追剧观影。不过，后来平板不断丰富功能、提升性能和升级交互，逐渐延展出许多新的核心价值，比如成为专业人士的生产力工具；比如成为商店的商品展示工具；再比如成为孩子们的学习工具。</p><p><br></p><p><strong>2024年，安卓平板们还将继续拓宽场景。</strong>去年涌现的超大尺寸平板，厂商们宣传的卖点就是可以覆盖部分传统笔记本的场景，比如在平板上用Office办公、用会议软件远程开会。2024年，平板电脑将更加深入地围绕生产力场景去做升级迭代。</p><p><br></p><p><strong>还有一个值得期待的是IoT。</strong>小米、华为、vivo等安卓品牌近年猛发平板，主要原因并非其能带来多少营收和利润，而是为了补足自家硬件生态的缺口。<strong>现在几乎每一家手机厂商，旗下都有一整套的智能硬件产品线，涵盖了手机、PC、平板、穿戴、IoT等等，华为与小米甚至还拥有汽车生态，因此，平板和其他设备的协同互动，会是未来安卓平板的一大看点。</strong></p><p><br></p><p>前面我们已经说到，小米平板7 Pro将会具备和小米汽车协同的能力，而OPPO、vivo、荣耀等品牌的平板产品，也在大力发展平板的跨屏能力，进一步加速相关的硬件生态建设。</p><p><br></p><p><strong>3.AI新技术试验田，AI平板要来了？</strong></p><p><br></p><p>2023年，AI PC概念甚嚣尘上。为什么PC行业会如此重视大模型技术？因为今天PC的核心价值只具备“专业生产力工具”这一点，大模型可生成内容，在智能生成会议纪要，智能生成与处理Word、表格、PPT、脑图等文档上有巨大的应用潜力。简而言之，<strong>大模型的核心应用场景之一就是工作生产。</strong></p><p><br></p><p><strong>平板电脑今天也已具备生产力工具的属性，同时，在娱乐、教育、商业等场景下也有广泛应用，因此AI大模型与平板电脑的融合同样值得期待，“AI平板”势必会成为2024年的一大看点。</strong></p><p><br></p><p>小雷（ID：leitech）预测，2024年，平板和大模型等技术的结合会更加紧密。旗舰芯片对AI的能力做了大幅增强，无论是高通还是联发科，都在旗舰芯片中植入了算力强劲的NPU/APU，同时在底层技术上提供支持，可以直接带来本地生成式AI能力。安卓品牌们，可以借助这一力量，同时融入自己的AI研究成果，加入自家的服务，在旗舰平板上大规模试验大模型之类的技术，缔造AI平板这样的新品类。</p><p><img src=\"https://pics0.baidu.com/feed/5d6034a85edf8db1ddd7137fbb0ba159574e74e1.jpeg@f_auto?token=88a562bdb8eb67b3f94e79aec032848c\" alt=\"\" data-href=\"\" style=\"width: 699.734px;\"/></p><p><br></p><p>（图源：小米）</p><p><br></p><h2>写在最后</h2><p><br></p><p>手机、平板和PC是TOP消费电子类目。和手机、PC等品类一样，平板电脑同样面临着市场容量饱和、出货量下滑的困境。IDC公布的数据显示，2023年Q3，中国平板电脑市场出货705万台，同比下降3.4%。不过，好消息是平板销量跌幅在收窄，华为、小米这两家头部品牌还实现销量增长。</p><p><br></p><p><strong>可以预见的是，2024年的平板电脑市场将会变得更加卷，苹果会继续强化在超高端市场上的地位，带来产品力更强劲的新品；安卓品牌们则会不断上探更高端市场，在硬件上疯狂堆料，在系统上打通跨屏场景、强化生态竞争优势，同时会推进AI平板的普及。</strong></p><p><br></p><p>对于普通用户而言，2024年的平板产品类型将会更丰富、价位覆盖更全面、场景更多样，这也就意味着我们将会有更多的选择，能够买到更有竞争力的产品。过去曾一度沉寂、甚至被视作夕阳产品的平板电脑，有望迎来最好的发展时代。</p>', '一一', 23, 0, 1, 0, 1711868690, 1713182675, 0);
INSERT INTO `la_article` VALUES (3, 2, '三星一季度手机和平板产量超出目标 22% 高达 6450 万台', '三星一季度手机和平板产量超出目标 22% 高达 6450 万台', '【CNMO 科技消息】CNMO 从韩媒获悉，业内人士 15 日透露，三星一季度智能手机和平板电脑的生产总量为 6450 万部，比今年业务计划中最初设定的目标—— 5300 万台多了 1150 万台。据悉，这个数字不包括中国闻泰科技等公司生产的 ODM（原始设计制造商）机型数量。', 'image/20240415/c04e5b2f-ee1c-4263-898a-4fa1f10981ff.jpg', '<p style=\"text-align: start;\"><span style=\"color: rgb(59, 59, 59); background-color: rgb(255, 255, 255);\">具体来说，1 月份月产量为 2150 万台，2 月份为 2300 万台，3 月份为 2000 万台。1 月和 2 月产量分别比目标高 36% 和 28%，3 月产量超出目标 5%。整体来看，一季度总产量（6450 万台）比目标（5300 万台）高出 22%。</span></p><p style=\"text-align: start;\"><br></p><p style=\"text-align: start;\">韩媒分析称，三星一季度智能手机和平板电脑产量超出目标 22% 的原因似乎是，为了在下半年推出新的折叠手机屏之前确保稳定的库存。此外，加上旗舰手机 S24 系列引领的设备端 AI（人工智能）营销效应，印度等地区低价智能手机销量的扩大也促成了产量的增加。</p><p style=\"text-align: start;\">韩媒预测称，考虑到三星一季度智能手机和平板电脑产量超出原定目标 22%，如果二季度产量没有远低于预期，上半年整体产量有望超出预期。</p><p style=\"text-align: start;\"><img src=\"http://zkres1.myzaker.com/202404/661cedbd8e9f097dd057069d_1024.jpg\" alt=\"\" data-href=\"\" style=\"width: 820px;height: 228.233px;\"><span style=\"color: rgb(59, 59, 59); background-color: rgb(255, 255, 255);\">相关报道</span></p><p style=\"text-align: start;\"><br></p><p style=\"text-align: start;\">去年底，三星计划今年智能手机出货量总计达 2.53 亿台。这个数字不仅包括今年新产品的出货量，还包括去年发布的旧型号在今年的出货量。其中，5100 万台为 S 系列、折叠屏手机等旗舰机型，1.58 亿台为 A 系列等中端机型，4400 万台为 ODM 机型。</p>', '三星', 15, 0, 1, 0, 1711785890, 1713182604, 0);
INSERT INTO `la_article` VALUES (4, 2, '范德萨范德萨', '纷纷为', '二围观围观', 'image/20240503/878e4c02-e6d4-4146-b3bc-ffc6920f7c5e.jpg', '<p>好人就是大华股份然后</p>', '纷纷为', 2, 50, 1, 0, 1714732261, 1714732261, 0);
INSERT INTO `la_article` VALUES (5, 1, '个人', '范文芳', '二围观围观', 'image/20240503/2e2b218b-49e3-441a-a21f-c9e3de8c2f00.jpeg', '<p>歌声感动上天入海突然间就</p>', '反对法', 0, 50, 1, 0, 1714732649, 1714732649, 0);
INSERT INTO `la_article` VALUES (6, 2, '发射点发射点', '俄方微风', '三国时代', 'image/20240503/9ccc66c0-9fd3-4ddf-ba63-fc753333cb3d.jpg', '<p>为发射点发射点发发给施工</p>', '而乏味', 1, 50, 1, 0, 1714735130, 1714735130, 0);

-- ----------------------------
-- Table structure for la_article_category
-- ----------------------------
DROP TABLE IF EXISTS `la_article_category`;
CREATE TABLE `la_article_category`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '名称',
  `sort` smallint UNSIGNED NOT NULL DEFAULT 50 COMMENT '排序',
  `is_show` tinyint UNSIGNED NOT NULL DEFAULT 1 COMMENT '是否显示: 0=否, 1=是',
  `is_delete` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否删除: 0=否, 1=是',
  `create_time` int UNSIGNED NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NULL DEFAULT 0 COMMENT '更新时间',
  `delete_time` int UNSIGNED NULL DEFAULT 0 COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '文章分类表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_article_category
-- ----------------------------
INSERT INTO `la_article_category` VALUES (1, '社会热点', 0, 1, 0, 1663317280, 1711873366, 0);
INSERT INTO `la_article_category` VALUES (2, '科技前沿', 0, 1, 0, 1663321464, 1713182476, 0);

-- ----------------------------
-- Table structure for la_article_collect
-- ----------------------------
DROP TABLE IF EXISTS `la_article_collect`;
CREATE TABLE `la_article_collect`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户ID',
  `article_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '文章ID',
  `is_delete` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否删除',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `delete_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '文章收藏表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_article_collect
-- ----------------------------
INSERT INTO `la_article_collect` VALUES (1, 1, 3, 0, 1701531665, 1713524379, 0);

-- ----------------------------
-- Table structure for la_crontab
-- ----------------------------
DROP TABLE IF EXISTS `la_crontab`;
CREATE TABLE `la_crontab`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '任务名称',
  `types` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '任务分组',
  `command` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '任务命令',
  `rules` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '任务贵州',
  `remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '备注信息',
  `error` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '错误信息',
  `status` tinyint UNSIGNED NOT NULL DEFAULT 2 COMMENT '执行状态: 1=正在运行, 2=任务停止, 3=发生错误',
  `strategy` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '执行策略: 1=立即执行, 2=执行一次, 3=放弃执行',
  `concurrent` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '并发执行: 0=否, 1=是',
  `is_delete` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否删除: 0=否, 1=是',
  `start_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '开始时间',
  `end_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '结束时间',
  `task_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '任务耗时',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `delete_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '计划任务表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_crontab
-- ----------------------------
INSERT INTO `la_crontab` VALUES (1, '有参数任务', 'default', 'myJob.handle(\"参数\")', '* * * * * ?', '', '', 2, 1, 0, 0, 1670377612, 1670377612, 0, 1669970830, 1670289651, 0);

-- ----------------------------
-- Table structure for la_decorate_page
-- ----------------------------
DROP TABLE IF EXISTS `la_decorate_page`;
CREATE TABLE `la_decorate_page`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `page_type` tinyint UNSIGNED NOT NULL DEFAULT 10 COMMENT '页面类型',
  `page_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '页面名称',
  `page_data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '页面数据',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '页面装修表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_decorate_page
-- ----------------------------
INSERT INTO `la_decorate_page` VALUES (1, 1, '商城首页', '[{\"title\":\"搜索\",\"name\":\"search\",\"disabled\":1,\"content\":{},\"styles\":{}},{\"title\":\"首页轮播图\",\"name\":\"banner\",\"content\":{\"enabled\":1,\"data\":[{\"image\":\"api/uploads/image/20240415/66f2ca35-a5d3-4916-917d-fd75f5f6da14.jpeg\",\"name\":\"\",\"link\":{\"path\":\"/pages/index/index\",\"name\":\"商城首页\",\"type\":\"shop\"}},{\"image\":\"api/uploads/image/20240415/5a172fbd-d204-4e84-ae63-31b9e0adc22f.jpeg\",\"name\":\"\",\"link\":{\"path\":\"/pages/index/index\",\"name\":\"商城首页\",\"type\":\"shop\"}},{\"image\":\"api/uploads/image/20240415/50aa8f3e-33d2-41ef-9070-2fe0a3f0711c.jpeg\",\"name\":\"\",\"link\":{\"path\":\"/pages/index/index\",\"name\":\"商城首页\",\"type\":\"shop\"}},{\"image\":\"api/uploads/image/20240415/ff25f47b-3adb-4f30-8a16-425de826b6e5.jpeg\",\"name\":\"\",\"link\":{\"path\":\"/pages/index/index\",\"name\":\"商城首页\",\"type\":\"shop\"}}]},\"styles\":{}},{\"title\":\"导航菜单\",\"name\":\"nav\",\"content\":{\"enabled\":1,\"data\":[{\"image\":\"api/uploads/image/20240331/2c9e1b89-e901-42d3-800b-ba0003a613a4.png\",\"name\":\"商品分类\",\"link\":{\"path\":\"/pages/goods_category/goods_category\",\"name\":\"商品分类\",\"type\":\"shop\"}},{\"image\":\"api/uploads/image/20240331/a368f17d-3edc-4174-b740-6efd43b43834.png\",\"name\":\"商品列表\",\"link\":{\"path\":\"/pages/goods/goods\",\"name\":\"商品列表\",\"type\":\"shop\"}},{\"image\":\"api/uploads/image/20240331/177aa560-5538-41d8-968e-66edd10365b4.png\",\"name\":\"资讯中心\",\"link\":{\"path\":\"/pages/news/news\",\"name\":\"文章资讯\",\"type\":\"shop\"}},{\"image\":\"api/uploads/image/20240331/39045b65-6401-4574-a5d3-5f1afb2a65b5.png\",\"name\":\"我的收藏\",\"link\":{\"path\":\"/pages/collection/collection\",\"name\":\"我的收藏\",\"type\":\"shop\"}},{\"image\":\"api/uploads/image/20240331/f2a54b31-7373-49d2-a31b-db4d7ce68bd9.png\",\"name\":\"个人设置\",\"link\":{\"path\":\"/pages/user_set/user_set\",\"name\":\"个人设置\",\"type\":\"shop\"}},{\"image\":\"api/uploads/image/20240331/044b8478-121a-45ef-a8f9-66d02160ee3b.png\",\"name\":\"联系客服\",\"link\":{\"path\":\"/pages/customer_service/customer_service\",\"name\":\"联系客服\",\"type\":\"shop\"}},{\"image\":\"api/uploads/image/20240331/61e77f6c-c85d-4a73-8c8e-debf6bb3c9db.png\",\"name\":\"关于我们\",\"link\":{\"path\":\"/pages/as_us/as_us\",\"name\":\"关于我们\",\"type\":\"shop\"}}]},\"styles\":{}},{\"id\":\"l84almsk2uhyf\",\"title\":\"资讯\",\"name\":\"news\",\"disabled\":1,\"content\":{},\"styles\":{}}]', 1661757188, 1713182447);
INSERT INTO `la_decorate_page` VALUES (2, 2, '个人中心', '[{\"title\":\"用户信息\",\"name\":\"user-info\",\"disabled\":1,\"content\":{},\"styles\":{}},{\"title\":\"我的服务\",\"name\":\"my-service\",\"content\":{\"style\":1,\"title\":\"个人中心\",\"data\":[{\"image\":\"api/uploads/image/20240331/39045b65-6401-4574-a5d3-5f1afb2a65b5.png\",\"name\":\"我的收藏\",\"link\":{\"path\":\"/pages/collection/collection\",\"name\":\"我的收藏\",\"type\":\"shop\"}},{\"image\":\"api/uploads/image/20240331/f2a54b31-7373-49d2-a31b-db4d7ce68bd9.png\",\"name\":\"个人设置\",\"link\":{\"path\":\"/pages/user_set/user_set\",\"name\":\"个人设置\",\"type\":\"shop\"}},{\"image\":\"api/uploads/image/20240331/044b8478-121a-45ef-a8f9-66d02160ee3b.png\",\"name\":\"联系客服\",\"link\":{\"path\":\"/pages/customer_service/customer_service\",\"name\":\"联系客服\",\"type\":\"shop\"}},{\"image\":\"api/uploads/image/20240331/86a241f0-4c07-459d-b7ac-ba330e504484.png\",\"name\":\"收货地址\",\"link\":{\"path\":\"/pages/address/address\",\"name\":\"收货地址\",\"type\":\"shop\"}}]},\"styles\":{}},{\"title\":\"个人中心广告图\",\"name\":\"user-banner\",\"content\":{\"enabled\":1,\"data\":[{\"image\":\"api/uploads/image/20240415/5a172fbd-d204-4e84-ae63-31b9e0adc22f.jpeg\",\"name\":\"\",\"link\":{}}]},\"styles\":{}}]', 1661757188, 1713182777);
INSERT INTO `la_decorate_page` VALUES (3, 3, '客服设置', '[{\"title\":\"客服设置\",\"name\":\"customer-service\",\"content\":{\"title\":\"添加客服二维码\",\"time\":\"早上 9:00 - 22:00\",\"mobile\":\"13800138000\",\"qrcode\":\"\"},\"styles\":{}}]', 1661757188, 1662689155);
INSERT INTO `la_decorate_page` VALUES (4, 4, 'PC首页装修', '[{\"id\":\"lajcn8d0hzhed\",\"title\":\"首页轮播图\",\"name\":\"banner\",\"content\":{\"enabled\":1,\"data\":[{\"image\":\"/api/static/banner01.png\",\"name\":\"\",\"link\":{}}]},\"styles\":{\"position\":\"absolute\",\"left\":\"42px\",\"top\":\"27px\",\"width\":\"234px\",\"height\":\"114px\"}}]', 1662689155, 1673251983);

-- ----------------------------
-- Table structure for la_decorate_tabbar
-- ----------------------------
DROP TABLE IF EXISTS `la_decorate_tabbar`;
CREATE TABLE `la_decorate_tabbar`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '导航名称',
  `selected` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '未选图标',
  `unselected` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '已选图标',
  `link` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '链接地址',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 43 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '底部装修表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_decorate_tabbar
-- ----------------------------
INSERT INTO `la_decorate_tabbar` VALUES (38, '首页', 'image/20240331/0decbc48-f3e5-4aea-923b-ec080f575af7.png', 'image/20240331/6c1b1aa2-9cf5-4eb1-94ce-98a8972d8903.png', '{\"path\":\"/pages/index/index\",\"name\":\"商城首页\",\"type\":\"shop\"}', 1711872970, 1711872970);
INSERT INTO `la_decorate_tabbar` VALUES (39, '购物车', 'image/20240331/79d8ad7b-bdfa-4dec-be40-47f9caafb417.png', 'image/20240331/3d4d21f9-01a1-4117-9cdd-9692ab0b4eae.png', '{\"path\":\"/pages/cart/cart\",\"name\":\"购物车\",\"type\":\"shop\"}', 1711872970, 1711872970);
INSERT INTO `la_decorate_tabbar` VALUES (40, '订单', 'image/20240331/819394bc-a90c-4630-a2d9-2e523c6019fd.png', 'image/20240331/21ea197b-3df1-42d3-8c07-939ad62df82f.png', '{\"path\":\"/pages/order/order\",\"name\":\"订单\",\"type\":\"shop\"}', 1711872970, 1711872970);
INSERT INTO `la_decorate_tabbar` VALUES (42, '我的', 'image/20240331/d22a72ad-3e52-475f-9ca2-02ba63d45b34.png', 'image/20240331/f8c2f34a-ee63-47a4-827a-5c4abd87c7ee.png', '{\"path\":\"/pages/user/user\",\"name\":\"个人中心\",\"type\":\"shop\"}', 1711872970, 1711872970);

-- ----------------------------
-- Table structure for la_dev_pay_config
-- ----------------------------
DROP TABLE IF EXISTS `la_dev_pay_config`;
CREATE TABLE `la_dev_pay_config`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '模版名称',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '渠道图标',
  `way` tinyint(1) NOT NULL COMMENT '支付方式: [1=余额支付, 2=微信支付, 3=支付宝支付]',
  `sort` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '排序编号',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '备注信息',
  `params` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '配置参数',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '支付配置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_dev_pay_config
-- ----------------------------
INSERT INTO `la_dev_pay_config` VALUES (1, '余额支付', '/api/static/balance_pay.png', 1, 0, '余额支付', '{}');
INSERT INTO `la_dev_pay_config` VALUES (2, '微信支付', '/api/static/wechat_pay.png', 2, 0, '微信支付', '{}');

-- ----------------------------
-- Table structure for la_dev_pay_way
-- ----------------------------
DROP TABLE IF EXISTS `la_dev_pay_way`;
CREATE TABLE `la_dev_pay_way`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `pay_config_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '支付配置ID',
  `scene` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '场景编码: [1=微信小程序, 2=微信公众号, 3=H5, 4=PC, 5=APP]',
  `is_default` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '默认支付: [0=否的, 1=是的]',
  `status` tinyint UNSIGNED NOT NULL DEFAULT 1 COMMENT '方式状态: [0=关闭, 1=开启]',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '支付方式表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_dev_pay_way
-- ----------------------------
INSERT INTO `la_dev_pay_way` VALUES (1, 1, 1, 0, 1);
INSERT INTO `la_dev_pay_way` VALUES (2, 2, 1, 1, 1);
INSERT INTO `la_dev_pay_way` VALUES (3, 1, 2, 0, 1);
INSERT INTO `la_dev_pay_way` VALUES (4, 2, 2, 1, 1);
INSERT INTO `la_dev_pay_way` VALUES (5, 1, 3, 0, 1);
INSERT INTO `la_dev_pay_way` VALUES (6, 2, 3, 1, 1);

-- ----------------------------
-- Table structure for la_dict_data
-- ----------------------------
DROP TABLE IF EXISTS `la_dict_data`;
CREATE TABLE `la_dict_data`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `type_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '类型',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '键名',
  `value` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '数值',
  `remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '备注',
  `sort` smallint UNSIGNED NOT NULL DEFAULT 0 COMMENT '排序',
  `status` tinyint(1) NOT NULL COMMENT '状态: 0=停用, 1=正常',
  `is_delete` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否删除: 0=否, 1=是',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `delete_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 27 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '字典数据表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_dict_data
-- ----------------------------
INSERT INTO `la_dict_data` VALUES (1, 1, '未评价', '0', '', 0, 1, 0, 1700883495, 1700883495, 0);
INSERT INTO `la_dict_data` VALUES (2, 1, '已评价', '1', '', 1, 1, 0, 1700883503, 1700883503, 0);
INSERT INTO `la_dict_data` VALUES (3, 2, '待付款', '0', '', 0, 1, 0, 1700982329, 1700982329, 0);
INSERT INTO `la_dict_data` VALUES (4, 2, '待收货', '2', '', 2, 1, 0, 1700982357, 1706592275, 0);
INSERT INTO `la_dict_data` VALUES (5, 2, '待评价', '3', '', 3, 1, 0, 1700982368, 1706592280, 0);
INSERT INTO `la_dict_data` VALUES (6, 2, '已完成', '4', '', 4, 1, 0, 1700982376, 1706592285, 0);
INSERT INTO `la_dict_data` VALUES (7, 2, '已取消', '5', '', 5, 1, 0, 1700982389, 1706592266, 0);
INSERT INTO `la_dict_data` VALUES (8, 3, '支付宝', '0', '', 0, 1, 0, 1700982485, 1700982485, 0);
INSERT INTO `la_dict_data` VALUES (9, 3, '微信', '1', '', 1, 1, 0, 1700982512, 1700982512, 0);
INSERT INTO `la_dict_data` VALUES (10, 3, '余额支付', '2', '', 2, 1, 0, 1700982523, 1700982523, 0);
INSERT INTO `la_dict_data` VALUES (11, 4, '未上架', '0', '', 0, 1, 0, 1701060458, 1701060458, 0);
INSERT INTO `la_dict_data` VALUES (12, 4, '上架', '1', '', 1, 1, 0, 1701060462, 1701060462, 0);
INSERT INTO `la_dict_data` VALUES (13, 5, '否', '0', '', 0, 1, 0, 1701235872, 1701235872, 0);
INSERT INTO `la_dict_data` VALUES (14, 5, '是', '1', '', 1, 1, 0, 1701235877, 1701235877, 0);
INSERT INTO `la_dict_data` VALUES (15, 6, '不默认', '0', '', 0, 1, 0, 1703567956, 1703567956, 0);
INSERT INTO `la_dict_data` VALUES (16, 6, '默认', '1', '', 1, 1, 0, 1703567961, 1703567961, 0);
INSERT INTO `la_dict_data` VALUES (17, 2, '待发货', '1', '', 1, 1, 0, 1706592257, 1706592257, 0);
INSERT INTO `la_dict_data` VALUES (18, 7, '审核中', '0', '', 0, 1, 0, 1713373102, 1713373102, 0);
INSERT INTO `la_dict_data` VALUES (19, 7, '审核通过', '1', '', 1, 1, 0, 1713373115, 1713373115, 0);
INSERT INTO `la_dict_data` VALUES (20, 7, '审核不通过', '2', '', 2, 1, 0, 1713373124, 1713373124, 0);
INSERT INTO `la_dict_data` VALUES (21, 8, '单', '0', '', 0, 1, 0, 1713373165, 1713373165, 0);
INSERT INTO `la_dict_data` VALUES (22, 8, '多', '1', '', 1, 1, 0, 1713373173, 1713373173, 0);
INSERT INTO `la_dict_data` VALUES (23, 9, '未使用', '0', '', 0, 1, 0, 1713373355, 1713373355, 0);
INSERT INTO `la_dict_data` VALUES (24, 9, '已使用', '1', '', 1, 1, 0, 1713373361, 1713373361, 0);
INSERT INTO `la_dict_data` VALUES (25, 9, '已过期', '2', '', 2, 1, 0, 1713373368, 1713373368, 0);
INSERT INTO `la_dict_data` VALUES (26, 2, '退款/售后', '6', '', 6, 1, 0, 1700982389, 1706592266, 0);

-- ----------------------------
-- Table structure for la_dict_type
-- ----------------------------
DROP TABLE IF EXISTS `la_dict_type`;
CREATE TABLE `la_dict_type`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `dict_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '字典类型',
  `dict_remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '字典备注',
  `dict_status` tinyint UNSIGNED NOT NULL DEFAULT 1 COMMENT '字典状态: 0=停用, 1=正常',
  `is_delete` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否删除: 0=否, 1=是',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `delete_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '字典类型表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_dict_type
-- ----------------------------
INSERT INTO `la_dict_type` VALUES (1, '是否评价', 'is_reply', '', 1, 0, 1700883477, 1700883477, 0);
INSERT INTO `la_dict_type` VALUES (2, '订单状态', 'order_status', '', 1, 0, 1700982317, 1700982317, 0);
INSERT INTO `la_dict_type` VALUES (3, '支付类型', 'pay_type', '', 1, 0, 1700982404, 1700982473, 0);
INSERT INTO `la_dict_type` VALUES (4, '是否上架', 'is_on_sale', '', 1, 0, 1701060443, 1701060443, 0);
INSERT INTO `la_dict_type` VALUES (5, '是否热门', 'is_hot', '', 1, 0, 1701235861, 1701235861, 0);
INSERT INTO `la_dict_type` VALUES (6, '是否默认', 'is_default', '', 1, 0, 1703567874, 1703567874, 0);
INSERT INTO `la_dict_type` VALUES (7, '审核状态', 'verify_status', '', 1, 0, 1713373057, 1713373057, 0);
INSERT INTO `la_dict_type` VALUES (8, '规格', 'spec_type', '', 1, 0, 1713373156, 1713373156, 0);
INSERT INTO `la_dict_type` VALUES (9, '优惠券状态', 'coupon_status', '', 1, 0, 1713373349, 1713373349, 0);

-- ----------------------------
-- Table structure for la_gen_table
-- ----------------------------
DROP TABLE IF EXISTS `la_gen_table`;
CREATE TABLE `la_gen_table`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `table_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '关联表名称',
  `sub_table_fk` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '关联表外键',
  `sub_table_fr` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '关联表主键',
  `author_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '作者的名称',
  `entity_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '实体的名称',
  `module_name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '生成模块名',
  `function_name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '生成功能名',
  `tree_primary` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '树主键字段',
  `tree_parent` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '树父级字段',
  `tree_name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '树显示字段',
  `gen_tpl` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'crud' COMMENT '生成模板方式: [crud=单表, tree=树表]',
  `gen_type` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '生成代码方式: [0=zip压缩包, 1=自定义路径]',
  `gen_path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '/' COMMENT '生成代码路径: [不填默认项目路径]',
  `menu_status` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '菜单状态: [1=自动构建, 2=手动添加]',
  `menu_pid` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '菜单父级',
  `menu_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '菜单名称',
  `remarks` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '备注信息',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '代码生成业务表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_gen_table
-- ----------------------------
INSERT INTO `la_gen_table` VALUES (12, 'la_shop_coupon', '优惠券表', '', '', '', 'LikeAdmin', 'ShopCoupon', 'coupon', '优惠券', '', '', '', 'crud', 0, 'D:\\Personal\\Downloads', 0, 804, '优惠券管理', '', 1713373603, 1713373603);
INSERT INTO `la_gen_table` VALUES (13, 'la_shop_coupon_user', '优惠券用户表', '', '', '', 'LikeAdmin', 'ShopCouponUser', 'user', '优惠券用户', '', '', '', 'crud', 0, '/', 0, 0, '', '', 1713373603, 1713373603);
INSERT INTO `la_gen_table` VALUES (14, 'la_shop_goods_activity', '商品活动表', '', '', '', 'LikeAdmin', 'ShopGoodsActivity', 'activity', '商品活动', '', '', '', 'crud', 0, 'D:\\Personal\\Downloads', 0, 804, '商品活动管理', '', 1713373609, 1713373609);
INSERT INTO `la_gen_table` VALUES (15, 'la_shop_goods_attr', '商品属性表', '', '', '', 'LikeAdmin', 'ShopGoodsAttr', 'attr', '商品属性', '', '', '', 'crud', 0, 'D:\\Personal\\Downloads', 0, 804, '商品属性管理', '', 1713373609, 1713373609);
INSERT INTO `la_gen_table` VALUES (16, 'la_shop_goods_spec', '商品规格表', '', '', '', 'LikeAdmin', 'ShopGoodsSpec', 'spec', '商品规格', '', '', '', 'crud', 0, 'D:\\Personal\\Downloads', 0, 804, '商品规格管理', '', 1713373615, 1713373615);

-- ----------------------------
-- Table structure for la_gen_table_column
-- ----------------------------
DROP TABLE IF EXISTS `la_gen_table_column`;
CREATE TABLE `la_gen_table_column`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '列主键',
  `table_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '表外键',
  `column_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '列名称',
  `column_comment` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '列描述',
  `column_length` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '列长度',
  `column_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '列类型 ',
  `java_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT 'JAVA类型',
  `java_field` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT 'JAVA字段',
  `is_pk` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否主键: [1=是, 0=否]',
  `is_increment` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否自增: [1=是, 0=否]',
  `is_required` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否必填: [1=是, 0=否]',
  `is_insert` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否插入字段: [1=是, 0=否]',
  `is_edit` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否编辑字段: [1=是, 0=否]',
  `is_list` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否列表字段: [1=是, 0=否]',
  `is_query` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否查询字段: [1=是, 0=否]',
  `query_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'EQ' COMMENT '查询方式: [等于、不等于、大于、小于、范围]',
  `html_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '显示类型: [文本框、文本域、下拉框、复选框、单选框、日期控件]',
  `dict_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '字典类型',
  `sort` smallint UNSIGNED NOT NULL DEFAULT 0 COMMENT '排序编号',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 143 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '代码生成字段表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_gen_table_column
-- ----------------------------
INSERT INTO `la_gen_table_column` VALUES (104, 12, 'id', '主键', '0', 'int unsigned', 'String', 'id', 1, 1, 1, 0, 1, 0, 0, '=', '', '', 1, 1713373603, 1713373603);
INSERT INTO `la_gen_table_column` VALUES (105, 12, 'name', '名称', '32', 'varchar(32)', 'String', 'name', 0, 0, 1, 1, 1, 1, 1, 'LIKE', 'input', '', 2, 1713373603, 1713373603);
INSERT INTO `la_gen_table_column` VALUES (106, 12, 'tag', '标签', '16', 'varchar(16)', 'String', 'tag', 0, 0, 1, 1, 1, 1, 1, '=', 'input', '', 3, 1713373603, 1713373603);
INSERT INTO `la_gen_table_column` VALUES (107, 12, 'price', '面值', '0', 'int', 'Long', 'price', 0, 0, 1, 1, 1, 1, 1, '=', 'input', '', 4, 1713373603, 1713373603);
INSERT INTO `la_gen_table_column` VALUES (108, 12, 'instr', '使用说明', '16', 'varchar(16)', 'String', 'instr', 0, 0, 1, 1, 1, 1, 1, '=', 'input', '', 5, 1713373603, 1713373603);
INSERT INTO `la_gen_table_column` VALUES (109, 12, 'start_time', '开始时间', '64', 'varchar(64)', 'String', 'startTime', 0, 0, 1, 1, 1, 1, 1, '=', 'input', '', 6, 1713373603, 1713373603);
INSERT INTO `la_gen_table_column` VALUES (110, 12, 'end_time', '结束时间', '64', 'varchar(64)', 'String', 'endTime', 0, 0, 1, 1, 1, 1, 1, '=', 'input', '', 7, 1713373603, 1713373603);
INSERT INTO `la_gen_table_column` VALUES (111, 12, 'create_time', '创建时间', '0', 'int unsigned', 'Long', 'createTime', 0, 0, 0, 0, 0, 1, 0, '=', 'datetime', '', 8, 1713373603, 1713373603);
INSERT INTO `la_gen_table_column` VALUES (112, 12, 'update_time', '更新时间', '0', 'int unsigned', 'Long', 'updateTime', 0, 0, 0, 0, 0, 1, 0, '=', 'datetime', '', 9, 1713373603, 1713373603);
INSERT INTO `la_gen_table_column` VALUES (113, 13, 'id', '主键', '0', 'int unsigned', 'String', 'id', 1, 1, 1, 0, 1, 0, 0, '=', '', '', 1, 1713373603, 1713373603);
INSERT INTO `la_gen_table_column` VALUES (114, 13, 'user_id', '用户ID', '0', 'int unsigned', 'String', 'userId', 0, 0, 1, 1, 1, 1, 1, '=', '', '', 2, 1713373603, 1713373603);
INSERT INTO `la_gen_table_column` VALUES (115, 13, 'coupon_id', '优惠券id', '0', 'bigint', 'Long', 'couponId', 0, 0, 1, 1, 1, 1, 1, '=', 'input', '', 3, 1713373603, 1713373603);
INSERT INTO `la_gen_table_column` VALUES (116, 13, 'create_time', '创建时间', '0', 'int unsigned', 'Long', 'createTime', 0, 0, 0, 0, 0, 1, 0, '=', 'datetime', '', 4, 1713373603, 1713373603);
INSERT INTO `la_gen_table_column` VALUES (117, 13, 'update_time', '更新时间', '0', 'int unsigned', 'Long', 'updateTime', 0, 0, 0, 0, 0, 1, 0, '=', 'datetime', '', 5, 1713373603, 1713373603);
INSERT INTO `la_gen_table_column` VALUES (118, 13, 'status', '使用状态 0-未使用 1-已使用 2-已过期', '1', 'tinyint(1)', 'Integer', 'status', 0, 0, 1, 1, 1, 1, 1, '=', 'radio', 'coupon_status', 6, 1713373603, 1713373603);
INSERT INTO `la_gen_table_column` VALUES (119, 14, 'id', '主键', '0', 'int unsigned', 'String', 'id', 1, 1, 1, 0, 1, 0, 0, '=', '', '', 1, 1713373609, 1713373609);
INSERT INTO `la_gen_table_column` VALUES (120, 14, 'goods_id', '商品id', '0', 'int unsigned', 'String', 'goodsId', 0, 0, 1, 1, 1, 1, 1, '=', '', '', 2, 1713373609, 1713373609);
INSERT INTO `la_gen_table_column` VALUES (121, 14, 'name', '名称', '32', 'varchar(32)', 'String', 'name', 0, 0, 1, 1, 1, 1, 1, 'LIKE', 'input', '', 3, 1713373609, 1713373609);
INSERT INTO `la_gen_table_column` VALUES (122, 14, 'start_time', '开始时间', '64', 'varchar(64)', 'String', 'startTime', 0, 0, 1, 1, 1, 1, 1, '=', 'input', '', 4, 1713373609, 1713373609);
INSERT INTO `la_gen_table_column` VALUES (123, 14, 'end_time', '结束时间', '64', 'varchar(64)', 'String', 'endTime', 0, 0, 1, 1, 1, 1, 1, '=', 'input', '', 5, 1713373609, 1713373609);
INSERT INTO `la_gen_table_column` VALUES (124, 14, 'end_flag', '活动是否结束（0-否 1-是）', '0', 'tinyint', 'Long', 'endFlag', 0, 0, 1, 1, 1, 1, 1, '=', 'radio', 'is_hot', 6, 1713373609, 1713373609);
INSERT INTO `la_gen_table_column` VALUES (125, 14, 'sort', '排序', '0', 'int', 'Long', 'sort', 0, 0, 1, 1, 1, 1, 1, '=', 'input', '', 7, 1713373609, 1713373609);
INSERT INTO `la_gen_table_column` VALUES (126, 14, 'create_time', '创建时间', '0', 'int unsigned', 'Long', 'createTime', 0, 0, 0, 0, 0, 1, 0, '=', 'datetime', '', 8, 1713373609, 1713373609);
INSERT INTO `la_gen_table_column` VALUES (127, 14, 'update_time', '更新时间', '0', 'int unsigned', 'Long', 'updateTime', 0, 0, 0, 0, 0, 1, 0, '=', 'datetime', '', 9, 1713373609, 1713373609);
INSERT INTO `la_gen_table_column` VALUES (128, 15, 'id', '主键', '0', 'int unsigned', 'String', 'id', 1, 1, 1, 0, 1, 0, 0, '=', '', '', 1, 1713373609, 1713373609);
INSERT INTO `la_gen_table_column` VALUES (129, 15, 'goods_id', '商品id', '0', 'int unsigned', 'String', 'goodsId', 0, 0, 1, 1, 1, 1, 1, '=', '', '', 2, 1713373609, 1713373609);
INSERT INTO `la_gen_table_column` VALUES (130, 15, 'attr_name', '属性名', '32', 'varchar(32)', 'String', 'attrName', 0, 0, 1, 1, 1, 1, 1, 'LIKE', 'input', '', 3, 1713373609, 1713373609);
INSERT INTO `la_gen_table_column` VALUES (131, 15, 'attr_value', '属性值', '1000', 'varchar(1000)', 'String', 'attrValue', 0, 0, 1, 1, 1, 1, 1, '=', 'textarea', '', 4, 1713373609, 1713373609);
INSERT INTO `la_gen_table_column` VALUES (132, 15, 'stock', '库存', '0', 'int', 'Long', 'stock', 0, 0, 1, 1, 1, 1, 1, '=', 'number', '', 5, 1713373609, 1713373609);
INSERT INTO `la_gen_table_column` VALUES (133, 15, 'price', '价格', '8,2', 'decimal(8,2)', 'BigDecimal', 'price', 0, 0, 1, 1, 1, 1, 1, '=', 'input', '', 6, 1713373609, 1713373609);
INSERT INTO `la_gen_table_column` VALUES (134, 15, 'sort', '排序', '0', 'int', 'Long', 'sort', 0, 0, 1, 1, 1, 1, 1, '=', 'input', '', 7, 1713373609, 1713373609);
INSERT INTO `la_gen_table_column` VALUES (135, 15, 'create_time', '创建时间', '0', 'int unsigned', 'Long', 'createTime', 0, 0, 0, 0, 0, 1, 0, '=', 'datetime', '', 8, 1713373609, 1713373609);
INSERT INTO `la_gen_table_column` VALUES (136, 15, 'update_time', '更新时间', '0', 'int unsigned', 'Long', 'updateTime', 0, 0, 0, 0, 0, 1, 0, '=', 'datetime', '', 9, 1713373609, 1713373609);
INSERT INTO `la_gen_table_column` VALUES (137, 16, 'id', '主键', '0', 'int unsigned', 'String', 'id', 1, 1, 1, 0, 1, 0, 0, '=', '', '', 1, 1713373615, 1713373615);
INSERT INTO `la_gen_table_column` VALUES (138, 16, 'spec_name', '规格名称', '32', 'varchar(32)', 'String', 'specName', 0, 0, 1, 1, 1, 1, 1, 'LIKE', 'input', '', 2, 1713373615, 1713373615);
INSERT INTO `la_gen_table_column` VALUES (139, 16, 'spec_value', '规格值', '255', 'varchar(255)', 'String', 'specValue', 0, 0, 1, 1, 1, 1, 1, '=', 'input', '', 3, 1713373615, 1713373615);
INSERT INTO `la_gen_table_column` VALUES (140, 16, 'sort', '排序', '0', 'int', 'Long', 'sort', 0, 0, 1, 1, 1, 1, 1, '=', 'number', '', 4, 1713373615, 1713373615);
INSERT INTO `la_gen_table_column` VALUES (141, 16, 'create_time', '创建时间', '0', 'int unsigned', 'Long', 'createTime', 0, 0, 0, 0, 0, 1, 0, '=', 'datetime', '', 5, 1713373615, 1713373615);
INSERT INTO `la_gen_table_column` VALUES (142, 16, 'update_time', '更新时间', '0', 'int unsigned', 'Long', 'updateTime', 0, 0, 0, 0, 0, 1, 0, '=', 'datetime', '', 6, 1713373615, 1713373615);

-- ----------------------------
-- Table structure for la_hot_search
-- ----------------------------
DROP TABLE IF EXISTS `la_hot_search`;
CREATE TABLE `la_hot_search`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '关键词',
  `sort` smallint UNSIGNED NOT NULL DEFAULT 0 COMMENT '排序号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '热门搜索配置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_hot_search
-- ----------------------------

-- ----------------------------
-- Table structure for la_log_money
-- ----------------------------
DROP TABLE IF EXISTS `la_log_money`;
CREATE TABLE `la_log_money`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `sn` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '流水号',
  `user_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户ID',
  `source_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '关联ID',
  `source_sn` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '关联单号',
  `change_type` smallint UNSIGNED NOT NULL COMMENT '变动类型',
  `change_amount` decimal(10, 2) UNSIGNED NOT NULL DEFAULT 0.00 COMMENT '变动的数量',
  `left_amount` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '变动后数量',
  `action` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '变动的动作: 1=增加, 2=减少',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '备注信息',
  `extra` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '预留字段',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `delete_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '账户变动日志表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_log_money
-- ----------------------------
INSERT INTO `la_log_money` VALUES (1, '20240331124518842908351129', 1, 0, '', 1001, 0.00, 0.00, 1, '', NULL, 1711860318, 1711860318, 0);
INSERT INTO `la_log_money` VALUES (3, '20240331124553193469159809', 1, 0, '', 1001, 1000000.00, 1000000.00, 1, '', NULL, 1711860353, 1711860353, 0);
INSERT INTO `la_log_money` VALUES (4, '20240331201207900021177654', 1, 0, '', 1001, 1000000.00, 1000000.00, 1, '', NULL, 1711887127, 1711887127, 0);

-- ----------------------------
-- Table structure for la_notice_record
-- ----------------------------
DROP TABLE IF EXISTS `la_notice_record`;
CREATE TABLE `la_notice_record`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `scene` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '通知场景',
  `user_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '接收用户',
  `account` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '接收账号',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '通知标题',
  `code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '验证编码',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '通知内容',
  `error` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '失败原因',
  `sender` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '发送类型: [1=系统, 2=短信, 3=公众号, 4=小程序]',
  `receiver` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '接收对象: [1=用户, 2=平台]',
  `status` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '通知状态: [0=等待, 1=成功, 2=失败]',
  `is_read` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '已读状态: [0=未读, 1=已读]',
  `is_captcha` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是验证码: [0=否的, 1=是的]',
  `is_delete` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否删除: [0=否的, 1=是的]',
  `expire_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '失效时间',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `delete_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '消息通知记录表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_notice_record
-- ----------------------------

-- ----------------------------
-- Table structure for la_notice_setting
-- ----------------------------
DROP TABLE IF EXISTS `la_notice_setting`;
CREATE TABLE `la_notice_setting`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `scene` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '场景编号',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '场景名称',
  `remarks` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '场景描述',
  `recipient` tinyint(1) NOT NULL DEFAULT 1 COMMENT '接收人员: [1=用户, 2=平台]',
  `type` tinyint UNSIGNED NOT NULL DEFAULT 1 COMMENT '通知类型: [1=业务, 2=验证]',
  `system_notice` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '系统的通知设置',
  `sms_notice` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '短信的通知设置',
  `oa_notice` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '公众号通知设置',
  `mnp_notice` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '小程序通知设置',
  `is_delete` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否删除',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `delete_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '消息通知设置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_notice_setting
-- ----------------------------
INSERT INTO `la_notice_setting` VALUES (1, 101, '登录验证码', '用户手机号码登录时发送', 1, 2, '{}', '{\"type\":\"sms\",\"templateId\":\"SMS_222458159\",\"content\":\"您正在登录，验证码${code}，切勿将验证码泄露于他人，本条验证码有效期5分钟。\",\"tips\":[\"可选变量 验证码:code\",\"示例：您正在登录，验证码${code}，切勿将验证码泄露于他人，本条验证码有效期5分钟。\",\"生效条件：1、管理后台完成短信设置。2、第三方短信平台申请模板。\"],\"status\":\"1\"}', '{}', '{}', 0, 1648696695, 1648696695, 0);
INSERT INTO `la_notice_setting` VALUES (2, 102, '绑定手机验证码', '用户绑定手机号码时发送', 1, 2, '{}', '{\"type\":\"sms\",\"templateId\":\"SMS_175615069\",\"content\":\"您正在绑定手机号，验证码${code}，切勿将验证码泄露于他人，本条验证码有效期5分钟。\",\"tips\":[\"可选变量 验证码:code\",\"示例：您正在绑定手机号，验证码${code}，切勿将验证码泄露于他人，本条验证码有效期5分钟。\",\"生效条件：1、管理后台完成短信设置。2、第三方短信平台申请模板。\"],\"status\":\"1\"}', '{}', '{}', 0, 1648696695, 1648696695, 0);
INSERT INTO `la_notice_setting` VALUES (3, 103, '变更手机验证码', '用户变更手机号码时发送', 1, 2, '{}', '{\"type\":\"sms\",\"templateId\":\"SMS_207952628\",\"content\":\"您正在变更手机号，验证码${code}，切勿将验证码泄露于他人，本条验证码有效期5分钟。\",\"tips\":[\"可选变量 验证码:code\",\"示例：您正在变更手机号，验证码${code}，切勿将验证码泄露于他人，本条验证码有效期5分钟。\",\"生效条件：1、管理后台完成短信设置。2、第三方短信平台申请模板。\"],\"status\":\"1\"}', '{}', '{}', 0, 1648696695, 1648696695, 0);
INSERT INTO `la_notice_setting` VALUES (4, 104, '找回登录密码验证码', '用户找回登录密码号码时发送', 1, 2, '{}', '{\"type\":\"sms\",\"templateId\":\"SMS_175615069\",\"content\":\"您正在找回登录密码，验证码${code}，切勿将验证码泄露于他人，本条验证码有效期5分钟。\",\"tips\":[\"可选变量 验证码:code\",\"示例：您正在找回登录密码，验证码${code}，切勿将验证码泄露于他人，本条验证码有效期5分钟。\",\"条验证码有效期5分钟。\"],\"status\":\"1\"}', '{}', '{}', 0, 1648696695, 1648696695, 0);

-- ----------------------------
-- Table structure for la_official_reply
-- ----------------------------
DROP TABLE IF EXISTS `la_official_reply`;
CREATE TABLE `la_official_reply`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '规则名',
  `keyword` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '关键词',
  `reply_type` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '回复类型: [1=关注回复 2=关键字回复, 3=默认回复]',
  `matching_type` tinyint UNSIGNED NOT NULL DEFAULT 1 COMMENT '匹配方式: [1=全匹配, 2=模糊匹配]',
  `content_type` tinyint UNSIGNED NOT NULL DEFAULT 1 COMMENT '内容类型: [1=文本]',
  `status` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '启动状态: [1=启动, 0=关闭]',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '回复内容',
  `sort` int UNSIGNED NOT NULL DEFAULT 50 COMMENT '排序编号',
  `is_delete` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否删除',
  `create_time` int UNSIGNED NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NULL DEFAULT 0 COMMENT '更新时间',
  `delete_time` int UNSIGNED NULL DEFAULT 0 COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '公众号的回复表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_official_reply
-- ----------------------------

-- ----------------------------
-- Table structure for la_recharge_order
-- ----------------------------
DROP TABLE IF EXISTS `la_recharge_order`;
CREATE TABLE `la_recharge_order`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户ID',
  `order_sn` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '订单编号',
  `pay_sn` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '支付编号',
  `pay_way` tinyint UNSIGNED NOT NULL DEFAULT 2 COMMENT '支付方式: [2=微信支付, 3=支付宝支付]',
  `pay_status` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '支付状态: [0=待支付, 1=已支付]',
  `pay_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '支付时间',
  `order_amount` decimal(10, 2) UNSIGNED NOT NULL DEFAULT 0.00 COMMENT '充值金额',
  `order_terminal` tinyint UNSIGNED NOT NULL DEFAULT 1 COMMENT '下单终端',
  `transaction_id` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '交易流水',
  `refund_status` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '退款状态: [0=未退款 , 1=已退款]',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `delete_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '充值余额订单表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_recharge_order
-- ----------------------------
INSERT INTO `la_recharge_order` VALUES (1, 1, '20240130114638726329064728', '', 2, 0, 0, 1.00, 1, '', 0, 1706586398, 1706586398, 1706586398);

-- ----------------------------
-- Table structure for la_refund_log
-- ----------------------------
DROP TABLE IF EXISTS `la_refund_log`;
CREATE TABLE `la_refund_log`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `sn` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '编号',
  `record_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '退款记录ID',
  `user_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '关联用户ID',
  `handle_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '处理管理ID',
  `order_amount` decimal(10, 2) UNSIGNED NOT NULL DEFAULT 0.00 COMMENT '总应付的金额',
  `refund_amount` decimal(10, 2) UNSIGNED NOT NULL DEFAULT 0.00 COMMENT '本次退款金额',
  `refund_status` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '退款状态: [0=退款中, 1=退款成功, 2=退款失败]',
  `refund_msg` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '退款信息',
  `create_time` int UNSIGNED NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '退款日志表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_refund_log
-- ----------------------------

-- ----------------------------
-- Table structure for la_refund_record
-- ----------------------------
DROP TABLE IF EXISTS `la_refund_record`;
CREATE TABLE `la_refund_record`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `sn` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '退款编号',
  `user_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '关联用户ID',
  `order_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '来源订单ID',
  `order_sn` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '来源单号SN',
  `order_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'order' COMMENT '订单类型: [order=商品订单, recharge=充值订单]',
  `order_amount` decimal(10, 2) UNSIGNED NOT NULL DEFAULT 0.00 COMMENT '总应付款金额',
  `refund_amount` decimal(10, 2) UNSIGNED NOT NULL DEFAULT 0.00 COMMENT '本次退款金额',
  `transaction_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '平台交易流水号',
  `refund_way` tinyint UNSIGNED NOT NULL DEFAULT 1 COMMENT '退款方式: 1=线上退款, 2=线下退款',
  `refund_type` tinyint UNSIGNED NOT NULL DEFAULT 1 COMMENT '退款类型: 1=后台退款',
  `refund_status` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '退款状态: 0=退款中, 1=退款成功, 2=退款失败',
  `create_time` int UNSIGNED NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NULL DEFAULT 0 COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '退款记录表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_refund_record
-- ----------------------------

-- ----------------------------
-- Table structure for la_shop_address
-- ----------------------------
DROP TABLE IF EXISTS `la_shop_address`;
CREATE TABLE `la_shop_address`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户ID',
  `real_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '收货人姓名',
  `phone` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '收货人电话',
  `province` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '收货人所在省',
  `city` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '收货人所在市',
  `district` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '收货人所在区',
  `detail` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '收货人详细地址',
  `post_code` int NOT NULL DEFAULT 0 COMMENT '邮编',
  `is_default` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否默认',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户地址表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_shop_address
-- ----------------------------
INSERT INTO `la_shop_address` VALUES (1, 1, '张三', '18888888888', '北京市', '北京市', '朝阳区', 'xx路88号', 0, 0, 1704015412, 1704015412);
INSERT INTO `la_shop_address` VALUES (2, 1, '张三', '18888888888', '北京市', '北京市', '海淀区', 'xx路99号', 0, 0, 1704015449, 1704015449);

-- ----------------------------
-- Table structure for la_shop_appraise
-- ----------------------------
DROP TABLE IF EXISTS `la_shop_appraise`;
CREATE TABLE `la_shop_appraise`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户ID',
  `order_id` int UNSIGNED NULL DEFAULT NULL COMMENT '订单id',
  `order_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '订单号',
  `goods_id` int UNSIGNED NULL DEFAULT NULL COMMENT '商品id',
  `goods_score` tinyint(1) NULL DEFAULT 0 COMMENT '商品分数',
  `comment` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '评论内容',
  `pics` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '评论图片',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `replay` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '回复',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '评价表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_shop_appraise
-- ----------------------------
INSERT INTO `la_shop_appraise` VALUES (2, 1, 2, '2024033120165234014', 8, 4, '委屈发士大夫灌水灌水', '', 1711887870, 1715754991, '的法国队撒旦发射点sdfsd ');

-- ----------------------------
-- Table structure for la_shop_cart
-- ----------------------------
DROP TABLE IF EXISTS `la_shop_cart`;
CREATE TABLE `la_shop_cart`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户ID',
  `goods_id` bigint NULL DEFAULT NULL COMMENT '商品id',
  `cart_num` int UNSIGNED NULL DEFAULT 0 COMMENT '商品数量',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `checked` tinyint(1) NULL DEFAULT 0 COMMENT '是否选中购物车 0-未选中 1-已选中',
  `attr_id` int NULL DEFAULT NULL COMMENT '商品属性id',
  `cprice` decimal(8, 2) NULL DEFAULT NULL COMMENT '优惠价格',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 37 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '购物车表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_shop_cart
-- ----------------------------

-- ----------------------------
-- Table structure for la_shop_category
-- ----------------------------
DROP TABLE IF EXISTS `la_shop_category`;
CREATE TABLE `la_shop_category`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '名称',
  `pid` int UNSIGNED NULL DEFAULT NULL COMMENT '父类别',
  `sort` int NULL DEFAULT NULL COMMENT '顺序',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '商品分类表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_shop_category
-- ----------------------------
INSERT INTO `la_shop_category` VALUES (1, '平板', 0, 0, 1701161112, 1713066280);
INSERT INTO `la_shop_category` VALUES (2, '手机', 0, 1, 1701161157, 1713066271);
INSERT INTO `la_shop_category` VALUES (3, 'Apple', 1, 1, 1701161175, 1713182138);
INSERT INTO `la_shop_category` VALUES (4, '三星', 2, 0, 1701161188, 1713181626);
INSERT INTO `la_shop_category` VALUES (5, 'Apple', 2, 1, 1701161199, 1713181611);
INSERT INTO `la_shop_category` VALUES (6, '三星', 1, 0, 1713181660, 1713181660);
INSERT INTO `la_shop_category` VALUES (7, '华为', 1, 0, 1713181670, 1713181670);
INSERT INTO `la_shop_category` VALUES (8, '华为', 2, 0, 1713181676, 1713181676);

-- ----------------------------
-- Table structure for la_shop_collect
-- ----------------------------
DROP TABLE IF EXISTS `la_shop_collect`;
CREATE TABLE `la_shop_collect`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户ID',
  `goods_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '商品ID',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `is_delete` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否删除',
  `delete_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '商品收藏表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_shop_collect
-- ----------------------------
INSERT INTO `la_shop_collect` VALUES (1, 1, 14, 1704616025, 1706590383, 0, 0);
INSERT INTO `la_shop_collect` VALUES (2, 1, 12, 1706590386, 1706590386, 0, 0);
INSERT INTO `la_shop_collect` VALUES (3, 1, 3, 1706590682, 1706590682, 0, 0);
INSERT INTO `la_shop_collect` VALUES (4, 1, 10, 1711887290, 1711887290, 0, 0);

-- ----------------------------
-- Table structure for la_shop_coupon
-- ----------------------------
DROP TABLE IF EXISTS `la_shop_coupon`;
CREATE TABLE `la_shop_coupon`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '名称',
  `tag` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '标签',
  `price` int NULL DEFAULT 0 COMMENT '面值',
  `instr` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '使用说明',
  `start_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '开始时间',
  `end_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '结束时间',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `min_price` int NULL DEFAULT 0 COMMENT '最小使用金额',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '优惠券表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_shop_coupon
-- ----------------------------
INSERT INTO `la_shop_coupon` VALUES (1, '新人优惠券', '全场可用', 2, '无使用限制', '2024-04-16 00:00:00', '2024-04-18 00:00:00', 1713255646, 1714657798, 0);
INSERT INTO `la_shop_coupon` VALUES (2, '新人优惠券', '全场可用', 10, '满5元可用', '2024-04-16 00:00:00', '2024-04-18 00:00:00', 1713256814, 1714657881, 5);

-- ----------------------------
-- Table structure for la_shop_coupon_user
-- ----------------------------
DROP TABLE IF EXISTS `la_shop_coupon_user`;
CREATE TABLE `la_shop_coupon_user`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` int UNSIGNED NOT NULL COMMENT '用户ID',
  `coupon_id` bigint NULL DEFAULT NULL COMMENT '优惠券id',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `status` tinyint(1) NULL DEFAULT 0 COMMENT '使用状态 0-未使用 1-已使用 2-已过期',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '优惠券用户表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_shop_coupon_user
-- ----------------------------
INSERT INTO `la_shop_coupon_user` VALUES (1, 1, 1, 0, 0, 0);
INSERT INTO `la_shop_coupon_user` VALUES (2, 1, 2, 0, 0, 1);

-- ----------------------------
-- Table structure for la_shop_goods
-- ----------------------------
DROP TABLE IF EXISTS `la_shop_goods`;
CREATE TABLE `la_shop_goods`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `goods_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '名称',
  `image` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '商品图片',
  `descript` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '商品简介',
  `detail` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '商品详情',
  `category_id` int UNSIGNED NULL DEFAULT NULL COMMENT '分类id',
  `price` decimal(8, 2) NULL DEFAULT 0.00 COMMENT '商品价格',
  `sales` mediumint NULL DEFAULT 0 COMMENT '销量',
  `stock` mediumint NULL DEFAULT 0 COMMENT '库存',
  `sort` int NULL DEFAULT 0 COMMENT '排序',
  `is_on_sale` tinyint NULL DEFAULT NULL COMMENT '是否上架(0-未上架 1-上架)',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `is_hot` tinyint NULL DEFAULT NULL COMMENT '是否热门(0-否 1-是)',
  `verify_status` tinyint NULL DEFAULT 0 COMMENT '审核状态 0审核中 1审核通过 2审核不通过',
  `spec_type` tinyint(1) NULL DEFAULT 0 COMMENT '规格 0单 1多',
  `spec_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规格名称',
  `disc_price` decimal(8, 2) NULL DEFAULT NULL COMMENT '成本价',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '商品表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_shop_goods
-- ----------------------------
INSERT INTO `la_shop_goods` VALUES (8, 'Apple iPad Pro 12.9英寸平板电脑 2022年款 256G WLAN版 M2芯片 Liquid视网膜XDR屏 MNXR3CH/A 深空灰色', 'image/20240415/2ec06d29-3a5c-4c48-8723-6450bac923cc.jpg', '由 M2 强势驱动，ProMotion自适应刷新屏幕，支持 Pencil （第二代)  ', '<p><img src=\"https://uimgproxy.suning.cn/uimg1/sop/commodity/3VMHueoikoykgPKKNhHqyg.jpg\" alt=\"\" data-href=\"\" style=\"\"/><img src=\"https://uimgproxy.suning.cn/uimg1/sop/commodity/Z1jcG42Cy6B_144cJZJNmQ.jpg\" alt=\"\" data-href=\"\" style=\"\"/><img src=\"https://uimgproxy.suning.cn/uimg1/sop/commodity/6Tg9Em4bVedZaDX9DO7xJw.jpg\" alt=\"\" data-href=\"\" style=\"\"/><img src=\"https://uimgproxy.suning.cn/uimg1/sop/commodity/Ucz7qAZojv1hTDxFH2hopA.jpg\" alt=\"\" data-href=\"\" style=\"\"/><img src=\"https://uimgproxy.suning.cn/uimg1/sop/commodity/y7Uu2ThA7rHcUesMMaWuRg.jpg\" alt=\"\" data-href=\"\" style=\"\"/><img src=\"https://uimgproxy.suning.cn/uimg1/sop/commodity/xqryhLbOhH0TB-L9UuhycQ.jpg\" alt=\"\" data-href=\"\" style=\"\"/></p>', 3, 7999.00, 200, 50, 1, 1, 1701231505, 1714707258, 1, 1, 0, NULL, NULL);
INSERT INTO `la_shop_goods` VALUES (10, 'Apple iPhone 15 256G 黑色 移动联通电信手机 5G全网通手机', 'image/20240415/5f56ae12-f8d7-4980-94b3-3c29b17a1989.jpg', '全新4800万像素主摄上位；开心上镜大作上手速度； A16仿生芯片Pro级实力认证；', '<p><img src=\"https://uimgproxy.suning.cn/uimg1/sop/commodity/6zPgSGJSFZBIJNpfcjNZdQ.jpg\" alt=\"\" data-href=\"\" style=\"\"/></p>', 5, 5999.00, 200, 50, 1, 1, 1701231505, 1713496638, 1, 1, 1, '内存', NULL);

-- ----------------------------
-- Table structure for la_shop_goods_activity
-- ----------------------------
DROP TABLE IF EXISTS `la_shop_goods_activity`;
CREATE TABLE `la_shop_goods_activity`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `goods_id` int UNSIGNED NULL DEFAULT NULL COMMENT '商品id',
  `name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '名称',
  `start_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '开始时间',
  `end_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '结束时间',
  `end_flag` tinyint NULL DEFAULT NULL COMMENT '活动是否结束（0-否 1-是）',
  `sort` int NULL DEFAULT 0 COMMENT '排序',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `limit_buy` int NULL DEFAULT NULL COMMENT '限购数量',
  `cprice` decimal(8, 2) NULL DEFAULT NULL COMMENT '促销价格',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '商品活动表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_shop_goods_activity
-- ----------------------------
INSERT INTO `la_shop_goods_activity` VALUES (1, 10, '促销限购活动', '2024-05-15 09:00:00', '2024-05-15 11:00:00', 1, 1, 1713517963, 1715745525, 2, 5499.00);
INSERT INTO `la_shop_goods_activity` VALUES (2, 8, '大甩卖', '2024-05-03 12:00:00', '2024-05-03 14:00:00', 1, 0, 1713518678, 1714710827, 1, 7499.00);
INSERT INTO `la_shop_goods_activity` VALUES (3, 8, '促销限购活动', '2024-05-15 11:00:00', '2024-05-16 16:00:00', 0, 1, 1714710109, 1715745499, 1, 5999.00);

-- ----------------------------
-- Table structure for la_shop_goods_attr
-- ----------------------------
DROP TABLE IF EXISTS `la_shop_goods_attr`;
CREATE TABLE `la_shop_goods_attr`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `goods_id` int UNSIGNED NULL DEFAULT NULL COMMENT '商品id',
  `attr_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '属性名',
  `attr_value` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '属性值',
  `stock` int NULL DEFAULT 0 COMMENT '库存',
  `price` decimal(8, 2) NULL DEFAULT 0.00 COMMENT '价格',
  `sort` int NULL DEFAULT 0 COMMENT '排序',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '商品属性表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_shop_goods_attr
-- ----------------------------
INSERT INTO `la_shop_goods_attr` VALUES (1, 10, '内存', '512', 10, 7999.00, 0, 0, 0);
INSERT INTO `la_shop_goods_attr` VALUES (2, 10, '内存', '256', 20, 6999.00, 0, 0, 0);
INSERT INTO `la_shop_goods_attr` VALUES (3, 10, '内存', '128', 5, 5999.00, 0, 0, 0);

-- ----------------------------
-- Table structure for la_shop_goods_spec
-- ----------------------------
DROP TABLE IF EXISTS `la_shop_goods_spec`;
CREATE TABLE `la_shop_goods_spec`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `spec_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规格名称',
  `spec_value` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '规格值',
  `sort` int NULL DEFAULT 0 COMMENT '排序',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '商品规格表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_shop_goods_spec
-- ----------------------------
INSERT INTO `la_shop_goods_spec` VALUES (1, '内存', '64g', 0, 1713376169, 1713376169);
INSERT INTO `la_shop_goods_spec` VALUES (2, '内存', '128g', 0, 1713376180, 1713376180);
INSERT INTO `la_shop_goods_spec` VALUES (3, '内存', '256g', 0, 1713376204, 1713376204);

-- ----------------------------
-- Table structure for la_shop_message
-- ----------------------------
DROP TABLE IF EXISTS `la_shop_message`;
CREATE TABLE `la_shop_message`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户ID',
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '内容',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '留言表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_shop_message
-- ----------------------------
INSERT INTO `la_shop_message` VALUES (1, 1, '多点商品多点商品多点商品多点商品', 1711883090, 1706586018);
INSERT INTO `la_shop_message` VALUES (2, 1, '是豆腐干山豆根', 1711883090, 1706586111);
INSERT INTO `la_shop_message` VALUES (3, 1, '发士大夫首发式', 1711883090, 1706586182);
INSERT INTO `la_shop_message` VALUES (4, 1, '和归属感建瓯市评定机构配售', 1711887328, 1711887328);
INSERT INTO `la_shop_message` VALUES (5, 1, '供货商公平', 1711887730, 1711887730);

-- ----------------------------
-- Table structure for la_shop_order
-- ----------------------------
DROP TABLE IF EXISTS `la_shop_order`;
CREATE TABLE `la_shop_order`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户ID',
  `order_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '订单号',
  `status` tinyint(1) NULL DEFAULT 0 COMMENT '订单状态 0待付款 1待发货 2待收货 3待评价 4已完成 5已取消',
  `pay_type` tinyint(1) NULL DEFAULT NULL COMMENT '支付类型 0支付宝 1微信 2余额支付',
  `total_num` int NULL DEFAULT 0 COMMENT '订单总数',
  `total_price` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '订单总价',
  `pay_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '支付时间',
  `cancel_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '取消时间',
  `finish_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '完成时间',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `delivery_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收货人姓名',
  `delivery_phone` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收货人电话',
  `delivery_address` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收货人地址',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `after_sale_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '退款类型',
  `after_sale_amount` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '退款金额',
  `after_sale_description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '退款说明',
  `image_url_list` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '上传凭证',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '商品订单表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_shop_order
-- ----------------------------
INSERT INTO `la_shop_order` VALUES (6, 1, '2024041915471982601', 6, 0, 1, 5994.00, 1713512899, 0, 0, 1713512892, 1713524325, '张三', '13333333333', '北京市北京市东城区XX路00号', NULL, '1', '5994', 'jsdopsdgjopjs', 'image/20240419/21988a82-639f-4c0b-b873-4cb3251a9285.jpg');
INSERT INTO `la_shop_order` VALUES (8, 1, '2024041919000865016', 3, 0, 1, 5494.00, 1713524420, 0, 0, 1713524415, 1713524458, '张三', '13333333333', '北京市北京市东城区XX路00号', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `la_shop_order` VALUES (9, 1, '2024050311502634483', 0, NULL, 1, 7999.00, 0, 0, 0, 1714708229, 1714708229, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `la_shop_order` VALUES (10, 1, '2024050311580136497', 1, 1, 1, 7989.00, 1714708698, 0, 0, 1714708691, 1714708691, '张三', '18888888888', '北京市北京市海淀区xx路99号', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `la_shop_order` VALUES (11, 1, '2024051513004246326', 0, NULL, 1, 7989.00, 0, 0, 0, 1715749249, 1715749249, '张三', '18888888888', '北京市北京市海淀区xx路99号', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `la_shop_order` VALUES (12, 1, '2024051513011832567', 0, NULL, 1, 5997.00, 0, 0, 0, 1715749284, 1715749284, '张三', '18888888888', '北京市北京市海淀区xx路99号', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `la_shop_order` VALUES (13, 1, '2024051513131905172', 0, NULL, 1, 5989.00, 0, 0, 0, 1715750026, 1715750026, '张三', '18888888888', '北京市北京市朝阳区xx路88号', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `la_shop_order` VALUES (14, 1, '2024051513192014073', 1, 0, 1, 7989.00, 1715750376, 0, 0, 1715750370, 1715750370, '张三', '18888888888', '北京市北京市海淀区xx路99号', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `la_shop_order` VALUES (15, 1, '2024051514275849957', 1, 0, 1, 7989.00, 1715754492, 0, 0, 1715754487, 1715754487, '张三', '18888888888', '北京市北京市海淀区xx路99号', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `la_shop_order` VALUES (16, 1, '2024051514320854528', 1, 0, 1, 6989.00, 1715754763, 0, 0, 1715754745, 1715754745, '张三', '18888888888', '北京市北京市朝阳区xx路88号', NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for la_shop_order_info
-- ----------------------------
DROP TABLE IF EXISTS `la_shop_order_info`;
CREATE TABLE `la_shop_order_info`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `order_id` bigint NULL DEFAULT NULL COMMENT '订单id',
  `order_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '订单号',
  `goods_id` bigint NULL DEFAULT NULL COMMENT '商品id',
  `goods_name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '商品名称',
  `image` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '商品图片',
  `price` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '商品价格',
  `pay_num` int NULL DEFAULT 0 COMMENT '购买数量',
  `is_reply` tinyint(1) NULL DEFAULT 0 COMMENT '是否评价，0-未评价，1-已评价',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `attr_id` int NULL DEFAULT NULL COMMENT '商品属性id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '商品订单详情表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_shop_order_info
-- ----------------------------
INSERT INTO `la_shop_order_info` VALUES (6, 6, '2024041915471982601', 10, 'Apple iPhone 15 256G 黑色 移动联通电信手机 5G全网通手机', 'http://127.0.0.1:8084/api/uploads/image/20240415/5f56ae12-f8d7-4980-94b3-3c29b17a1989.jpg', 5999.00, 1, 0, 1713512892, 1713512892, 3);
INSERT INTO `la_shop_order_info` VALUES (7, 7, '2024041915575986451', 10, 'Apple iPhone 15 256G 黑色 移动联通电信手机 5G全网通手机', 'http://127.0.0.1:8084/api/uploads/image/20240415/5f56ae12-f8d7-4980-94b3-3c29b17a1989.jpg', 7999.00, 1, 0, 1713513488, 1713513488, 1);
INSERT INTO `la_shop_order_info` VALUES (8, 8, '2024041919000865016', 10, 'Apple iPhone 15 256G 黑色 移动联通电信手机 5G全网通手机', 'http://127.0.0.1:8084/api/uploads/image/20240415/5f56ae12-f8d7-4980-94b3-3c29b17a1989.jpg', 5499.00, 1, 0, 1713524415, 1713524415, NULL);
INSERT INTO `la_shop_order_info` VALUES (9, 9, '2024050311502634483', 8, 'Apple iPad Pro 12.9英寸平板电脑 2022年款 256G WLAN版 M2芯片 Liquid视网膜XDR屏 MNXR3CH/A 深空灰色', 'http://127.0.0.1:8084/api/uploads/image/20240415/2ec06d29-3a5c-4c48-8723-6450bac923cc.jpg', 7999.00, 1, 0, 1714708229, 1714708229, NULL);
INSERT INTO `la_shop_order_info` VALUES (10, 10, '2024050311580136497', 8, 'Apple iPad Pro 12.9英寸平板电脑 2022年款 256G WLAN版 M2芯片 Liquid视网膜XDR屏 MNXR3CH/A 深空灰色', 'http://127.0.0.1:8084/api/uploads/image/20240415/2ec06d29-3a5c-4c48-8723-6450bac923cc.jpg', 7999.00, 1, 0, 1714708691, 1714708691, NULL);
INSERT INTO `la_shop_order_info` VALUES (11, 11, '2024051513004246326', 10, 'Apple iPhone 15 256G 黑色 移动联通电信手机 5G全网通手机', 'http://127.0.0.1:8084/api/uploads/image/20240415/5f56ae12-f8d7-4980-94b3-3c29b17a1989.jpg', 7999.00, 1, 0, 1715749249, 1715749249, 1);
INSERT INTO `la_shop_order_info` VALUES (12, 12, '2024051513011832567', 8, 'Apple iPad Pro 12.9英寸平板电脑 2022年款 256G WLAN版 M2芯片 Liquid视网膜XDR屏 MNXR3CH/A 深空灰色', 'http://127.0.0.1:8084/api/uploads/image/20240415/2ec06d29-3a5c-4c48-8723-6450bac923cc.jpg', 5999.00, 1, 0, 1715749284, 1715749284, NULL);
INSERT INTO `la_shop_order_info` VALUES (13, 13, '2024051513131905172', 10, 'Apple iPhone 15 256G 黑色 移动联通电信手机 5G全网通手机', 'http://127.0.0.1:8084/api/uploads/image/20240415/5f56ae12-f8d7-4980-94b3-3c29b17a1989.jpg', 5999.00, 1, 0, 1715750026, 1715750026, 3);
INSERT INTO `la_shop_order_info` VALUES (14, 14, '2024051513192014073', 8, 'Apple iPad Pro 12.9英寸平板电脑 2022年款 256G WLAN版 M2芯片 Liquid视网膜XDR屏 MNXR3CH/A 深空灰色', 'http://127.0.0.1:8084/api/uploads/image/20240415/2ec06d29-3a5c-4c48-8723-6450bac923cc.jpg', 7999.00, 1, 0, 1715750370, 1715750370, NULL);
INSERT INTO `la_shop_order_info` VALUES (15, 15, '2024051514275849957', 8, 'Apple iPad Pro 12.9英寸平板电脑 2022年款 256G WLAN版 M2芯片 Liquid视网膜XDR屏 MNXR3CH/A 深空灰色', 'http://127.0.0.1:8084/api/uploads/image/20240415/2ec06d29-3a5c-4c48-8723-6450bac923cc.jpg', 7999.00, 1, 0, 1715754487, 1715754487, NULL);
INSERT INTO `la_shop_order_info` VALUES (16, 16, '2024051514320854528', 10, 'Apple iPhone 15 256G 黑色 移动联通电信手机 5G全网通手机', 'http://127.0.0.1:8084/api/uploads/image/20240415/5f56ae12-f8d7-4980-94b3-3c29b17a1989.jpg', 6999.00, 1, 0, 1715754745, 1715754745, 2);

-- ----------------------------
-- Table structure for la_system_auth_admin
-- ----------------------------
DROP TABLE IF EXISTS `la_system_auth_admin`;
CREATE TABLE `la_system_auth_admin`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `role_ids` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '角色主键',
  `dept_ids` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '部门ID',
  `post_ids` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '岗位ID',
  `username` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '用户账号',
  `nickname` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '用户昵称',
  `password` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '用户密码',
  `avatar` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '用户头像',
  `salt` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '加密盐巴',
  `sort` smallint UNSIGNED NOT NULL DEFAULT 0 COMMENT '排序编号',
  `is_multipoint` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '多端登录: 0=否, 1=是',
  `is_disable` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否禁用: 0=否, 1=是',
  `is_delete` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否删除: 0=否, 1=是',
  `last_login_ip` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '最后登录IP',
  `last_login_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '最后登录',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `delete_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统管理成员表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_system_auth_admin
-- ----------------------------
INSERT INTO `la_system_auth_admin` VALUES (1, '0', '1', '', 'admin', 'admin', '4919832b10f1d2133c0f24a7dbe8330e', '/api/static/backend_avatar.png', 'Huku0', 0, 1, 0, 0, '127.0.0.1', 1715744856, 1642321599, 1670376604, 0);
INSERT INTO `la_system_auth_admin` VALUES (2, '1', '', '', 'shop1', '商家1', '04dd8a2401bd20d684ff5bf53ae3d366', '/api/static/backend_avatar.png', 'aCEDq', 0, 1, 0, 1, '', 0, 1713360835, 1713360835, 1713361279);
INSERT INTO `la_system_auth_admin` VALUES (3, '3', '', '', '商家1', 'shop1', '7de03992de241cd0c2e6ca796b3757ff', '/api/static/backend_avatar.png', 'LrEYm', 0, 1, 0, 0, '', 0, 1713361550, 1713361550, 0);

-- ----------------------------
-- Table structure for la_system_auth_dept
-- ----------------------------
DROP TABLE IF EXISTS `la_system_auth_dept`;
CREATE TABLE `la_system_auth_dept`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `pid` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '上级主键',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '部门名称',
  `duty` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '负责人名',
  `mobile` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '联系电话',
  `sort` smallint UNSIGNED NOT NULL DEFAULT 0 COMMENT '排序编号',
  `is_stop` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否禁用: 0=否, 1=是',
  `is_delete` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否删除: 0=否, 1=是',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `delete_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统部门管理表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_system_auth_dept
-- ----------------------------
INSERT INTO `la_system_auth_dept` VALUES (1, 0, '默认部门', 'LikeAdmin', '18327647788', 10, 0, 0, 1649841995, 1660190949, 0);

-- ----------------------------
-- Table structure for la_system_auth_menu
-- ----------------------------
DROP TABLE IF EXISTS `la_system_auth_menu`;
CREATE TABLE `la_system_auth_menu`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `pid` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '上级菜单',
  `menu_type` char(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '权限类型: M=目录，C=菜单，A=按钮',
  `menu_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '菜单名称',
  `menu_icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '菜单图标',
  `menu_sort` smallint UNSIGNED NOT NULL DEFAULT 0 COMMENT '菜单排序',
  `perms` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '权限标识',
  `paths` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '路由地址',
  `component` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '前端组件',
  `selected` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '选中路径',
  `params` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '路由参数',
  `is_cache` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否缓存: 0=否, 1=是',
  `is_show` tinyint UNSIGNED NOT NULL DEFAULT 1 COMMENT '是否显示: 0=否, 1=是',
  `is_disable` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否禁用: 0=否, 1=是',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 865 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统菜单管理表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_system_auth_menu
-- ----------------------------
INSERT INTO `la_system_auth_menu` VALUES (1, 0, 'C', '工作台', 'el-icon-Monitor', 50, 'index:console', 'workbench', 'workbench/index', '', '', 1, 1, 0, 1650341765, 1668672757);
INSERT INTO `la_system_auth_menu` VALUES (100, 0, 'M', '权限管理', 'el-icon-Lock', 44, '', 'permission', '', '', '', 0, 1, 0, 1650341765, 1662626201);
INSERT INTO `la_system_auth_menu` VALUES (101, 100, 'C', '管理员', 'local-icon-wode', 0, 'system:admin:list', 'admin', 'permission/admin/index', '', '', 1, 1, 0, 1650341765, 1663301404);
INSERT INTO `la_system_auth_menu` VALUES (102, 101, 'A', '管理员详情', '', 0, 'system:admin:detail', '', '', '', '', 0, 1, 0, 1650341765, 1660201785);
INSERT INTO `la_system_auth_menu` VALUES (103, 101, 'A', '管理员新增', '', 0, 'system:admin:add', '', '', '', '', 0, 1, 0, 1650341765, 1650341765);
INSERT INTO `la_system_auth_menu` VALUES (104, 101, 'A', '管理员编辑', '', 0, 'system:admin:edit', '', '', '', '', 0, 1, 0, 1650341765, 1650341765);
INSERT INTO `la_system_auth_menu` VALUES (105, 101, 'A', '管理员删除', '', 0, 'system:admin:del', '', '', '', '', 0, 1, 0, 1650341765, 1650341765);
INSERT INTO `la_system_auth_menu` VALUES (106, 101, 'A', '管理员状态', '', 0, 'system:admin:disable', '', '', '', '', 0, 1, 0, 1650341765, 1650341765);
INSERT INTO `la_system_auth_menu` VALUES (110, 100, 'C', '角色管理', 'el-icon-Female', 0, 'system:role:list', 'role', 'permission/role/index', '', '', 1, 1, 0, 1650341765, 1663301451);
INSERT INTO `la_system_auth_menu` VALUES (111, 110, 'A', '角色详情', '', 0, 'system:role:detail', '', '', '', '', 0, 1, 0, 1650341765, 1650341765);
INSERT INTO `la_system_auth_menu` VALUES (112, 110, 'A', '角色新增', '', 0, 'system:role:add', '', '', '', '', 0, 1, 0, 1650341765, 1650341765);
INSERT INTO `la_system_auth_menu` VALUES (113, 110, 'A', '角色编辑', '', 0, 'system:role:edit', '', '', '', '', 0, 1, 0, 1650341765, 1650341765);
INSERT INTO `la_system_auth_menu` VALUES (114, 110, 'A', '角色删除', '', 0, 'system:role:del', '', '', '', '', 0, 1, 0, 1650341765, 1650341765);
INSERT INTO `la_system_auth_menu` VALUES (120, 100, 'C', '菜单管理', 'el-icon-Operation', 0, 'system:menu:list', 'menu', 'permission/menu/index', '', '', 1, 0, 0, 1650341765, 1680340798);
INSERT INTO `la_system_auth_menu` VALUES (121, 120, 'A', '菜单详情', '', 0, 'system:menu:detail', '', '', '', '', 0, 1, 0, 1650341765, 1650341765);
INSERT INTO `la_system_auth_menu` VALUES (122, 120, 'A', '菜单新增', '', 0, 'system:menu:add', '', '', '', '', 0, 1, 0, 1650341765, 1650341765);
INSERT INTO `la_system_auth_menu` VALUES (123, 120, 'A', '菜单编辑', '', 0, 'system:menu:edit', '', '', '', '', 0, 1, 0, 1650341765, 1650341765);
INSERT INTO `la_system_auth_menu` VALUES (124, 120, 'A', '菜单删除', '', 0, 'system:menu:del', '', '', '', '', 0, 1, 0, 1650341765, 1650341765);
INSERT INTO `la_system_auth_menu` VALUES (130, 0, 'M', '组织管理', 'el-icon-OfficeBuilding', 45, '', 'organization', '', '', '', 0, 0, 0, 1650341765, 1700643608);
INSERT INTO `la_system_auth_menu` VALUES (131, 130, 'C', '部门管理', 'el-icon-Coordinate', 0, 'system:dept:list', 'department', 'organization/department/index', '', '', 1, 1, 0, 1650341765, 1660201994);
INSERT INTO `la_system_auth_menu` VALUES (132, 131, 'A', '部门详情', '', 0, 'system:dept:detail', '', '', '', '', 0, 1, 0, 1650341765, 1650341765);
INSERT INTO `la_system_auth_menu` VALUES (133, 131, 'A', '部门新增', '', 0, 'system:dept:add', '', '', '', '', 0, 1, 0, 1650341765, 1650341765);
INSERT INTO `la_system_auth_menu` VALUES (134, 131, 'A', '部门编辑', '', 0, 'system:dept:edit', '', '', '', '', 0, 1, 0, 1650341765, 1650341765);
INSERT INTO `la_system_auth_menu` VALUES (135, 131, 'A', '部门删除', '', 0, 'system:dept:del', '', '', '', '', 0, 1, 0, 1650341765, 1650341765);
INSERT INTO `la_system_auth_menu` VALUES (140, 130, 'C', '岗位管理', 'el-icon-PriceTag', 0, 'system:post:list', 'post', 'organization/post/index', '', '', 1, 1, 0, 1650341765, 1660202057);
INSERT INTO `la_system_auth_menu` VALUES (141, 140, 'A', '岗位详情', '', 0, 'system:post:detail', '', '', '', '', 0, 1, 0, 1650341765, 1650341765);
INSERT INTO `la_system_auth_menu` VALUES (142, 140, 'A', '岗位新增', '', 0, 'system:post:add', '', '', '', '', 0, 1, 0, 1650341765, 1650341765);
INSERT INTO `la_system_auth_menu` VALUES (143, 140, 'A', '岗位编辑', '', 0, 'system:post:edit', '', '', '', '', 0, 1, 0, 1650341765, 1650341765);
INSERT INTO `la_system_auth_menu` VALUES (144, 140, 'A', '岗位删除', '', 0, 'system:post:del', '', '', '', '', 0, 1, 0, 1650341765, 1650341765);
INSERT INTO `la_system_auth_menu` VALUES (500, 0, 'M', '系统设置', 'el-icon-Setting', 0, '', 'setting', '', '', '', 0, 0, 0, 1650341765, 1711858587);
INSERT INTO `la_system_auth_menu` VALUES (501, 0, 'M', '网站设置', 'el-icon-Basketball', 10, '', 'website', '', '', '', 0, 1, 0, 1650341765, 1711858578);
INSERT INTO `la_system_auth_menu` VALUES (502, 501, 'C', '网站信息', '', 0, 'setting:website:detail', 'information', 'setting/website/information', '', '', 0, 1, 0, 1650341765, 1660202218);
INSERT INTO `la_system_auth_menu` VALUES (503, 502, 'A', '保存配置', '', 0, 'setting:website:save', '', '', '', '', 0, 0, 0, 1650341765, 1650341765);
INSERT INTO `la_system_auth_menu` VALUES (510, 501, 'C', '政策协议', '', 0, 'setting:protocol:detail', 'protocol', 'setting/website/protocol', '', '', 0, 1, 0, 1660027606, 1660202312);
INSERT INTO `la_system_auth_menu` VALUES (511, 510, 'A', '协议保存', '', 0, 'setting:protocol:save', '', '', '', '', 0, 0, 0, 1660027606, 1663670865);
INSERT INTO `la_system_auth_menu` VALUES (515, 600, 'C', '字典管理', 'el-icon-Box', 0, 'setting:dict:type:list', 'dict', 'setting/dict/type/index', '', '', 0, 1, 0, 1660035436, 1663226087);
INSERT INTO `la_system_auth_menu` VALUES (516, 515, 'A', '字典类型新增', '', 0, 'setting:dict:type:add', '', '', '', '', 0, 1, 0, 1660202761, 1660202761);
INSERT INTO `la_system_auth_menu` VALUES (517, 515, 'A', '字典类型编辑', '', 0, 'setting:dict:type:edit', '', '', '', '', 0, 1, 0, 1660202842, 1660202842);
INSERT INTO `la_system_auth_menu` VALUES (518, 515, 'A', '字典类型删除', '', 0, 'setting:dict:type:del', '', '', '', '', 0, 1, 0, 1660202903, 1660202903);
INSERT INTO `la_system_auth_menu` VALUES (519, 600, 'C', '字典数据管理', '', 0, 'setting:dict:data:list', 'dict/data', 'setting/dict/data/index', '/dev_tools/dict', '', 0, 0, 0, 1660202948, 1663309252);
INSERT INTO `la_system_auth_menu` VALUES (520, 515, 'A', '字典数据新增', '', 0, 'setting:dict:data:add', '', '', '', '', 0, 1, 0, 1660203117, 1660203117);
INSERT INTO `la_system_auth_menu` VALUES (521, 515, 'A', '字典数据编辑', '', 0, 'setting:dict:data:edit', '', '', '', '', 0, 1, 0, 1660203142, 1660203142);
INSERT INTO `la_system_auth_menu` VALUES (522, 515, 'A', '字典数据删除', '', 0, 'setting:dict:data:del', '', '', '', '', 0, 1, 0, 1660203159, 1660203159);
INSERT INTO `la_system_auth_menu` VALUES (550, 500, 'M', '系统维护', 'el-icon-SetUp', 0, '', 'system', '', '', '', 0, 0, 0, 1650341765, 1700643511);
INSERT INTO `la_system_auth_menu` VALUES (551, 550, 'C', '系统环境', '', 0, 'monitor:server', 'environment', 'setting/system/environment', '', '', 0, 1, 0, 1650341765, 1650341765);
INSERT INTO `la_system_auth_menu` VALUES (552, 550, 'C', '系统缓存', '', 0, 'monitor:cache', 'cache', 'setting/system/cache', '', '', 0, 1, 0, 1650341765, 1650341765);
INSERT INTO `la_system_auth_menu` VALUES (553, 550, 'C', '系统日志', '', 0, 'system:log:operate', 'journal', 'setting/system/journal', '', '', 0, 1, 0, 1650341765, 1650341765);
INSERT INTO `la_system_auth_menu` VALUES (554, 550, 'C', '登录日志', '', 0, 'system:log:login', 'login_log', 'setting/system/login_log', '', '', 0, 1, 0, 1673942795, 1673942795);
INSERT INTO `la_system_auth_menu` VALUES (555, 500, 'C', '存储设置', 'el-icon-FolderOpened', 6, 'setting:storage:list', 'storage', 'setting/storage/index', '', '', 0, 0, 0, 1650341765, 1700643516);
INSERT INTO `la_system_auth_menu` VALUES (556, 555, 'A', '保存配置', '', 0, 'setting:storage:edit', '', '', '', '', 0, 1, 0, 1650341765, 1650341765);
INSERT INTO `la_system_auth_menu` VALUES (600, 0, 'M', '开发工具', 'el-icon-EditPen', 0, '', 'dev_tools', '', '', '', 0, 0, 0, 1660027606, 1664335701);
INSERT INTO `la_system_auth_menu` VALUES (610, 600, 'C', '代码生成器', 'el-icon-DocumentAdd', 0, 'gen:list', 'code', 'dev_tools/code/index', '', '', 0, 1, 0, 1660028954, 1660532510);
INSERT INTO `la_system_auth_menu` VALUES (611, 610, 'A', '导入数据表', '', 0, 'gen:importTable', '', '', '', '', 0, 1, 0, 1660532389, 1660532389);
INSERT INTO `la_system_auth_menu` VALUES (612, 610, 'A', '生成代码', '', 0, 'gen:genCode', '', '', '', '', 0, 1, 0, 1660532421, 1660532421);
INSERT INTO `la_system_auth_menu` VALUES (613, 610, 'A', '下载代码', '', 0, 'gen:downloadCode', '', '', '', '', 0, 1, 0, 1660532437, 1660532437);
INSERT INTO `la_system_auth_menu` VALUES (614, 610, 'A', '预览代码', '', 0, 'gen:previewCode', '', '', '', '', 0, 1, 0, 1660532549, 1660532549);
INSERT INTO `la_system_auth_menu` VALUES (616, 610, 'A', '同步表结构', '', 0, 'gen:syncTable', '', '', '', '', 0, 1, 0, 1660532781, 1660532781);
INSERT INTO `la_system_auth_menu` VALUES (617, 610, 'A', '删除数据表', '', 0, 'gen:delTable', '', '', '', '', 0, 1, 0, 1660532800, 1660532800);
INSERT INTO `la_system_auth_menu` VALUES (618, 610, 'A', '数据表详情', '', 0, 'gen:detail', '', '', '', '', 0, 1, 0, 1660532964, 1660532977);
INSERT INTO `la_system_auth_menu` VALUES (700, 0, 'M', '素材管理', 'el-icon-Picture', 43, '', 'material', '', '', '', 0, 1, 0, 1660203293, 1663300847);
INSERT INTO `la_system_auth_menu` VALUES (701, 700, 'C', '素材中心', 'el-icon-PictureRounded', 0, '', 'index', 'material/index', '', '', 0, 1, 0, 1660203402, 1663301493);
INSERT INTO `la_system_auth_menu` VALUES (703, 0, 'M', '文章资讯', 'el-icon-ChatLineSquare', 49, '', 'article', '', '', '', 0, 1, 0, 1661757636, 1664416659);
INSERT INTO `la_system_auth_menu` VALUES (704, 703, 'C', '文章管理', 'el-icon-ChatDotSquare', 3, 'article:list', 'lists', 'article/lists/index', '', '', 1, 1, 0, 1661757743, 1663658220);
INSERT INTO `la_system_auth_menu` VALUES (705, 703, 'C', '文章栏目', 'el-icon-CollectionTag', 0, 'article:cate:list', 'column', 'article/column/index', '', '', 1, 1, 0, 1661759218, 1663578137);
INSERT INTO `la_system_auth_menu` VALUES (706, 0, 'M', '渠道设置', 'el-icon-Message', 46, '', 'channel', '', '', '', 0, 1, 0, 1661767630, 1664416682);
INSERT INTO `la_system_auth_menu` VALUES (710, 706, 'C', '微信小程序', 'local-icon-qudao_xiaochengxu', 0, 'channel:mp:detail', 'weapp', 'channel/weapp', '', '', 0, 1, 0, 1661823746, 1673248286);
INSERT INTO `la_system_auth_menu` VALUES (712, 0, 'M', '会员管理', 'el-icon-User', 48, '', 'consumer', '', '', '', 0, 1, 0, 1661832966, 1700643976);
INSERT INTO `la_system_auth_menu` VALUES (713, 712, 'C', '会员列表', 'el-icon-User', 0, 'user:list', 'lists', 'consumer/lists/index', '', '', 0, 1, 0, 1661839365, 1700643991);
INSERT INTO `la_system_auth_menu` VALUES (714, 714, 'A', '用户编辑', '', 0, 'user:edit', 'detail', 'consumer/lists/detail', '/consumer/lists', '', 0, 0, 0, 1661840502, 1662627718);
INSERT INTO `la_system_auth_menu` VALUES (715, 600, 'C', '编辑数据表', '', 0, 'gen:editTable', 'code/edit', 'dev_tools/code/edit', '/dev_tools/code', '', 0, 0, 0, 1661843525, 1661843615);
INSERT INTO `la_system_auth_menu` VALUES (716, 705, 'A', '栏目详情', '', 0, 'article:cate:detail', 'lists/edit', 'article/lists/edit', '/article/lists', '', 0, 0, 0, 1661844126, 1662626009);
INSERT INTO `la_system_auth_menu` VALUES (717, 0, 'M', '装修管理', 'el-icon-Brush', 47, '', 'decoration', '', '', '', 0, 1, 0, 1661845634, 1664416675);
INSERT INTO `la_system_auth_menu` VALUES (718, 717, 'C', '页面装修', 'el-icon-CopyDocument', 0, 'decorate:pages:detail', 'pages', 'decoration/pages/index', '', '', 0, 1, 0, 1661845678, 1663294313);
INSERT INTO `la_system_auth_menu` VALUES (719, 717, 'C', '底部导航', 'el-icon-Position', 0, 'decorate:tabbar:detail', 'tabbar', 'decoration/tabbar', '', '', 0, 1, 0, 1661845811, 1663294354);
INSERT INTO `la_system_auth_menu` VALUES (720, 794, 'M', '消息通知', 'el-icon-Message', 9, '', 'message', '', '', '', 0, 0, 0, 1661848742, 1700643524);
INSERT INTO `la_system_auth_menu` VALUES (721, 720, 'C', '通知设置', '', 0, 'setting:notice:list', 'notice', 'message/notice/index', '', '', 0, 0, 0, 1661848772, 1700643539);
INSERT INTO `la_system_auth_menu` VALUES (722, 720, 'C', '通知详情', '', 0, 'setting:notice:detail', 'notice/edit', 'message/notice/edit', '/setting/message/notice', '', 0, 0, 0, 1661848944, 1700643543);
INSERT INTO `la_system_auth_menu` VALUES (723, 720, 'C', '短信设置', '', 0, 'setting:sms:list', 'short_letter', 'message/short_letter/index', '', '', 0, 0, 0, 1661848995, 1700643547);
INSERT INTO `la_system_auth_menu` VALUES (724, 500, 'M', '用户设置', 'local-icon-keziyuyue', 8, '', 'user', '', '', '', 0, 0, 0, 1662455407, 1663301570);
INSERT INTO `la_system_auth_menu` VALUES (725, 724, 'C', '用户设置', '', 0, 'setting:user:detail', 'setup', 'setting/user/setup', '', '', 0, 1, 0, 1662455555, 1663312225);
INSERT INTO `la_system_auth_menu` VALUES (726, 724, 'C', '登录注册', '', 0, 'setting:login:detail', 'login_register', 'setting/user/login_register', '', '', 0, 1, 0, 1662456475, 1663312263);
INSERT INTO `la_system_auth_menu` VALUES (728, 500, 'C', '热门搜索', 'el-icon-Search', 7, 'setting:search:detail', 'search', 'setting/search/index', '', '', 0, 0, 0, 1662540429, 1663312392);
INSERT INTO `la_system_auth_menu` VALUES (730, 704, 'A', '文章新增', '', 0, 'article:add', '', '', '', '', 0, 1, 0, 1662625870, 1662625870);
INSERT INTO `la_system_auth_menu` VALUES (732, 704, 'A', '文章删除', '', 0, 'article:del', '', '', '', '', 0, 1, 0, 1662625894, 1662625894);
INSERT INTO `la_system_auth_menu` VALUES (733, 704, 'A', '文章状态', '', 0, 'article:change', '', '', '', '', 0, 1, 0, 1662625909, 1662625909);
INSERT INTO `la_system_auth_menu` VALUES (734, 705, 'A', '栏目新增', '', 0, 'article:cate:add', '', '', '', '', 0, 1, 0, 1662626024, 1662626024);
INSERT INTO `la_system_auth_menu` VALUES (735, 705, 'A', '栏目编辑', '', 0, 'article:cate:edit', '', '', '', '', 0, 1, 0, 1662626044, 1662626044);
INSERT INTO `la_system_auth_menu` VALUES (736, 705, 'A', '栏目删除', '', 0, 'article:cate:del', '', '', '', '', 0, 1, 0, 1662626060, 1662626060);
INSERT INTO `la_system_auth_menu` VALUES (737, 705, 'A', '栏目状态', '', 0, 'article:cate:change', '', '', '', '', 0, 1, 0, 1662626077, 1662626077);
INSERT INTO `la_system_auth_menu` VALUES (738, 704, 'A', '文章编辑', '', 0, 'article:edit', 'lists/edit', 'article/lists/edit', '', '', 0, 0, 0, 1662626554, 1663309550);
INSERT INTO `la_system_auth_menu` VALUES (739, 712, 'C', '会员详情', '', 0, 'user:detail', 'detail', 'consumer/lists/detail', '/consumer/lists', '', 0, 0, 0, 1662628049, 1700643998);
INSERT INTO `la_system_auth_menu` VALUES (740, 739, 'A', '会员编辑', '', 0, 'user:edit', '', '', '', '', 0, 1, 0, 1662628085, 1700644007);
INSERT INTO `la_system_auth_menu` VALUES (741, 721, 'A', '设置保存', '', 0, 'setting:notice:save', '', '', '', '', 0, 1, 0, 1662638049, 1662638049);
INSERT INTO `la_system_auth_menu` VALUES (742, 723, 'A', '短信详情', '', 0, 'setting:sms:detail', '', '', '', '', 0, 1, 0, 1662638180, 1662638180);
INSERT INTO `la_system_auth_menu` VALUES (743, 723, 'A', '保存设置', '', 0, 'setting:sms:save', '', '', '', '', 0, 1, 0, 1662638196, 1662638196);
INSERT INTO `la_system_auth_menu` VALUES (745, 710, 'A', '设置保存', '', 0, 'channel:mp:detail', '', '', '', '', 0, 1, 0, 1662638359, 1662638359);
INSERT INTO `la_system_auth_menu` VALUES (753, 718, 'A', '保存', '', 0, 'decorate:pages:save', '', '', '', '', 0, 1, 0, 1663236648, 1663236648);
INSERT INTO `la_system_auth_menu` VALUES (754, 719, 'A', '保存', '', 0, 'decorate:tabbar:save', '', '', '', '', 0, 1, 0, 1663236675, 1663236675);
INSERT INTO `la_system_auth_menu` VALUES (755, 704, 'A', '文章详情', '', 0, 'article:detail', '', '', '', '', 0, 1, 0, 1663310241, 1663310252);
INSERT INTO `la_system_auth_menu` VALUES (758, 725, 'A', '保存', '', 0, 'setting:user:save', '', '', '', '', 0, 1, 0, 1663312193, 1663312193);
INSERT INTO `la_system_auth_menu` VALUES (759, 726, 'A', '保存', '', 0, 'setting:login:save', '', '', '', '', 0, 1, 0, 1663312289, 1663312289);
INSERT INTO `la_system_auth_menu` VALUES (760, 728, 'A', '保存', '', 0, 'setting:search:save', '', '', '', '', 0, 1, 0, 1663312423, 1663312423);
INSERT INTO `la_system_auth_menu` VALUES (774, 610, 'A', '导入数据表列表', '', 0, 'gen:db', '', '', '', '', 1, 1, 0, 1665646316, 1665646316);
INSERT INTO `la_system_auth_menu` VALUES (775, 703, 'C', '文章添加/编辑', '', 0, 'article:add/edit', 'lists/edit', 'article/lists/edit', '/article/lists', '', 0, 0, 0, 1668677477, 1668677477);
INSERT INTO `la_system_auth_menu` VALUES (776, 550, 'C', '定时任务', '', 0, 'crontab:list', 'scheduled_task', 'setting/system/scheduled_task/index', '', '', 0, 1, 0, 1669964588, 1669964598);
INSERT INTO `la_system_auth_menu` VALUES (777, 550, 'C', '定时任务添加/编辑', '', 0, 'crontab/add:edit', 'scheduled_task/edit', 'setting/system/scheduled_task/edit', '/setting/system/scheduled_task', '', 0, 0, 0, 1669965065, 1669965660);
INSERT INTO `la_system_auth_menu` VALUES (789, 500, 'M', '支付设置', 'local-icon-fukuan', 0, '', 'pay', '', '', '', 0, 0, 0, 1680082358, 1700643520);
INSERT INTO `la_system_auth_menu` VALUES (790, 789, 'C', '支付方式', '', 0, 'setting:payment:method', 'method', 'setting/pay/method/index', '', '', 0, 1, 0, 1680082434, 1680082434);
INSERT INTO `la_system_auth_menu` VALUES (791, 790, 'A', '保存', '', 0, 'setting:payment:editMethod', '', '', '', '', 0, 1, 0, 1680082473, 1680082473);
INSERT INTO `la_system_auth_menu` VALUES (792, 789, 'C', '支付配置', '', 0, 'setting:payment:list', 'config', 'setting/pay/config/index', '', '', 0, 1, 0, 1680083681, 1680083681);
INSERT INTO `la_system_auth_menu` VALUES (793, 792, 'A', '配置', '', 0, 'setting:payment:editConfig', '', '', '', '', 0, 1, 0, 1680083734, 1680083734);
INSERT INTO `la_system_auth_menu` VALUES (804, 0, 'M', '商城', 'el-icon-Shop', 48, '', 'shop', '', '', '', 0, 1, 0, 1700983571, 1701064313);
INSERT INTO `la_system_auth_menu` VALUES (805, 804, 'C', '商品订单管理', '', 97, 'order:list', 'order', 'order/index', '', '', 0, 1, 0, 1701062260, 1701064402);
INSERT INTO `la_system_auth_menu` VALUES (806, 805, 'A', '商品订单管理详情', '', 0, 'order:detail', '', '', '', '', 0, 1, 0, 1701062260, 1701062260);
INSERT INTO `la_system_auth_menu` VALUES (807, 805, 'A', '商品订单管理新增', '', 0, 'order:add', '', '', '', '', 0, 1, 0, 1701062260, 1701062260);
INSERT INTO `la_system_auth_menu` VALUES (808, 805, 'A', '商品订单管理编辑', '', 0, 'order:edit', '', '', '', '', 0, 1, 0, 1701062260, 1701062260);
INSERT INTO `la_system_auth_menu` VALUES (809, 805, 'A', '商品订单管理删除', '', 0, 'order:del', '', '', '', '', 0, 1, 0, 1701062260, 1701062260);
INSERT INTO `la_system_auth_menu` VALUES (810, 804, 'C', '评价管理', '', 0, 'appraise:list', 'appraise', 'appraise/index', '', '', 0, 1, 0, 1701062397, 1701062397);
INSERT INTO `la_system_auth_menu` VALUES (811, 810, 'A', '评价管理详情', '', 0, 'appraise:detail', '', '', '', '', 0, 1, 0, 1701062397, 1701062397);
INSERT INTO `la_system_auth_menu` VALUES (812, 810, 'A', '评价管理新增', '', 0, 'appraise:add', '', '', '', '', 0, 1, 0, 1701062397, 1701062397);
INSERT INTO `la_system_auth_menu` VALUES (813, 810, 'A', '评价管理编辑', '', 0, 'appraise:edit', '', '', '', '', 0, 1, 0, 1701062397, 1701062397);
INSERT INTO `la_system_auth_menu` VALUES (814, 810, 'A', '评价管理删除', '', 0, 'appraise:del', '', '', '', '', 0, 1, 0, 1701062397, 1701062397);
INSERT INTO `la_system_auth_menu` VALUES (815, 804, 'C', '商品分类管理', '', 98, 'category:list', 'category', 'category/index', '', '', 0, 1, 0, 1701062397, 1701064379);
INSERT INTO `la_system_auth_menu` VALUES (816, 815, 'A', '商品分类管理详情', '', 0, 'category:detail', '', '', '', '', 0, 1, 0, 1701062397, 1701062397);
INSERT INTO `la_system_auth_menu` VALUES (817, 815, 'A', '商品分类管理新增', '', 0, 'category:add', '', '', '', '', 0, 1, 0, 1701062397, 1701062397);
INSERT INTO `la_system_auth_menu` VALUES (818, 815, 'A', '商品分类管理编辑', '', 0, 'category:edit', '', '', '', '', 0, 1, 0, 1701062397, 1701062397);
INSERT INTO `la_system_auth_menu` VALUES (819, 815, 'A', '商品分类管理删除', '', 0, 'category:del', '', '', '', '', 0, 1, 0, 1701062397, 1701062397);
INSERT INTO `la_system_auth_menu` VALUES (825, 804, 'C', '商品收藏管理', '', 96, 'collect:list', 'collect', 'collect/index', '', '', 0, 0, 0, 1701062397, 1701064392);
INSERT INTO `la_system_auth_menu` VALUES (826, 825, 'A', '商品收藏管理详情', '', 0, 'collect:detail', '', '', '', '', 0, 1, 0, 1701062397, 1701062397);
INSERT INTO `la_system_auth_menu` VALUES (827, 825, 'A', '商品收藏管理新增', '', 0, 'collect:add', '', '', '', '', 0, 1, 0, 1701062397, 1701062397);
INSERT INTO `la_system_auth_menu` VALUES (828, 825, 'A', '商品收藏管理编辑', '', 0, 'collect:edit', '', '', '', '', 0, 1, 0, 1701062397, 1701062397);
INSERT INTO `la_system_auth_menu` VALUES (829, 825, 'A', '商品收藏管理删除', '', 0, 'collect:del', '', '', '', '', 0, 1, 0, 1701062397, 1701062397);
INSERT INTO `la_system_auth_menu` VALUES (830, 804, 'C', '商品管理', '', 99, 'goods:list', 'goods', 'goods/index', '', '', 0, 1, 0, 1701062397, 1701064339);
INSERT INTO `la_system_auth_menu` VALUES (831, 830, 'A', '商品管理详情', '', 0, 'goods:detail', '', '', '', '', 0, 1, 0, 1701062397, 1701062397);
INSERT INTO `la_system_auth_menu` VALUES (832, 830, 'A', '商品管理新增', '', 0, 'goods:add', '', '', '', '', 0, 1, 0, 1701062397, 1701062397);
INSERT INTO `la_system_auth_menu` VALUES (833, 830, 'A', '商品管理编辑', '', 0, 'goods:edit', '', '', '', '', 0, 1, 0, 1701062397, 1701062397);
INSERT INTO `la_system_auth_menu` VALUES (834, 830, 'A', '商品管理删除', '', 0, 'goods:del', '', '', '', '', 0, 1, 0, 1701062397, 1701062397);
INSERT INTO `la_system_auth_menu` VALUES (835, 804, 'C', '留言管理', '', 0, 'message:list', 'message', 'message/index', '', '', 0, 1, 0, 1701062397, 1701062397);
INSERT INTO `la_system_auth_menu` VALUES (836, 835, 'A', '留言管理详情', '', 0, 'message:detail', '', '', '', '', 0, 1, 0, 1701062397, 1701062397);
INSERT INTO `la_system_auth_menu` VALUES (837, 835, 'A', '留言管理新增', '', 0, 'message:add', '', '', '', '', 0, 1, 0, 1701062397, 1701062397);
INSERT INTO `la_system_auth_menu` VALUES (838, 835, 'A', '留言管理编辑', '', 0, 'message:edit', '', '', '', '', 0, 1, 0, 1701062397, 1701062397);
INSERT INTO `la_system_auth_menu` VALUES (839, 835, 'A', '留言管理删除', '', 0, 'message:del', '', '', '', '', 0, 1, 0, 1701062397, 1701062397);
INSERT INTO `la_system_auth_menu` VALUES (840, 804, 'C', '用户地址管理', '', 0, 'address:list', 'address', 'address/index', '', '', 0, 1, 0, 1703568246, 1703568246);
INSERT INTO `la_system_auth_menu` VALUES (841, 840, 'A', '用户地址管理详情', '', 0, 'address:detail', '', '', '', '', 0, 1, 0, 1703568246, 1703568246);
INSERT INTO `la_system_auth_menu` VALUES (842, 840, 'A', '用户地址管理新增', '', 0, 'address:add', '', '', '', '', 0, 1, 0, 1703568246, 1703568246);
INSERT INTO `la_system_auth_menu` VALUES (843, 840, 'A', '用户地址管理编辑', '', 0, 'address:edit', '', '', '', '', 0, 1, 0, 1703568246, 1703568246);
INSERT INTO `la_system_auth_menu` VALUES (844, 840, 'A', '用户地址管理删除', '', 0, 'address:del', '', '', '', '', 0, 1, 0, 1703568246, 1703568246);
INSERT INTO `la_system_auth_menu` VALUES (845, 804, 'C', '商品规格管理', '', 0, 'spec:list', 'spec', 'spec/index', '', '', 0, 1, 0, 1713374461, 1713374461);
INSERT INTO `la_system_auth_menu` VALUES (846, 845, 'A', '商品规格管理详情', '', 0, 'spec:detail', '', '', '', '', 0, 1, 0, 1713374461, 1713374461);
INSERT INTO `la_system_auth_menu` VALUES (847, 845, 'A', '商品规格管理新增', '', 0, 'spec:add', '', '', '', '', 0, 1, 0, 1713374461, 1713374461);
INSERT INTO `la_system_auth_menu` VALUES (848, 845, 'A', '商品规格管理编辑', '', 0, 'spec:edit', '', '', '', '', 0, 1, 0, 1713374461, 1713374461);
INSERT INTO `la_system_auth_menu` VALUES (849, 845, 'A', '商品规格管理删除', '', 0, 'spec:del', '', '', '', '', 0, 1, 0, 1713374461, 1713374461);
INSERT INTO `la_system_auth_menu` VALUES (855, 804, 'C', '优惠券管理', '', 0, 'coupon:list', 'coupon', 'coupon/index', '', '', 0, 1, 0, 1713374461, 1713374461);
INSERT INTO `la_system_auth_menu` VALUES (856, 855, 'A', '优惠券管理详情', '', 0, 'coupon:detail', '', '', '', '', 0, 1, 0, 1713374461, 1713374461);
INSERT INTO `la_system_auth_menu` VALUES (857, 855, 'A', '优惠券管理新增', '', 0, 'coupon:add', '', '', '', '', 0, 1, 0, 1713374461, 1713374461);
INSERT INTO `la_system_auth_menu` VALUES (858, 855, 'A', '优惠券管理编辑', '', 0, 'coupon:edit', '', '', '', '', 0, 1, 0, 1713374461, 1713374461);
INSERT INTO `la_system_auth_menu` VALUES (859, 855, 'A', '优惠券管理删除', '', 0, 'coupon:del', '', '', '', '', 0, 1, 0, 1713374461, 1713374461);
INSERT INTO `la_system_auth_menu` VALUES (860, 804, 'C', '商品活动管理', '', 0, 'activity:list', 'activity', 'activity/index', '', '', 0, 1, 0, 1713374631, 1713374631);
INSERT INTO `la_system_auth_menu` VALUES (861, 860, 'A', '商品活动管理详情', '', 0, 'activity:detail', '', '', '', '', 0, 1, 0, 1713374631, 1713374631);
INSERT INTO `la_system_auth_menu` VALUES (862, 860, 'A', '商品活动管理新增', '', 0, 'activity:add', '', '', '', '', 0, 1, 0, 1713374631, 1713374631);
INSERT INTO `la_system_auth_menu` VALUES (863, 860, 'A', '商品活动管理编辑', '', 0, 'activity:edit', '', '', '', '', 0, 1, 0, 1713374631, 1713374631);
INSERT INTO `la_system_auth_menu` VALUES (864, 860, 'A', '商品活动管理删除', '', 0, 'activity:del', '', '', '', '', 0, 1, 0, 1713374631, 1713374631);

-- ----------------------------
-- Table structure for la_system_auth_perm
-- ----------------------------
DROP TABLE IF EXISTS `la_system_auth_perm`;
CREATE TABLE `la_system_auth_perm`  (
  `id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '主键',
  `role_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '角色ID',
  `menu_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '菜单ID',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统角色菜单表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_system_auth_perm
-- ----------------------------
INSERT INTO `la_system_auth_perm` VALUES ('02da6065ce47153f871ee2eae92b59bd', 3, 738);
INSERT INTO `la_system_auth_perm` VALUES ('0737c343d1458c88d95fa5aa143552d4', 3, 864);
INSERT INTO `la_system_auth_perm` VALUES ('0ec1ca19dd99793607cb3eb9e549f204', 3, 733);
INSERT INTO `la_system_auth_perm` VALUES ('1294f1754b2ce2013e054860a8e262b0', 3, 834);
INSERT INTO `la_system_auth_perm` VALUES ('131bf1b7d6e5bedfa1d0a30b98dabbd7', 3, 804);
INSERT INTO `la_system_auth_perm` VALUES ('1c136ead78cf073fed39d8c30256ba81', 3, 106);
INSERT INTO `la_system_auth_perm` VALUES ('211adfa0ef4431dc7af1ffb718951463', 3, 806);
INSERT INTO `la_system_auth_perm` VALUES ('24be319ea5a77b76cc6682c4fa4dd26a', 3, 838);
INSERT INTO `la_system_auth_perm` VALUES ('26d43fde193809c30ca86b33b8da92a7', 3, 837);
INSERT INTO `la_system_auth_perm` VALUES ('2711c1c9e5a638db8bb0dfbbaccf8aa2', 3, 805);
INSERT INTO `la_system_auth_perm` VALUES ('2dc53158152141081d2f6740001b4530', 3, 705);
INSERT INTO `la_system_auth_perm` VALUES ('2e549add839b68392aacbf7da607f740', 3, 840);
INSERT INTO `la_system_auth_perm` VALUES ('3358606e19a67d173db6035d9695dcde', 3, 815);
INSERT INTO `la_system_auth_perm` VALUES ('37b45e92b388c3b762174544c680fa20', 3, 716);
INSERT INTO `la_system_auth_perm` VALUES ('382a23ca32b6c2de60ae03732c84b0a1', 3, 1);
INSERT INTO `la_system_auth_perm` VALUES ('3a78f4fc708920687e1380a1b6fae389', 3, 849);
INSERT INTO `la_system_auth_perm` VALUES ('40a0f1d0f026b0574ccbd2520aaf4daf', 3, 102);
INSERT INTO `la_system_auth_perm` VALUES ('40d98c4721ebc3bde483f8be8f701b15', 3, 839);
INSERT INTO `la_system_auth_perm` VALUES ('491ef0d0a3f6aa80df29f1159db67c36', 3, 827);
INSERT INTO `la_system_auth_perm` VALUES ('4a9b71667873093e5c375038de3326e1', 3, 732);
INSERT INTO `la_system_auth_perm` VALUES ('4a9c2556cd44492135dc87511e9ce202', 3, 814);
INSERT INTO `la_system_auth_perm` VALUES ('51f9cf553e9a33b0987e926d565771a9', 3, 811);
INSERT INTO `la_system_auth_perm` VALUES ('52e64fae986ca4cacc1ec0700127b8ac', 3, 736);
INSERT INTO `la_system_auth_perm` VALUES ('5798ea5f56dc9a13f54c6a03b274a27b', 3, 848);
INSERT INTO `la_system_auth_perm` VALUES ('58a4518cc2eba5fc8335a5e5c39dea54', 3, 110);
INSERT INTO `la_system_auth_perm` VALUES ('5c0db6044821d522a78d7f198db9b5d1', 3, 842);
INSERT INTO `la_system_auth_perm` VALUES ('5fd6a3db0fa6b828eb0bbecc8ae81281', 3, 858);
INSERT INTO `la_system_auth_perm` VALUES ('614c295b57542b02940170fbbd8cfe54', 3, 817);
INSERT INTO `la_system_auth_perm` VALUES ('627a1e97a17e2c0dc47282ebce363aba', 3, 739);
INSERT INTO `la_system_auth_perm` VALUES ('69a773e4858259f2b7990e871fafd943', 3, 856);
INSERT INTO `la_system_auth_perm` VALUES ('6a8cdc6fa3ee8ae98fcd8776fbb87443', 3, 812);
INSERT INTO `la_system_auth_perm` VALUES ('6ed964a926550f6a1a0f5e9b2c3ba22c', 3, 832);
INSERT INTO `la_system_auth_perm` VALUES ('70114c9d10f42d0263a6889341523629', 3, 857);
INSERT INTO `la_system_auth_perm` VALUES ('735a13109cc25a694f860189f81a15bf', 3, 103);
INSERT INTO `la_system_auth_perm` VALUES ('7597822613326a97d5fe6349c0067898', 3, 844);
INSERT INTO `la_system_auth_perm` VALUES ('7c4e90a4055c06da0b3b14a0a4cd5715', 3, 704);
INSERT INTO `la_system_auth_perm` VALUES ('8364e8a6e26e8c1694ec5d464bab32e3', 3, 833);
INSERT INTO `la_system_auth_perm` VALUES ('8441b710ebff36508823cdce67c31fca', 3, 819);
INSERT INTO `la_system_auth_perm` VALUES ('868e0598db1b961ea51a3a9da356eba2', 3, 740);
INSERT INTO `la_system_auth_perm` VALUES ('8b87d8e501584de127323190e8950faf', 3, 734);
INSERT INTO `la_system_auth_perm` VALUES ('92c4e0e988b6783d6bf8c851158d3443', 3, 755);
INSERT INTO `la_system_auth_perm` VALUES ('934e023406a4303ce20d174ae626cf68', 3, 836);
INSERT INTO `la_system_auth_perm` VALUES ('93e64d3726f5ab8ba4861ff2ab468df4', 3, 846);
INSERT INTO `la_system_auth_perm` VALUES ('95b604253f4c3ffb1a4404446fd19cba', 3, 845);
INSERT INTO `la_system_auth_perm` VALUES ('963bf4f118b3c73bb76a22100be3c0ef', 3, 847);
INSERT INTO `la_system_auth_perm` VALUES ('a00d2e0ef40d79bd3e4b456d8912c667', 3, 100);
INSERT INTO `la_system_auth_perm` VALUES ('a52c7004b54b6e7bf7d79fa96b37dee1', 3, 737);
INSERT INTO `la_system_auth_perm` VALUES ('a70ed071c878066d360e9714a941c7e7', 3, 113);
INSERT INTO `la_system_auth_perm` VALUES ('ab98be37e9506d3b4056eeac09247446', 3, 860);
INSERT INTO `la_system_auth_perm` VALUES ('ae96222800da027e507aa48089dae7cb', 3, 816);
INSERT INTO `la_system_auth_perm` VALUES ('b560bcf44fbd1f76f0ffa379876f16b7', 3, 861);
INSERT INTO `la_system_auth_perm` VALUES ('b79863db67a7968291fa07540f910c77', 3, 713);
INSERT INTO `la_system_auth_perm` VALUES ('b8616752e7bf8a9174f0f766051f3b82', 3, 831);
INSERT INTO `la_system_auth_perm` VALUES ('bb15f369d18a75e1bc6211d5472433cf', 3, 808);
INSERT INTO `la_system_auth_perm` VALUES ('bd04356efdc052424117081064c18ae6', 3, 829);
INSERT INTO `la_system_auth_perm` VALUES ('c02ab544680536ba49275907f1b067aa', 3, 843);
INSERT INTO `la_system_auth_perm` VALUES ('c0307f4c636d813ba9f64ffbdd7358be', 3, 101);
INSERT INTO `la_system_auth_perm` VALUES ('c161f7d829746071745093c33fa23eab', 3, 862);
INSERT INTO `la_system_auth_perm` VALUES ('c59ce50f15d44c035a33001802aaf9c5', 3, 825);
INSERT INTO `la_system_auth_perm` VALUES ('c91ad2aa8bd293eccbee802948560c46', 3, 813);
INSERT INTO `la_system_auth_perm` VALUES ('c9e6fb29f3bdc03e0e9d6ba8a3274318', 3, 835);
INSERT INTO `la_system_auth_perm` VALUES ('cbd383151dbcc3f52f9cde7f304adc53', 3, 112);
INSERT INTO `la_system_auth_perm` VALUES ('cd2358283f8e080df76651d8a75ec78f', 3, 863);
INSERT INTO `la_system_auth_perm` VALUES ('cf39f6bd4b3f679321f7f5360f94631e', 3, 105);
INSERT INTO `la_system_auth_perm` VALUES ('d2d78a7af0528b45f5c4ba61b3fbd4a4', 3, 818);
INSERT INTO `la_system_auth_perm` VALUES ('d3dfaf0622c3b718aef945da29b91a59', 3, 810);
INSERT INTO `la_system_auth_perm` VALUES ('d8618369566999ac6a5f45bbb6daca70', 3, 807);
INSERT INTO `la_system_auth_perm` VALUES ('dd76956ab479134e7e0cbca9d91b25c4', 3, 114);
INSERT INTO `la_system_auth_perm` VALUES ('e2cfc9388d1ffb15ce6dbd852b7013a4', 3, 841);
INSERT INTO `la_system_auth_perm` VALUES ('e308d6e92cdc2261ea33e0a92a83daf2', 3, 826);
INSERT INTO `la_system_auth_perm` VALUES ('e3483c4714e973faacda65d88b2ffcc3', 3, 735);
INSERT INTO `la_system_auth_perm` VALUES ('e42efb86c250360ee2bc409f887ba7ac', 3, 809);
INSERT INTO `la_system_auth_perm` VALUES ('e4bb45e45a8436371559b525d5edd76c', 3, 859);
INSERT INTO `la_system_auth_perm` VALUES ('e82ceef4708a9edcfacc579345ca2c61', 3, 730);
INSERT INTO `la_system_auth_perm` VALUES ('e964e89d4a438ff023b740bfaaffc68e', 3, 712);
INSERT INTO `la_system_auth_perm` VALUES ('e98b9c50eaef800b8a9395ae3e7f8885', 3, 830);
INSERT INTO `la_system_auth_perm` VALUES ('ecfd938c4da192169818f1c0748c1611', 3, 703);
INSERT INTO `la_system_auth_perm` VALUES ('f05cf264fc05aca9cae15473863cb8ed', 3, 855);
INSERT INTO `la_system_auth_perm` VALUES ('f1a7b6a3c6ac9e28695fcd092ea078b0', 3, 775);
INSERT INTO `la_system_auth_perm` VALUES ('f1e2ce629a475f333f9ee1718b98fc58', 3, 104);
INSERT INTO `la_system_auth_perm` VALUES ('f777af99cf5128097179e8cc2f428b96', 3, 111);
INSERT INTO `la_system_auth_perm` VALUES ('faf43c7732ef9064734e911868f84af8', 3, 828);

-- ----------------------------
-- Table structure for la_system_auth_post
-- ----------------------------
DROP TABLE IF EXISTS `la_system_auth_post`;
CREATE TABLE `la_system_auth_post`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `code` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '岗位编码',
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '岗位名称',
  `remarks` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '岗位备注',
  `sort` smallint UNSIGNED NOT NULL DEFAULT 0 COMMENT '岗位排序',
  `is_stop` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否停用: 0=否, 1=是',
  `is_delete` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否删除: 0=否, 1=是',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `delete_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统岗位管理表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_system_auth_post
-- ----------------------------

-- ----------------------------
-- Table structure for la_system_auth_role
-- ----------------------------
DROP TABLE IF EXISTS `la_system_auth_role`;
CREATE TABLE `la_system_auth_role`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '角色名称',
  `remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '备注信息',
  `sort` smallint UNSIGNED NOT NULL DEFAULT 0 COMMENT '角色排序',
  `is_disable` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否禁用: 0=否, 1=是',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统角色管理表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_system_auth_role
-- ----------------------------
INSERT INTO `la_system_auth_role` VALUES (3, '商家', '商家', 0, 0, 1713361472, 1713495809);

-- ----------------------------
-- Table structure for la_system_config
-- ----------------------------
DROP TABLE IF EXISTS `la_system_config`;
CREATE TABLE `la_system_config`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '类型',
  `name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '键',
  `value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '值',
  `create_time` int UNSIGNED NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NULL DEFAULT 0 COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 202 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统全局配置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_system_config
-- ----------------------------
INSERT INTO `la_system_config` VALUES (1, 'storage', 'default', 'local', 1660620367, 1662620927);
INSERT INTO `la_system_config` VALUES (2, 'storage', 'local', '{\"name\":\"本地存储\"}', 1660620367, 1662620927);
INSERT INTO `la_system_config` VALUES (3, 'storage', 'qiniu', '{\"name\":\"七牛云存储\",\"bucket\":\"\",\"secretKey\":\"\",\"accessKey\":\"\",\"domain\":\"\"}', 1660620367, 1660620367);
INSERT INTO `la_system_config` VALUES (4, 'storage', 'aliyun', '{\"name\":\"阿里云OSS\",\"bucket\":\"\",\"secretKey\":\"\",\"accessKey\":\"\",\"domain\":\"\"}', 1660620367, 1662620071);
INSERT INTO `la_system_config` VALUES (5, 'storage', 'qcloud', '{\"name\":\"腾讯云COS\",\"bucket\":\"\",\"secretKey\":\"\",\"accessKey\":\"\",\"domain\":\"\",\"region\":\"\"}', 1660620367, 1660620367);
INSERT INTO `la_system_config` VALUES (6, 'sms', 'default', 'aliyun', 1660620367, 1660620367);
INSERT INTO `la_system_config` VALUES (7, 'sms', 'aliyun', '{\"name\":\"阿里云短信\",\"alias\":\"aliyun\",\"sign\":\"\",\"appKey\":\"\",\"secretKey\":\"\"}', 1660620367, 1660620367);
INSERT INTO `la_system_config` VALUES (8, 'sms', 'tencent', '{\"name\":\"腾讯云短信\",\"alias\":\"tencent\",\"sign\":\"\",\"appId\":\"\",\"secretId\":\"\",\"secretKey\":\"\"}', 1660620367, 1660620367);
INSERT INTO `la_system_config` VALUES (9, 'sms', 'huawei', '{\"name\":\"华为云短信\",\"alias\":\"huawei\"}', 1660620367, 1660620367);
INSERT INTO `la_system_config` VALUES (10, 'website', 'name', '手机平板商城小程序后台', 1660620367, 1713065954);
INSERT INTO `la_system_config` VALUES (11, 'website', 'logo', 'image/20240414/fd3115b3-1765-4516-8c2f-7999079a4d34.jpg', 1660620367, 1713065954);
INSERT INTO `la_system_config` VALUES (12, 'website', 'favicon', 'image/20240414/fd3115b3-1765-4516-8c2f-7999079a4d34.jpg', 1660620367, 1713065954);
INSERT INTO `la_system_config` VALUES (13, 'website', 'backdrop', 'image/20240414/18857c25-9b86-434f-bf9d-54ec8870c691.jpg', 1660620367, 1713065954);
INSERT INTO `la_system_config` VALUES (14, 'website', 'copyright', '[{\"link\":\"http://127.0.0.1:/5173\",\"name\":\"手机平板商城小程序\"}]', 1660620367, 1700631509);
INSERT INTO `la_system_config` VALUES (15, 'website', 'shopName', '手机平板商城小程序', 1631255140, 1713065954);
INSERT INTO `la_system_config` VALUES (16, 'website', 'shopLogo', 'image/20240414/fd3115b3-1765-4516-8c2f-7999079a4d34.jpg', 1631255140, 1713065954);
INSERT INTO `la_system_config` VALUES (20, 'website', 'pcLogo', '/api/static/pc_logo.png', 1678963763, 1713065954);
INSERT INTO `la_system_config` VALUES (21, 'website', 'pcIco', '/api/static/pc_favicon.ico', 1678963763, 1713065954);
INSERT INTO `la_system_config` VALUES (22, 'website', 'pcTitle', '手机平板商城小程序', 1678963763, 1713065954);
INSERT INTO `la_system_config` VALUES (23, 'website', 'pcDesc', '', 1678963763, 1713065954);
INSERT INTO `la_system_config` VALUES (24, 'website', 'pcKeywords', '', 1678963763, 1713065954);
INSERT INTO `la_system_config` VALUES (25, 'protocol', 'service', '{\"name\":\"服务协议\",\"content\":\"\"}', 1660620367, 1660620367);
INSERT INTO `la_system_config` VALUES (26, 'protocol', 'privacy', '{\"name\":\"隐私协议\",\"content\":\"\"}', 1660620367, 1660620367);
INSERT INTO `la_system_config` VALUES (27, 'tabbar', 'style', '{}', 1660620367, 1711872970);
INSERT INTO `la_system_config` VALUES (28, 'search', 'isHotSearch', '0', 1660620367, 1662546997);
INSERT INTO `la_system_config` VALUES (30, 'h5_channel', 'status', '1', 1660620367, 1660620367);
INSERT INTO `la_system_config` VALUES (31, 'h5_channel', 'close', '0', 1660620367, 1660620367);
INSERT INTO `la_system_config` VALUES (32, 'h5_channel', 'url', '', 1660620367, 1660620367);
INSERT INTO `la_system_config` VALUES (40, 'mp_channel', 'name', '手机平板商城小程序', 1660620367, 1713065708);
INSERT INTO `la_system_config` VALUES (41, 'mp_channel', 'primaryId', 'wx5ba80b232c38351a', 1660620367, 1713065708);
INSERT INTO `la_system_config` VALUES (42, 'mp_channel', 'appId', 'wx5ba80b232c38351a', 1660620367, 1713065708);
INSERT INTO `la_system_config` VALUES (43, 'mp_channel', 'appSecret', 'aab7536dc0c4515260fbdc549d073af2', 1660620367, 1713065708);
INSERT INTO `la_system_config` VALUES (44, 'mp_channel', 'qrCode', '', 1660620367, 1713065708);
INSERT INTO `la_system_config` VALUES (55, 'oa_channel', 'name', '', 1660620367, 1662551337);
INSERT INTO `la_system_config` VALUES (56, 'oa_channel', 'primaryId', ' ', 1660620367, 1662551337);
INSERT INTO `la_system_config` VALUES (57, 'oa_channel', 'qrCode', '', 1662551337, 1662551337);
INSERT INTO `la_system_config` VALUES (58, 'oa_channel', 'appId', '', 1660620367, 1662551337);
INSERT INTO `la_system_config` VALUES (59, 'oa_channel', 'appSecret', '', 1660620367, 1662551337);
INSERT INTO `la_system_config` VALUES (60, 'oa_channel', 'url', '', 1660620367, 1662551337);
INSERT INTO `la_system_config` VALUES (61, 'oa_channel', 'token', '', 1660620367, 1662551337);
INSERT INTO `la_system_config` VALUES (62, 'oa_channel', 'encodingAesKey', '', 1660620367, 1662551337);
INSERT INTO `la_system_config` VALUES (63, 'oa_channel', 'encryptionType', '1', 1660620367, 1662551337);
INSERT INTO `la_system_config` VALUES (64, 'oa_channel', 'menus', '[]', 1631255140, 1663118712);
INSERT INTO `la_system_config` VALUES (68, 'op_channel', 'appId', '', 0, 0);
INSERT INTO `la_system_config` VALUES (69, 'op_channel', 'appSecret', '', 0, 0);
INSERT INTO `la_system_config` VALUES (70, 'login', 'loginWay', '1', 1660620367, 1700631544);
INSERT INTO `la_system_config` VALUES (71, 'login', 'forceBindMobile', '0', 1660620367, 1700631544);
INSERT INTO `la_system_config` VALUES (72, 'login', 'openAgreement', '1', 1660620367, 1700631544);
INSERT INTO `la_system_config` VALUES (73, 'login', 'openOtherAuth', '1', 1660620367, 1700631544);
INSERT INTO `la_system_config` VALUES (74, 'login', 'autoLoginAuth', '1,2', 1660620367, 1700631544);
INSERT INTO `la_system_config` VALUES (80, 'user', 'defaultAvatar', '/api/static/default_avatar.png', 1660620367, 1662535156);
INSERT INTO `la_system_config` VALUES (200, 'recharge', 'openRecharge', '1', 1680160044, 1680166680);
INSERT INTO `la_system_config` VALUES (201, 'recharge', 'minRechargeMoney', '0.01', 1680160044, 1680166680);

-- ----------------------------
-- Table structure for la_system_log_login
-- ----------------------------
DROP TABLE IF EXISTS `la_system_log_login`;
CREATE TABLE `la_system_log_login`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '注解',
  `admin_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '管理员ID',
  `username` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '登录账号',
  `ip` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '登录地址',
  `os` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '操作系统',
  `browser` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '浏览器',
  `status` tinyint UNSIGNED NOT NULL DEFAULT 1 COMMENT '操作状态: 1=成功, 2=失败',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 36 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统登录日志表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_system_log_login
-- ----------------------------
INSERT INTO `la_system_log_login` VALUES (1, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1700587581);
INSERT INTO `la_system_log_login` VALUES (2, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1700587651);
INSERT INTO `la_system_log_login` VALUES (3, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1701528911);
INSERT INTO `la_system_log_login` VALUES (4, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1706580370);
INSERT INTO `la_system_log_login` VALUES (5, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1706601505);
INSERT INTO `la_system_log_login` VALUES (6, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1706601624);
INSERT INTO `la_system_log_login` VALUES (7, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1711820978);
INSERT INTO `la_system_log_login` VALUES (8, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1711820987);
INSERT INTO `la_system_log_login` VALUES (9, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1711821003);
INSERT INTO `la_system_log_login` VALUES (10, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1711821290);
INSERT INTO `la_system_log_login` VALUES (11, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1711821492);
INSERT INTO `la_system_log_login` VALUES (12, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1711821601);
INSERT INTO `la_system_log_login` VALUES (13, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1711821710);
INSERT INTO `la_system_log_login` VALUES (14, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1711857571);
INSERT INTO `la_system_log_login` VALUES (15, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1711883859);
INSERT INTO `la_system_log_login` VALUES (16, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1711887085);
INSERT INTO `la_system_log_login` VALUES (17, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1711888350);
INSERT INTO `la_system_log_login` VALUES (18, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1711888754);
INSERT INTO `la_system_log_login` VALUES (19, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1713065161);
INSERT INTO `la_system_log_login` VALUES (20, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1713065177);
INSERT INTO `la_system_log_login` VALUES (21, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1713065201);
INSERT INTO `la_system_log_login` VALUES (22, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1713065357);
INSERT INTO `la_system_log_login` VALUES (23, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1713065551);
INSERT INTO `la_system_log_login` VALUES (24, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1713065597);
INSERT INTO `la_system_log_login` VALUES (25, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1713181404);
INSERT INTO `la_system_log_login` VALUES (26, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1713182935);
INSERT INTO `la_system_log_login` VALUES (27, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1713358950);
INSERT INTO `la_system_log_login` VALUES (28, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1713433996);
INSERT INTO `la_system_log_login` VALUES (29, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1713434129);
INSERT INTO `la_system_log_login` VALUES (30, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1713523820);
INSERT INTO `la_system_log_login` VALUES (31, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1713524072);
INSERT INTO `la_system_log_login` VALUES (32, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1714656459);
INSERT INTO `la_system_log_login` VALUES (33, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1714656486);
INSERT INTO `la_system_log_login` VALUES (34, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1715744833);
INSERT INTO `la_system_log_login` VALUES (35, 1, 'admin', '127.0.0.1', 'Windows', 'Chrome', 1, 1715744856);

-- ----------------------------
-- Table structure for la_system_log_operate
-- ----------------------------
DROP TABLE IF EXISTS `la_system_log_operate`;
CREATE TABLE `la_system_log_operate`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `admin_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '操作人ID',
  `type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '请求类型: GET/POST/PUT',
  `title` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作标题',
  `ip` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '请求IP',
  `url` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '请求接口',
  `method` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '请求方法',
  `args` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '请求参数',
  `error` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '错误信息',
  `status` tinyint UNSIGNED NOT NULL DEFAULT 1 COMMENT '执行状态: 1=成功, 2=失败',
  `start_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '开始时间',
  `end_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '结束时间',
  `task_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '执行耗时',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 395 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统操作日志表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_system_log_operate
-- ----------------------------
INSERT INTO `la_system_log_operate` VALUES (1, 1, 'GET', '角色列表', '127.0.0.1', '/api/system/role/list', 'com.mdd.admin.controller.system.SystemAuthRoleController.list()', 'pageNo=1&pageSize=15', '', 1, 1700587893, 1700587893, 17, 1700587893);
INSERT INTO `la_system_log_operate` VALUES (2, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":780}]', '请先删除子菜单再操作!', 2, 1700625528, 1700625528, 8, 1700625528);
INSERT INTO `la_system_log_operate` VALUES (3, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":782}]', '', 1, 1700625538, 1700625538, 12, 1700625538);
INSERT INTO `la_system_log_operate` VALUES (4, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":781}]', '请先删除子菜单再操作!', 2, 1700625540, 1700625540, 7, 1700625540);
INSERT INTO `la_system_log_operate` VALUES (5, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":783}]', '', 1, 1700625543, 1700625543, 9, 1700625543);
INSERT INTO `la_system_log_operate` VALUES (6, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":784}]', '', 1, 1700625545, 1700625545, 6, 1700625545);
INSERT INTO `la_system_log_operate` VALUES (7, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":785}]', '', 1, 1700625547, 1700625547, 7, 1700625547);
INSERT INTO `la_system_log_operate` VALUES (8, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":786}]', '', 1, 1700625549, 1700625549, 7, 1700625549);
INSERT INTO `la_system_log_operate` VALUES (9, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":787}]', '', 1, 1700625551, 1700625551, 7, 1700625551);
INSERT INTO `la_system_log_operate` VALUES (10, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":788}]', '', 1, 1700625553, 1700625553, 7, 1700625553);
INSERT INTO `la_system_log_operate` VALUES (11, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":781}]', '', 1, 1700625555, 1700625555, 9, 1700625555);
INSERT INTO `la_system_log_operate` VALUES (12, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":780}]', '', 1, 1700625557, 1700625557, 7, 1700625557);
INSERT INTO `la_system_log_operate` VALUES (13, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":779}]', '', 1, 1700625733, 1700625733, 6, 1700625733);
INSERT INTO `la_system_log_operate` VALUES (14, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":744}]', '', 1, 1700625758, 1700625758, 7, 1700625758);
INSERT INTO `la_system_log_operate` VALUES (15, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":707}]', '', 1, 1700625761, 1700625761, 6, 1700625761);
INSERT INTO `la_system_log_operate` VALUES (16, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":770}]', '', 1, 1700625904, 1700625904, 6, 1700625904);
INSERT INTO `la_system_log_operate` VALUES (17, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":771}]', '', 1, 1700625906, 1700625906, 5, 1700625906);
INSERT INTO `la_system_log_operate` VALUES (18, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":772}]', '', 1, 1700625907, 1700625907, 6, 1700625907);
INSERT INTO `la_system_log_operate` VALUES (19, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":773}]', '', 1, 1700625908, 1700625908, 9, 1700625908);
INSERT INTO `la_system_log_operate` VALUES (20, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":752}]', '', 1, 1700625912, 1700625912, 8, 1700625912);
INSERT INTO `la_system_log_operate` VALUES (21, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":766}]', '', 1, 1700625916, 1700625916, 7, 1700625916);
INSERT INTO `la_system_log_operate` VALUES (22, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":767}]', '', 1, 1700625917, 1700625917, 8, 1700625917);
INSERT INTO `la_system_log_operate` VALUES (23, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":768}]', '', 1, 1700625919, 1700625919, 8, 1700625919);
INSERT INTO `la_system_log_operate` VALUES (24, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":769}]', '', 1, 1700625920, 1700625920, 6, 1700625920);
INSERT INTO `la_system_log_operate` VALUES (25, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":751}]', '', 1, 1700625923, 1700625923, 8, 1700625923);
INSERT INTO `la_system_log_operate` VALUES (26, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":762}]', '', 1, 1700626100, 1700626100, 5, 1700626100);
INSERT INTO `la_system_log_operate` VALUES (27, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":763}]', '', 1, 1700626101, 1700626101, 6, 1700626101);
INSERT INTO `la_system_log_operate` VALUES (28, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":764}]', '', 1, 1700626102, 1700626103, 8, 1700626103);
INSERT INTO `la_system_log_operate` VALUES (29, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":765}]', '', 1, 1700626104, 1700626104, 5, 1700626104);
INSERT INTO `la_system_log_operate` VALUES (30, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":750}]', '', 1, 1700626108, 1700626108, 6, 1700626108);
INSERT INTO `la_system_log_operate` VALUES (31, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":756}]', '', 1, 1700626112, 1700626112, 7, 1700626112);
INSERT INTO `la_system_log_operate` VALUES (32, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":757}]', '', 1, 1700626113, 1700626113, 5, 1700626113);
INSERT INTO `la_system_log_operate` VALUES (33, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":748}]', '', 1, 1700626116, 1700626116, 7, 1700626116);
INSERT INTO `la_system_log_operate` VALUES (34, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":747}]', '', 1, 1700626119, 1700626119, 4, 1700626119);
INSERT INTO `la_system_log_operate` VALUES (35, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":709}]', '', 1, 1700626121, 1700626121, 5, 1700626121);
INSERT INTO `la_system_log_operate` VALUES (36, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":708}]', '', 1, 1700626125, 1700626125, 6, 1700626125);
INSERT INTO `la_system_log_operate` VALUES (37, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":746}]', '', 1, 1700626129, 1700626129, 6, 1700626129);
INSERT INTO `la_system_log_operate` VALUES (38, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":711}]', '', 1, 1700626131, 1700626131, 4, 1700626131);
INSERT INTO `la_system_log_operate` VALUES (39, 1, 'POST', '微信小程序渠道设置保存', '127.0.0.1', '/api/channel/mp/save', 'com.mdd.admin.controller.channel.ChannelMpController.save()', '[{\"appId\":\"\",\"appSecret\":\"\",\"name\":\"虞美人花草预定与销售小程序\",\"primaryId\":\"wx5ba80b232c38351a\",\"qrCode\":\"\"}]', '', 1, 1700631305, 1700631305, 74, 1700631305);
INSERT INTO `la_system_log_operate` VALUES (40, 1, 'POST', '微信小程序渠道设置保存', '127.0.0.1', '/api/channel/mp/save', 'com.mdd.admin.controller.channel.ChannelMpController.save()', '[{\"appId\":\"wx5ba80b232c38351a\",\"appSecret\":\"aab7536dc0c4515260fbdc549d073af2\",\"name\":\"虞美人花草预定与销售小程序\",\"primaryId\":\"wx5ba80b232c38351a\",\"qrCode\":\"\"}]', '', 1, 1700631366, 1700631366, 43, 1700631366);
INSERT INTO `la_system_log_operate` VALUES (41, 1, 'POST', '网站配置编辑', '127.0.0.1', '/api/setting/website/save', 'com.mdd.admin.controller.setting.SettingWebsiteController.save()', '[{\"backdrop\":\"http://127.0.0.1:8082/api/static/backend_backdrop.png\",\"favicon\":\"http://127.0.0.1:8082/api/static/backend_favicon.ico\",\"logo\":\"http://127.0.0.1:8082/api/static/backend_logo.png\",\"name\":\"虞美人花草后台\",\"pcDesc\":\"\",\"pcIco\":\"http://127.0.0.1:8082/api/static/pc_favicon.ico\",\"pcKeywords\":\"\",\"pcLogo\":\"http://127.0.0.1:8082/api/static/pc_logo.png\",\"pcTitle\":\"LikeAdmin开源系统\",\"shopLogo\":\"http://127.0.0.1:8082/api/static/shop_logo.png\",\"shopName\":\"虞美人花草预定与销售小程序\"}]', '', 1, 1700631484, 1700631484, 89, 1700631484);
INSERT INTO `la_system_log_operate` VALUES (42, 1, 'POST', '网站版权编辑', '127.0.0.1', '/api/setting/copyright/save', 'com.mdd.admin.controller.setting.SettingCopyrightController.save()', '[{\"list\":[{\"link\":\"http://127.0.0.1:/5173\",\"name\":\"虞美人花草后台\"}]}]', '', 1, 1700631509, 1700631509, 10, 1700631509);
INSERT INTO `la_system_log_operate` VALUES (43, 1, 'POST', '登录设置编辑', '127.0.0.1', '/api/setting/login/save', 'com.mdd.admin.controller.setting.SettingLoginController.save()', '[{\"autoLoginAuth\":\"1,2\",\"forceBindMobile\":0,\"loginWay\":\"1\",\"openAgreement\":1,\"openOtherAuth\":1}]', '', 1, 1700631544, 1700631544, 33, 1700631544);
INSERT INTO `la_system_log_operate` VALUES (44, 1, 'GET', '服务监控', '127.0.0.1', '/api/monitor/server', 'com.mdd.admin.controller.monitor.MonitorServerController.info()', '', '', 1, 1700631558, 1700631560, 2019, 1700631560);
INSERT INTO `la_system_log_operate` VALUES (45, 1, 'POST', '网站配置编辑', '127.0.0.1', '/api/setting/website/save', 'com.mdd.admin.controller.setting.SettingWebsiteController.save()', '[{\"backdrop\":\"http://127.0.0.1:8082/api/static/backend_backdrop.png\",\"favicon\":\"http://127.0.0.1:8082/api/static/backend_favicon.ico\",\"logo\":\"http://127.0.0.1:8082/api/static/backend_logo.png\",\"name\":\"虞美人花草后台\",\"pcDesc\":\"\",\"pcIco\":\"http://127.0.0.1:8082/api/static/pc_favicon.ico\",\"pcKeywords\":\"\",\"pcLogo\":\"http://127.0.0.1:8082/api/static/pc_logo.png\",\"pcTitle\":\"虞美人花草预定与销售小程序\",\"shopLogo\":\"http://127.0.0.1:8082/api/static/shop_logo.png\",\"shopName\":\"虞美人花草预定与销售小程序\"}]', '', 1, 1700631862, 1700631862, 122, 1700631862);
INSERT INTO `la_system_log_operate` VALUES (46, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"\",\"id\":789,\"isCache\":0,\"isDisable\":1,\"isShow\":0,\"menuIcon\":\"local-icon-fukuan\",\"menuName\":\"支付设置\",\"menuSort\":0,\"menuType\":\"M\",\"params\":\"\",\"paths\":\"pay\",\"perms\":\"\",\"pid\":500,\"selected\":\"\"}]', '', 1, 1700638797, 1700638797, 12, 1700638797);
INSERT INTO `la_system_log_operate` VALUES (47, 1, 'POST', '网站配置编辑', '127.0.0.1', '/api/setting/website/save', 'com.mdd.admin.controller.setting.SettingWebsiteController.save()', '[{\"backdrop\":\"http://127.0.0.1:8082/api/static/backend_backdrop.png\",\"favicon\":\"http://127.0.0.1:8082/api/static/backend_favicon.ico\",\"logo\":\"http://127.0.0.1:8082/api/static/backend_logo.png\",\"name\":\"虞美人花草后台\",\"pcDesc\":\"\",\"pcIco\":\"http://127.0.0.1:8082/api/static/pc_favicon.ico\",\"pcKeywords\":\"\",\"pcLogo\":\"http://127.0.0.1:8082/api/static/pc_logo.png\",\"pcTitle\":\"虞美人花草预定与销售小程序\",\"shopLogo\":\"http://127.0.0.1:8082/api/static/shop_logo.png\",\"shopName\":\"虞美人花草预定与销售小程序\"}]', '', 1, 1700643159, 1700643159, 123, 1700643159);
INSERT INTO `la_system_log_operate` VALUES (48, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"setting/website/filing\",\"id\":505,\"isCache\":0,\"isDisable\":1,\"isShow\":0,\"menuIcon\":\"\",\"menuName\":\"网站备案\",\"menuSort\":0,\"menuType\":\"C\",\"params\":\"\",\"paths\":\"filing\",\"perms\":\"setting:copyright:detail\",\"pid\":501,\"selected\":\"\"}]', '', 1, 1700643222, 1700643222, 5, 1700643222);
INSERT INTO `la_system_log_operate` VALUES (49, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"\",\"id\":550,\"isCache\":0,\"isDisable\":1,\"isShow\":0,\"menuIcon\":\"el-icon-SetUp\",\"menuName\":\"系统维护\",\"menuSort\":0,\"menuType\":\"M\",\"params\":\"\",\"paths\":\"system\",\"perms\":\"\",\"pid\":500,\"selected\":\"\"}]', '', 1, 1700643328, 1700643328, 4, 1700643328);
INSERT INTO `la_system_log_operate` VALUES (50, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"setting/storage/index\",\"id\":555,\"isCache\":0,\"isDisable\":1,\"isShow\":0,\"menuIcon\":\"el-icon-FolderOpened\",\"menuName\":\"存储设置\",\"menuSort\":6,\"menuType\":\"C\",\"params\":\"\",\"paths\":\"storage\",\"perms\":\"setting:storage:list\",\"pid\":500,\"selected\":\"\"}]', '', 1, 1700643338, 1700643338, 6, 1700643338);
INSERT INTO `la_system_log_operate` VALUES (51, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"\",\"id\":720,\"isCache\":0,\"isDisable\":1,\"isShow\":0,\"menuIcon\":\"el-icon-Message\",\"menuName\":\"消息通知\",\"menuSort\":9,\"menuType\":\"M\",\"params\":\"\",\"paths\":\"message\",\"perms\":\"\",\"pid\":794,\"selected\":\"\"}]', '', 1, 1700643436, 1700643436, 5, 1700643436);
INSERT INTO `la_system_log_operate` VALUES (52, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"message/notice/index\",\"id\":721,\"isCache\":0,\"isDisable\":1,\"isShow\":0,\"menuIcon\":\"\",\"menuName\":\"通知设置\",\"menuSort\":0,\"menuType\":\"C\",\"params\":\"\",\"paths\":\"notice\",\"perms\":\"setting:notice:list\",\"pid\":720,\"selected\":\"\"}]', '', 1, 1700643477, 1700643477, 5, 1700643477);
INSERT INTO `la_system_log_operate` VALUES (53, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"message/notice/edit\",\"id\":722,\"isCache\":0,\"isDisable\":1,\"isShow\":0,\"menuIcon\":\"\",\"menuName\":\"通知详情\",\"menuSort\":0,\"menuType\":\"C\",\"params\":\"\",\"paths\":\"notice/edit\",\"perms\":\"setting:notice:detail\",\"pid\":720,\"selected\":\"/setting/message/notice\"}]', '', 1, 1700643482, 1700643482, 5, 1700643482);
INSERT INTO `la_system_log_operate` VALUES (54, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"message/short_letter/index\",\"id\":723,\"isCache\":0,\"isDisable\":1,\"isShow\":0,\"menuIcon\":\"\",\"menuName\":\"短信设置\",\"menuSort\":0,\"menuType\":\"C\",\"params\":\"\",\"paths\":\"short_letter\",\"perms\":\"setting:sms:list\",\"pid\":720,\"selected\":\"\"}]', '', 1, 1700643487, 1700643487, 7, 1700643487);
INSERT INTO `la_system_log_operate` VALUES (55, 1, 'GET', '服务监控', '127.0.0.1', '/api/monitor/server', 'com.mdd.admin.controller.monitor.MonitorServerController.info()', '', '', 1, 1700643491, 1700643493, 1941, 1700643493);
INSERT INTO `la_system_log_operate` VALUES (56, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"\",\"id\":550,\"isCache\":0,\"isDisable\":0,\"isShow\":0,\"menuIcon\":\"el-icon-SetUp\",\"menuName\":\"系统维护\",\"menuSort\":0,\"menuType\":\"M\",\"params\":\"\",\"paths\":\"system\",\"perms\":\"\",\"pid\":500,\"selected\":\"\"}]', '', 1, 1700643511, 1700643511, 5, 1700643511);
INSERT INTO `la_system_log_operate` VALUES (57, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"setting/storage/index\",\"id\":555,\"isCache\":0,\"isDisable\":0,\"isShow\":0,\"menuIcon\":\"el-icon-FolderOpened\",\"menuName\":\"存储设置\",\"menuSort\":6,\"menuType\":\"C\",\"params\":\"\",\"paths\":\"storage\",\"perms\":\"setting:storage:list\",\"pid\":500,\"selected\":\"\"}]', '', 1, 1700643516, 1700643516, 6, 1700643516);
INSERT INTO `la_system_log_operate` VALUES (58, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"\",\"id\":789,\"isCache\":0,\"isDisable\":0,\"isShow\":0,\"menuIcon\":\"local-icon-fukuan\",\"menuName\":\"支付设置\",\"menuSort\":0,\"menuType\":\"M\",\"params\":\"\",\"paths\":\"pay\",\"perms\":\"\",\"pid\":500,\"selected\":\"\"}]', '', 1, 1700643520, 1700643520, 4, 1700643520);
INSERT INTO `la_system_log_operate` VALUES (59, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"\",\"id\":720,\"isCache\":0,\"isDisable\":0,\"isShow\":0,\"menuIcon\":\"el-icon-Message\",\"menuName\":\"消息通知\",\"menuSort\":9,\"menuType\":\"M\",\"params\":\"\",\"paths\":\"message\",\"perms\":\"\",\"pid\":794,\"selected\":\"\"}]', '', 1, 1700643524, 1700643524, 4, 1700643524);
INSERT INTO `la_system_log_operate` VALUES (60, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"message/notice/index\",\"id\":721,\"isCache\":0,\"isDisable\":0,\"isShow\":0,\"menuIcon\":\"\",\"menuName\":\"通知设置\",\"menuSort\":0,\"menuType\":\"C\",\"params\":\"\",\"paths\":\"notice\",\"perms\":\"setting:notice:list\",\"pid\":720,\"selected\":\"\"}]', '', 1, 1700643539, 1700643539, 5, 1700643539);
INSERT INTO `la_system_log_operate` VALUES (61, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"message/notice/edit\",\"id\":722,\"isCache\":0,\"isDisable\":0,\"isShow\":0,\"menuIcon\":\"\",\"menuName\":\"通知详情\",\"menuSort\":0,\"menuType\":\"C\",\"params\":\"\",\"paths\":\"notice/edit\",\"perms\":\"setting:notice:detail\",\"pid\":720,\"selected\":\"/setting/message/notice\"}]', '', 1, 1700643543, 1700643543, 4, 1700643543);
INSERT INTO `la_system_log_operate` VALUES (62, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"message/short_letter/index\",\"id\":723,\"isCache\":0,\"isDisable\":0,\"isShow\":0,\"menuIcon\":\"\",\"menuName\":\"短信设置\",\"menuSort\":0,\"menuType\":\"C\",\"params\":\"\",\"paths\":\"short_letter\",\"perms\":\"setting:sms:list\",\"pid\":720,\"selected\":\"\"}]', '', 1, 1700643547, 1700643547, 5, 1700643547);
INSERT INTO `la_system_log_operate` VALUES (63, 1, 'GET', '角色列表', '127.0.0.1', '/api/system/role/list', 'com.mdd.admin.controller.system.SystemAuthRoleController.list()', 'pageNo=1&pageSize=15', '', 1, 1700643587, 1700643587, 16, 1700643587);
INSERT INTO `la_system_log_operate` VALUES (64, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"\",\"id\":130,\"isCache\":0,\"isDisable\":0,\"isShow\":0,\"menuIcon\":\"el-icon-OfficeBuilding\",\"menuName\":\"组织管理\",\"menuSort\":45,\"menuType\":\"M\",\"params\":\"\",\"paths\":\"organization\",\"perms\":\"\",\"pid\":0,\"selected\":\"\"}]', '', 1, 1700643608, 1700643608, 5, 1700643608);
INSERT INTO `la_system_log_operate` VALUES (65, 1, 'GET', '角色列表', '127.0.0.1', '/api/system/role/list', 'com.mdd.admin.controller.system.SystemAuthRoleController.list()', 'pageNo=1&pageSize=15', '', 1, 1700643647, 1700643647, 9, 1700643647);
INSERT INTO `la_system_log_operate` VALUES (66, 1, 'GET', '角色详情', '127.0.0.1', '/api/system/role/detail', 'com.mdd.admin.controller.system.SystemAuthRoleController.detail()', 'id=1', '', 1, 1700643650, 1700643650, 5, 1700643650);
INSERT INTO `la_system_log_operate` VALUES (67, 1, 'GET', '角色详情', '127.0.0.1', '/api/system/role/detail', 'com.mdd.admin.controller.system.SystemAuthRoleController.detail()', 'id=1', '', 1, 1700643653, 1700643653, 4, 1700643653);
INSERT INTO `la_system_log_operate` VALUES (68, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"\",\"id\":712,\"isCache\":0,\"isDisable\":0,\"isShow\":1,\"menuIcon\":\"el-icon-User\",\"menuName\":\"会员管理\",\"menuSort\":48,\"menuType\":\"M\",\"params\":\"\",\"paths\":\"consumer\",\"perms\":\"\",\"pid\":0,\"selected\":\"\"}]', '', 1, 1700643976, 1700643976, 4, 1700643976);
INSERT INTO `la_system_log_operate` VALUES (69, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"consumer/lists/index\",\"id\":713,\"isCache\":0,\"isDisable\":0,\"isShow\":1,\"menuIcon\":\"el-icon-User\",\"menuName\":\"会员列表\",\"menuSort\":0,\"menuType\":\"C\",\"params\":\"\",\"paths\":\"lists\",\"perms\":\"user:list\",\"pid\":712,\"selected\":\"\"}]', '', 1, 1700643991, 1700643991, 5, 1700643991);
INSERT INTO `la_system_log_operate` VALUES (70, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"consumer/lists/detail\",\"id\":739,\"isCache\":0,\"isDisable\":0,\"isShow\":0,\"menuIcon\":\"\",\"menuName\":\"会员详情\",\"menuSort\":0,\"menuType\":\"C\",\"params\":\"\",\"paths\":\"detail\",\"perms\":\"user:detail\",\"pid\":712,\"selected\":\"/consumer/lists\"}]', '', 1, 1700643998, 1700643998, 6, 1700643998);
INSERT INTO `la_system_log_operate` VALUES (71, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"\",\"id\":740,\"isCache\":0,\"isDisable\":0,\"isShow\":1,\"menuIcon\":\"\",\"menuName\":\"会员编辑\",\"menuSort\":0,\"menuType\":\"A\",\"params\":\"\",\"paths\":\"\",\"perms\":\"user:edit\",\"pid\":739,\"selected\":\"\"}]', '', 1, 1700644007, 1700644007, 5, 1700644007);
INSERT INTO `la_system_log_operate` VALUES (72, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":506}]', '', 1, 1700880570, 1700880570, 12, 1700880570);
INSERT INTO `la_system_log_operate` VALUES (73, 1, 'POST', '字典类型新增', '127.0.0.1', '/api/setting/dict/type/add', 'com.mdd.admin.controller.setting.SettingDictTypeController.add()', '[{\"dictName\":\"是否评价\",\"dictRemark\":\"\",\"dictStatus\":1,\"dictType\":\"is_reply\"}]', '', 1, 1700883477, 1700883477, 7, 1700883477);
INSERT INTO `la_system_log_operate` VALUES (74, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"未评价\",\"remark\":\"\",\"sort\":0,\"status\":1,\"typeId\":1,\"value\":\"0\"}]', '', 1, 1700883495, 1700883495, 5, 1700883495);
INSERT INTO `la_system_log_operate` VALUES (75, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"已评价\",\"remark\":\"\",\"sort\":1,\"status\":1,\"typeId\":1,\"value\":\"1\"}]', '', 1, 1700883503, 1700883503, 4, 1700883503);
INSERT INTO `la_system_log_operate` VALUES (76, 1, 'POST', '字典类型新增', '127.0.0.1', '/api/setting/dict/type/add', 'com.mdd.admin.controller.setting.SettingDictTypeController.add()', '[{\"dictName\":\"订单状态\",\"dictRemark\":\"\",\"dictStatus\":1,\"dictType\":\"order_status\"}]', '', 1, 1700982317, 1700982317, 17, 1700982317);
INSERT INTO `la_system_log_operate` VALUES (77, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"待付款\",\"remark\":\"\",\"sort\":0,\"status\":1,\"typeId\":2,\"value\":\"0\"}]', '', 1, 1700982329, 1700982329, 7, 1700982329);
INSERT INTO `la_system_log_operate` VALUES (78, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"待收货\",\"remark\":\"\",\"sort\":1,\"status\":1,\"typeId\":2,\"value\":\"1\"}]', '', 1, 1700982357, 1700982357, 4, 1700982357);
INSERT INTO `la_system_log_operate` VALUES (79, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"待评价\",\"remark\":\"\",\"sort\":2,\"status\":1,\"typeId\":2,\"value\":\"2\"}]', '', 1, 1700982368, 1700982368, 5, 1700982368);
INSERT INTO `la_system_log_operate` VALUES (80, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"已完成\",\"remark\":\"\",\"sort\":3,\"status\":1,\"typeId\":2,\"value\":\"3\"}]', '', 1, 1700982376, 1700982376, 4, 1700982376);
INSERT INTO `la_system_log_operate` VALUES (81, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"已取消\",\"remark\":\"\",\"sort\":4,\"status\":1,\"typeId\":2,\"value\":\"4\"}]', '', 1, 1700982389, 1700982389, 5, 1700982389);
INSERT INTO `la_system_log_operate` VALUES (82, 1, 'POST', '字典类型新增', '127.0.0.1', '/api/setting/dict/type/add', 'com.mdd.admin.controller.setting.SettingDictTypeController.add()', '[{\"dictName\":\"支付状态\",\"dictRemark\":\"\",\"dictStatus\":1,\"dictType\":\"pay_status\"}]', '', 1, 1700982404, 1700982404, 7, 1700982404);
INSERT INTO `la_system_log_operate` VALUES (83, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"待付款\",\"remark\":\"\",\"sort\":0,\"status\":1,\"typeId\":3,\"value\":\"0\"}]', '字典数据已存在！', 2, 1700982423, 1700982423, 3, 1700982423);
INSERT INTO `la_system_log_operate` VALUES (84, 1, 'POST', '字典类型编辑', '127.0.0.1', '/api/setting/dict/type/edit', 'com.mdd.admin.controller.setting.SettingDictTypeController.edit()', '[{\"dictName\":\"支付类型\",\"dictRemark\":\"\",\"dictStatus\":1,\"dictType\":\"pay_type\",\"id\":3}]', '', 1, 1700982473, 1700982473, 12, 1700982473);
INSERT INTO `la_system_log_operate` VALUES (85, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"支付宝\",\"remark\":\"\",\"sort\":0,\"status\":1,\"typeId\":3,\"value\":\"0\"}]', '', 1, 1700982485, 1700982485, 6, 1700982485);
INSERT INTO `la_system_log_operate` VALUES (86, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"微信\",\"remark\":\"\",\"sort\":1,\"status\":1,\"typeId\":3,\"value\":\"1\"}]', '', 1, 1700982512, 1700982512, 4, 1700982512);
INSERT INTO `la_system_log_operate` VALUES (87, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"余额支付\",\"remark\":\"\",\"sort\":2,\"status\":1,\"typeId\":3,\"value\":\"2\"}]', '', 1, 1700982523, 1700982523, 6, 1700982523);
INSERT INTO `la_system_log_operate` VALUES (88, 1, 'POST', '菜单新增', '127.0.0.1', '/api/system/menu/add', 'com.mdd.admin.controller.system.SystemAuthMenuController.add()', '[{\"component\":\"\",\"isCache\":0,\"isDisable\":0,\"isShow\":1,\"menuIcon\":\"el-icon-Shop\",\"menuName\":\"商城\",\"menuSort\":0,\"menuType\":\"M\",\"params\":\"\",\"paths\":\"shop\",\"perms\":\"\",\"pid\":0,\"selected\":\"\"}]', '', 1, 1700983571, 1700983571, 10, 1700983571);
INSERT INTO `la_system_log_operate` VALUES (89, 1, 'POST', '字典类型新增', '127.0.0.1', '/api/setting/dict/type/add', 'com.mdd.admin.controller.setting.SettingDictTypeController.add()', '[{\"dictName\":\"是否上架\",\"dictRemark\":\"\",\"dictStatus\":1,\"dictType\":\"is_on_sale\"}]', '', 1, 1701060443, 1701060443, 11, 1701060443);
INSERT INTO `la_system_log_operate` VALUES (90, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"未上架\",\"remark\":\"\",\"sort\":0,\"status\":1,\"typeId\":4,\"value\":\"0\"}]', '', 1, 1701060458, 1701060458, 6, 1701060458);
INSERT INTO `la_system_log_operate` VALUES (91, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"上架\",\"remark\":\"\",\"sort\":1,\"status\":1,\"typeId\":4,\"value\":\"1\"}]', '', 1, 1701060462, 1701060462, 4, 1701060462);
INSERT INTO `la_system_log_operate` VALUES (92, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"\",\"id\":804,\"isCache\":0,\"isDisable\":0,\"isShow\":1,\"menuIcon\":\"el-icon-Shop\",\"menuName\":\"商城\",\"menuSort\":48,\"menuType\":\"M\",\"params\":\"\",\"paths\":\"shop\",\"perms\":\"\",\"pid\":0,\"selected\":\"\"}]', '', 1, 1701064313, 1701064313, 13, 1701064313);
INSERT INTO `la_system_log_operate` VALUES (93, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"flower/index\",\"id\":830,\"isCache\":0,\"isDisable\":0,\"isShow\":1,\"menuIcon\":\"\",\"menuName\":\"鲜花管理\",\"menuSort\":99,\"menuType\":\"C\",\"params\":\"\",\"paths\":\"flower\",\"perms\":\"flower:list\",\"pid\":804,\"selected\":\"\"}]', '', 1, 1701064339, 1701064339, 5, 1701064339);
INSERT INTO `la_system_log_operate` VALUES (94, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"category/index\",\"id\":815,\"isCache\":0,\"isDisable\":0,\"isShow\":1,\"menuIcon\":\"\",\"menuName\":\"鲜花分类管理\",\"menuSort\":98,\"menuType\":\"C\",\"params\":\"\",\"paths\":\"category\",\"perms\":\"category:list\",\"pid\":804,\"selected\":\"\"}]', '', 1, 1701064379, 1701064379, 5, 1701064379);
INSERT INTO `la_system_log_operate` VALUES (95, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"collect/index\",\"id\":825,\"isCache\":0,\"isDisable\":0,\"isShow\":1,\"menuIcon\":\"\",\"menuName\":\"鲜花收藏管理\",\"menuSort\":96,\"menuType\":\"C\",\"params\":\"\",\"paths\":\"collect\",\"perms\":\"collect:list\",\"pid\":804,\"selected\":\"\"}]', '', 1, 1701064392, 1701064392, 4, 1701064392);
INSERT INTO `la_system_log_operate` VALUES (96, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"order/index\",\"id\":805,\"isCache\":0,\"isDisable\":0,\"isShow\":1,\"menuIcon\":\"\",\"menuName\":\"鲜花订单管理\",\"menuSort\":97,\"menuType\":\"C\",\"params\":\"\",\"paths\":\"order\",\"perms\":\"order:list\",\"pid\":804,\"selected\":\"\"}]', '', 1, 1701064402, 1701064402, 5, 1701064402);
INSERT INTO `la_system_log_operate` VALUES (97, 1, 'POST', '鲜花分类新增', '127.0.0.1', '/api/category/add', 'com.mdd.admin.controller.ShopCategoryController.add()', '[{\"name\":\"百合花\",\"pid\":\"0\",\"sort\":0}]', '', 1, 1701161112, 1701161112, 11, 1701161112);
INSERT INTO `la_system_log_operate` VALUES (98, 1, 'POST', '鲜花分类新增', '127.0.0.1', '/api/category/add', 'com.mdd.admin.controller.ShopCategoryController.add()', '[{\"name\":\"玫瑰花\",\"pid\":\"0\",\"sort\":1}]', '', 1, 1701161157, 1701161157, 3, 1701161157);
INSERT INTO `la_system_log_operate` VALUES (99, 1, 'POST', '鲜花分类新增', '127.0.0.1', '/api/category/add', 'com.mdd.admin.controller.ShopCategoryController.add()', '[{\"name\":\"白百合\",\"pid\":\"1\",\"sort\":0}]', '', 1, 1701161175, 1701161175, 3, 1701161175);
INSERT INTO `la_system_log_operate` VALUES (100, 1, 'POST', '鲜花分类新增', '127.0.0.1', '/api/category/add', 'com.mdd.admin.controller.ShopCategoryController.add()', '[{\"name\":\"红玫瑰\",\"pid\":\"2\",\"sort\":0}]', '', 1, 1701161188, 1701161188, 2, 1701161188);
INSERT INTO `la_system_log_operate` VALUES (101, 1, 'POST', '鲜花分类新增', '127.0.0.1', '/api/category/add', 'com.mdd.admin.controller.ShopCategoryController.add()', '[{\"name\":\"白玫瑰\",\"pid\":\"2\",\"sort\":1}]', '', 1, 1701161199, 1701161199, 3, 1701161199);
INSERT INTO `la_system_log_operate` VALUES (102, 1, 'POST', '鲜花分类编辑', '127.0.0.1', '/api/category/edit', 'com.mdd.admin.controller.shop.ShopCategoryController.edit()', '[{\"id\":2,\"name\":\"玫瑰花\",\"pid\":0,\"sort\":1}]', '', 1, 1701163977, 1701163977, 9, 1701163977);
INSERT INTO `la_system_log_operate` VALUES (103, 1, 'POST', '鲜花分类编辑', '127.0.0.1', '/api/category/edit', 'com.mdd.admin.controller.shop.ShopCategoryController.edit()', '[{\"id\":2,\"name\":\"玫瑰花\",\"pid\":0,\"sort\":1}]', '', 1, 1701164385, 1701164395, 10413, 1701164395);
INSERT INTO `la_system_log_operate` VALUES (104, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":821}]', '', 1, 1701167117, 1701167117, 15, 1701167117);
INSERT INTO `la_system_log_operate` VALUES (105, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":822}]', '', 1, 1701167118, 1701167118, 9, 1701167118);
INSERT INTO `la_system_log_operate` VALUES (106, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":823}]', '', 1, 1701167120, 1701167120, 11, 1701167120);
INSERT INTO `la_system_log_operate` VALUES (107, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":824}]', '', 1, 1701167121, 1701167121, 10, 1701167121);
INSERT INTO `la_system_log_operate` VALUES (108, 1, 'POST', '菜单删除', '127.0.0.1', '/api/system/menu/del', 'com.mdd.admin.controller.system.SystemAuthMenuController.del()', '[{\"id\":820}]', '', 1, 1701167124, 1701167124, 9, 1701167124);
INSERT INTO `la_system_log_operate` VALUES (109, 1, 'POST', '相册分类新增', '127.0.0.1', '/api/albums/cateAdd', 'com.mdd.admin.controller.AlbumsController.cateAdd()', '[{\"name\":\"鲜花详情\",\"pid\":0,\"type\":10}]', '', 1, 1701229586, 1701229586, 9, 1701229586);
INSERT INTO `la_system_log_operate` VALUES (110, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', 'by_20220424095210713.jpg', NULL, 2, 1701229598, 1701229598, 8, 1701229598);
INSERT INTO `la_system_log_operate` VALUES (111, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', 'xianhua_cardstyle.jpg', '', 1, 1701229598, 1701229598, 20, 1701229598);
INSERT INTO `la_system_log_operate` VALUES (112, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', 'hua4.jpg', '', 1, 1701229598, 1701229598, 25, 1701229598);
INSERT INTO `la_system_log_operate` VALUES (113, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', 'hua3.jpg', '', 1, 1701229598, 1701229598, 26, 1701229598);
INSERT INTO `la_system_log_operate` VALUES (114, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', 'by_20220424095209821.jpg', '', 1, 1701229598, 1701229598, 45, 1701229598);
INSERT INTO `la_system_log_operate` VALUES (115, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', 'p5.jpg', '', 1, 1701229598, 1701229598, 41, 1701229598);
INSERT INTO `la_system_log_operate` VALUES (116, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '9012578.jpg', '', 1, 1701229598, 1701229598, 12, 1701229598);
INSERT INTO `la_system_log_operate` VALUES (117, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', 'by_20220424095208515.jpg', '', 1, 1701229598, 1701229598, 11, 1701229598);
INSERT INTO `la_system_log_operate` VALUES (118, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', 'by_20220424095206787.jpg', '', 1, 1701229598, 1701229598, 11, 1701229598);
INSERT INTO `la_system_log_operate` VALUES (119, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', 'by_20220424095209549.jpg', '', 1, 1701229598, 1701229598, 12, 1701229598);
INSERT INTO `la_system_log_operate` VALUES (120, 1, 'POST', '相册分类新增', '127.0.0.1', '/api/albums/cateAdd', 'com.mdd.admin.controller.AlbumsController.cateAdd()', '[{\"name\":\"鲜花图片\",\"pid\":0,\"type\":10}]', '', 1, 1701229649, 1701229649, 2, 1701229649);
INSERT INTO `la_system_log_operate` VALUES (121, 1, 'POST', '相册分类删除', '127.0.0.1', '/api/albums/cateDel', 'com.mdd.admin.controller.AlbumsController.cateDel()', '[{\"id\":2}]', '', 1, 1701229668, 1701229668, 8, 1701229668);
INSERT INTO `la_system_log_operate` VALUES (122, 1, 'POST', '相册分类新增', '127.0.0.1', '/api/albums/cateAdd', 'com.mdd.admin.controller.AlbumsController.cateAdd()', '[{\"name\":\"鲜花图片\",\"pid\":0,\"type\":10}]', '', 1, 1701229673, 1701229673, 3, 1701229673);
INSERT INTO `la_system_log_operate` VALUES (123, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', 'by_20220424095206787.jpg', '', 1, 1701229683, 1701229683, 5, 1701229683);
INSERT INTO `la_system_log_operate` VALUES (124, 1, 'POST', '鲜花新增', '127.0.0.1', '/api/flower/add', 'com.mdd.admin.controller.shop.ShopFlowerController.add()', '[{\"categoryId\":\"4\",\"descript\":\"许你三生三世，可伴朝朝暮暮\",\"detail\":\"<p><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/5f928a7b-f0a0-4dd3-8a07-ddcd9816a38c.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/a35e958e-1c9a-4a71-a8cc-0c0e30913a76.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/b2c8e7f8-9c9a-4ac7-93a8-9674e9ed7671.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/42ea84c8-72dc-4881-bfe6-532e744cc9f1.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/8cf2bc82-eb97-4079-91f9-b8832bcd7535.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/f0da2ec0-a79c-4528-970b-692497214147.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/e0ec7241-38b0-40f3-883b-6671fdd92ef5.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/e205e290-88b4-4ade-b413-3f9e5220ac6a.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/71dbc9ed-c5d8-4ea0-a939-64078455c151.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/></p>\",\"flowerName\":\"深情挚爱 [2023热卖红玫瑰] 卡罗拉玫瑰\",\"image\":\"http://127.0.0.1:8082/api/uploads/image/20231129/62f891f2-9c9b-4968-a948-466f512fbb9d.jpg\",\"isOnSale\":1,\"price\":288,\"sales\":999,\"sort\":0,\"stock\":100}]', '', 1, 1701229711, 1701229711, 8, 1701229711);
INSERT INTO `la_system_log_operate` VALUES (125, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '9012706.jpg', '', 1, 1701231388, 1701231388, 23, 1701231388);
INSERT INTO `la_system_log_operate` VALUES (126, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', 'by_20231127160358248.jpg', '', 1, 1701231470, 1701231470, 8, 1701231470);
INSERT INTO `la_system_log_operate` VALUES (127, 1, 'POST', '鲜花新增', '127.0.0.1', '/api/flower/add', 'com.mdd.admin.controller.shop.ShopFlowerController.add()', '[{\"categoryId\":5,\"descript\":\"爱是一杯浓郁的午后红茶\",\"detail\":\"<p><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/cac637bd-3311-4abd-9736-d1ad044e3bcf.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/e8fd4a9c-6e8b-4e79-80f4-ff8439086463.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/f0da2ec0-a79c-4528-970b-692497214147.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/e0ec7241-38b0-40f3-883b-6671fdd92ef5.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/e205e290-88b4-4ade-b413-3f9e5220ac6a.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/71dbc9ed-c5d8-4ea0-a939-64078455c151.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/></p>\",\"flowerName\":\"午后红茶/凡尔赛玫瑰\",\"image\":\"http://127.0.0.1:8082/api/uploads/image/20231129/cac637bd-3311-4abd-9736-d1ad044e3bcf.jpg\",\"isOnSale\":\"1\",\"price\":298,\"sales\":200,\"sort\":1,\"stock\":50}]', '', 1, 1701231505, 1701231505, 9, 1701231505);
INSERT INTO `la_system_log_operate` VALUES (128, 1, 'POST', '鲜花编辑', '127.0.0.1', '/api/flower/edit', 'com.mdd.admin.controller.shop.ShopFlowerController.edit()', '[{\"categoryId\":3,\"descript\":\"爱是一杯浓郁的午后红茶\",\"detail\":\"<p><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/cac637bd-3311-4abd-9736-d1ad044e3bcf.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/e8fd4a9c-6e8b-4e79-80f4-ff8439086463.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/f0da2ec0-a79c-4528-970b-692497214147.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/e0ec7241-38b0-40f3-883b-6671fdd92ef5.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/e205e290-88b4-4ade-b413-3f9e5220ac6a.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/71dbc9ed-c5d8-4ea0-a939-64078455c151.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/></p>\",\"flowerName\":\"午后红茶/凡尔赛玫瑰\",\"id\":4,\"image\":\"http://127.0.0.1:8082/api/uploads/image/20231129/cac637bd-3311-4abd-9736-d1ad044e3bcf.jpg\",\"isOnSale\":\"1\",\"price\":298,\"sales\":200,\"sort\":3,\"stock\":50}]', '', 1, 1701231678, 1701231678, 12, 1701231678);
INSERT INTO `la_system_log_operate` VALUES (129, 1, 'POST', '鲜花编辑', '127.0.0.1', '/api/flower/edit', 'com.mdd.admin.controller.shop.ShopFlowerController.edit()', '[{\"categoryId\":1,\"descript\":\"许你三生三世，可伴朝朝暮暮\",\"detail\":\"<p><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/5f928a7b-f0a0-4dd3-8a07-ddcd9816a38c.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/a35e958e-1c9a-4a71-a8cc-0c0e30913a76.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/b2c8e7f8-9c9a-4ac7-93a8-9674e9ed7671.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/42ea84c8-72dc-4881-bfe6-532e744cc9f1.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/8cf2bc82-eb97-4079-91f9-b8832bcd7535.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/f0da2ec0-a79c-4528-970b-692497214147.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/e0ec7241-38b0-40f3-883b-6671fdd92ef5.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/e205e290-88b4-4ade-b413-3f9e5220ac6a.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/71dbc9ed-c5d8-4ea0-a939-64078455c151.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/></p>\",\"flowerName\":\"深情挚爱 [2023热卖红玫瑰] 卡罗拉玫瑰\",\"id\":3,\"image\":\"http://127.0.0.1:8082/api/uploads/image/20231129/62f891f2-9c9b-4968-a948-466f512fbb9d.jpg\",\"isOnSale\":\"1\",\"price\":288,\"sales\":999,\"sort\":2,\"stock\":100}]', '', 1, 1701231688, 1701231688, 5, 1701231688);
INSERT INTO `la_system_log_operate` VALUES (130, 1, 'POST', '鲜花编辑', '127.0.0.1', '/api/flower/edit', 'com.mdd.admin.controller.shop.ShopFlowerController.edit()', '[{\"categoryId\":1,\"descript\":\"许你三生三世，可伴朝朝暮暮\",\"detail\":\"<p><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/5f928a7b-f0a0-4dd3-8a07-ddcd9816a38c.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/a35e958e-1c9a-4a71-a8cc-0c0e30913a76.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/b2c8e7f8-9c9a-4ac7-93a8-9674e9ed7671.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/42ea84c8-72dc-4881-bfe6-532e744cc9f1.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/8cf2bc82-eb97-4079-91f9-b8832bcd7535.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/f0da2ec0-a79c-4528-970b-692497214147.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/e0ec7241-38b0-40f3-883b-6671fdd92ef5.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/e205e290-88b4-4ade-b413-3f9e5220ac6a.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/71dbc9ed-c5d8-4ea0-a939-64078455c151.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/></p>\",\"flowerName\":\"深情挚爱 [2023热卖红玫瑰] 卡罗拉玫瑰\",\"id\":7,\"image\":\"http://127.0.0.1:8082/api/uploads/image/20231129/62f891f2-9c9b-4968-a948-466f512fbb9d.jpg\",\"isOnSale\":\"1\",\"price\":288,\"sales\":999,\"sort\":6,\"stock\":100}]', '', 1, 1701231698, 1701231698, 5, 1701231698);
INSERT INTO `la_system_log_operate` VALUES (131, 1, 'POST', '相册分类新增', '127.0.0.1', '/api/albums/cateAdd', 'com.mdd.admin.controller.AlbumsController.cateAdd()', '[{\"name\":\"底部导航图标\",\"pid\":0,\"type\":10}]', '', 1, 1701233185, 1701233185, 10, 1701233185);
INSERT INTO `la_system_log_operate` VALUES (132, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '031_我的.png', '', 1, 1701233191, 1701233191, 42, 1701233191);
INSERT INTO `la_system_log_operate` VALUES (133, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '031_我的 (1).png', '', 1, 1701233191, 1701233191, 42, 1701233191);
INSERT INTO `la_system_log_operate` VALUES (134, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '031_购物车.png', '', 1, 1701233191, 1701233191, 53, 1701233191);
INSERT INTO `la_system_log_operate` VALUES (135, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '031_购物车 (1).png', '', 1, 1701233191, 1701233191, 53, 1701233191);
INSERT INTO `la_system_log_operate` VALUES (136, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '031_订单.png', '', 1, 1701233191, 1701233191, 70, 1701233191);
INSERT INTO `la_system_log_operate` VALUES (137, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '031_订单 (1).png', '', 1, 1701233191, 1701233191, 71, 1701233191);
INSERT INTO `la_system_log_operate` VALUES (138, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '031_我的主页.png', '', 1, 1701233191, 1701233191, 6, 1701233191);
INSERT INTO `la_system_log_operate` VALUES (139, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '031_我的主页 (1).png', '', 1, 1701233191, 1701233191, 7, 1701233191);
INSERT INTO `la_system_log_operate` VALUES (140, 1, 'POST', '底部导航编辑', '127.0.0.1', '/api/decorate/tabbar/save', 'com.mdd.admin.controller.decorate.DecorateTabbarController.save()', '[{\"list\":[{\"createTime\":\"2022-09-09 09:49:17\",\"id\":13,\"link\":{\"path\":\"/pages/index/index\",\"name\":\"商城首页\",\"type\":\"shop\"},\"name\":\"首页\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/941c856a-74e1-401d-9b37-8a74e1407785.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/5751c228-47b0-4b91-9042-0d773620de06.png\",\"updateTime\":\"2022-09-09 09:49:17\"},{\"link\":{},\"name\":\"购物车\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/85dfc002-05b2-4637-86f2-5ee46f61703b.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/3709a6dc-2a4a-410e-897a-06dd0d46f57a.png\"},{\"createTime\":\"2022-09-09 09:49:17\",\"id\":14,\"link\":{\"path\":\"/pages/news/news\",\"name\":\"文章资讯\",\"type\":\"shop\"},\"name\":\"订单\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/37e400c6-4e7b-4b58-941b-97aa7b77bb12.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/3610a8f3-9f38-49a4-815c-f96bb1d1fb93.png\",\"updateTime\":\"2022-09-09 09:49:17\"},{\"createTime\":\"2022-09-09 09:49:17\",\"id\":15,\"link\":{\"path\":\"/pages/user/user\",\"name\":\"个人中心\",\"type\":\"shop\"},\"name\":\"我的\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/b8132392-de92-4766-9f92-c565a708f916.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/2651fd5e-df00-4d57-9a88-27a181f4473f.png\",\"updateTime\":\"2022-09-09 09:49:17\"}],\"style\":{\"defaultColor\":\"#999999\",\"selectedColor\":\"#4173ff\"}}]', '', 1, 1701233236, 1701233236, 42, 1701233236);
INSERT INTO `la_system_log_operate` VALUES (141, 1, 'POST', '底部导航编辑', '127.0.0.1', '/api/decorate/tabbar/save', 'com.mdd.admin.controller.decorate.DecorateTabbarController.save()', '[{\"list\":[{\"createTime\":\"2023-11-29 12:47:16\",\"id\":16,\"link\":{\"path\":\"/pages/index/index\",\"name\":\"商城首页\",\"type\":\"shop\"},\"name\":\"首页\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/941c856a-74e1-401d-9b37-8a74e1407785.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/5751c228-47b0-4b91-9042-0d773620de06.png\",\"updateTime\":\"2023-11-29 12:47:16\"},{\"createTime\":\"2023-11-29 12:47:16\",\"id\":17,\"link\":{},\"name\":\"购物车\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/85dfc002-05b2-4637-86f2-5ee46f61703b.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/3709a6dc-2a4a-410e-897a-06dd0d46f57a.png\",\"updateTime\":\"2023-11-29 12:47:16\"},{\"createTime\":\"2023-11-29 12:47:16\",\"id\":18,\"link\":{\"path\":\"/pages/news/news\",\"name\":\"文章资讯\",\"type\":\"shop\"},\"name\":\"订单\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/37e400c6-4e7b-4b58-941b-97aa7b77bb12.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/3610a8f3-9f38-49a4-815c-f96bb1d1fb93.png\",\"updateTime\":\"2023-11-29 12:47:16\"},{\"createTime\":\"2023-11-29 12:47:16\",\"id\":19,\"link\":{\"path\":\"/pages/user/user\",\"name\":\"个人中心\",\"type\":\"shop\"},\"name\":\"我的\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/b8132392-de92-4766-9f92-c565a708f916.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/2651fd5e-df00-4d57-9a88-27a181f4473f.png\",\"updateTime\":\"2023-11-29 12:47:16\"}],\"style\":{}}]', '', 1, 1701233272, 1701233272, 20, 1701233272);
INSERT INTO `la_system_log_operate` VALUES (142, 1, 'POST', '底部导航编辑', '127.0.0.1', '/api/decorate/tabbar/save', 'com.mdd.admin.controller.decorate.DecorateTabbarController.save()', '[{\"list\":[{\"createTime\":\"2023-11-29 12:47:52\",\"id\":20,\"link\":{\"path\":\"/pages/index/index\",\"name\":\"商城首页\",\"type\":\"shop\"},\"name\":\"首页\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/941c856a-74e1-401d-9b37-8a74e1407785.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/5751c228-47b0-4b91-9042-0d773620de06.png\",\"updateTime\":\"2023-11-29 12:47:52\"},{\"createTime\":\"2023-11-29 12:47:52\",\"id\":21,\"link\":{\"path\":\"/pages/cart/cart\",\"name\":\"购物车\",\"type\":\"shop\"},\"name\":\"购物车\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/85dfc002-05b2-4637-86f2-5ee46f61703b.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/3709a6dc-2a4a-410e-897a-06dd0d46f57a.png\",\"updateTime\":\"2023-11-29 12:47:52\"},{\"createTime\":\"2023-11-29 12:47:52\",\"id\":22,\"link\":{\"path\":\"/pages/order/order\",\"name\":\"订单\",\"type\":\"shop\"},\"name\":\"订单\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/37e400c6-4e7b-4b58-941b-97aa7b77bb12.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/3610a8f3-9f38-49a4-815c-f96bb1d1fb93.png\",\"updateTime\":\"2023-11-29 12:47:52\"},{\"createTime\":\"2023-11-29 12:47:52\",\"id\":23,\"link\":{\"path\":\"/pages/user/user\",\"name\":\"个人中心\",\"type\":\"shop\"},\"name\":\"我的\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/b8132392-de92-4766-9f92-c565a708f916.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/2651fd5e-df00-4d57-9a88-27a181f4473f.png\",\"updateTime\":\"2023-11-29 12:47:52\"}],\"style\":{}}]', '', 1, 1701234043, 1701234043, 19, 1701234043);
INSERT INTO `la_system_log_operate` VALUES (143, 1, 'POST', '页面装修保存', '127.0.0.1', '/api/decorate/pages/save', 'com.mdd.admin.controller.decorate.DecoratePagesController.save()', '[{\"id\":1,\"pageData\":\"[{\\\"title\\\":\\\"搜索\\\",\\\"name\\\":\\\"search\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}},{\\\"title\\\":\\\"首页轮播图\\\",\\\"name\\\":\\\"banner\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20231129/cac637bd-3311-4abd-9736-d1ad044e3bcf.jpg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/62f891f2-9c9b-4968-a948-466f512fbb9d.jpg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{}}]},\\\"styles\\\":{}},{\\\"title\\\":\\\"导航菜单\\\",\\\"name\\\":\\\"nav\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"/api/static/nav01.png\\\",\\\"name\\\":\\\"资讯中心\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/news/news\\\",\\\"name\\\":\\\"文章资讯\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"/api/static/nav02.png\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/collection/collection\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"/api/static/nav03.png\\\",\\\"name\\\":\\\"个人设置\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/user_set/user_set\\\",\\\"name\\\":\\\"个人设置\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"/api/static/nav04.png\\\",\\\"name\\\":\\\"联系客服\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/customer_service/customer_service\\\",\\\"name\\\":\\\"联系客服\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"/api/static/nav05.png\\\",\\\"name\\\":\\\"关于我们\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/as_us/as_us\\\",\\\"name\\\":\\\"关于我们\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"id\\\":\\\"l84almsk2uhyf\\\",\\\"title\\\":\\\"资讯\\\",\\\"name\\\":\\\"news\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}}]\"}]', '', 1, 1701234297, 1701234297, 5, 1701234297);
INSERT INTO `la_system_log_operate` VALUES (144, 1, 'POST', '相册分类新增', '127.0.0.1', '/api/albums/cateAdd', 'com.mdd.admin.controller.AlbumsController.cateAdd()', '[{\"name\":\"轮播图\",\"pid\":0,\"type\":10}]', '', 1, 1701234358, 1701234358, 3, 1701234358);
INSERT INTO `la_system_log_operate` VALUES (145, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', 'c9dc4ff46dcf6fc9a2f74bac26f13769.jpg', '', 1, 1701234372, 1701234372, 5, 1701234372);
INSERT INTO `la_system_log_operate` VALUES (146, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '4c3913e3f37eeeea5470cbec71bb1784.jpg', '', 1, 1701234372, 1701234372, 5, 1701234372);
INSERT INTO `la_system_log_operate` VALUES (147, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '6381425e30e01c66b7661fa1c27b9e9e.jpeg', '', 1, 1701234372, 1701234372, 5, 1701234372);
INSERT INTO `la_system_log_operate` VALUES (148, 1, 'POST', '页面装修保存', '127.0.0.1', '/api/decorate/pages/save', 'com.mdd.admin.controller.decorate.DecoratePagesController.save()', '[{\"id\":1,\"pageData\":\"[{\\\"title\\\":\\\"搜索\\\",\\\"name\\\":\\\"search\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}},{\\\"title\\\":\\\"首页轮播图\\\",\\\"name\\\":\\\"banner\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20231129/d3e39172-3fbf-4f9e-8356-a90a7ea1de3b.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/302de89c-1b8c-4c8e-9390-72f5c91c4c36.jpg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/8e1a27fe-ace5-42a4-9a08-1293c8526145.jpg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"title\\\":\\\"导航菜单\\\",\\\"name\\\":\\\"nav\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"/api/static/nav01.png\\\",\\\"name\\\":\\\"资讯中心\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/news/news\\\",\\\"name\\\":\\\"文章资讯\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"/api/static/nav02.png\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/collection/collection\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"/api/static/nav03.png\\\",\\\"name\\\":\\\"个人设置\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/user_set/user_set\\\",\\\"name\\\":\\\"个人设置\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"/api/static/nav04.png\\\",\\\"name\\\":\\\"联系客服\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/customer_service/customer_service\\\",\\\"name\\\":\\\"联系客服\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"/api/static/nav05.png\\\",\\\"name\\\":\\\"关于我们\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/as_us/as_us\\\",\\\"name\\\":\\\"关于我们\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"id\\\":\\\"l84almsk2uhyf\\\",\\\"title\\\":\\\"资讯\\\",\\\"name\\\":\\\"news\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}}]\"}]', '', 1, 1701234402, 1701234402, 4, 1701234402);
INSERT INTO `la_system_log_operate` VALUES (149, 1, 'POST', '相册分类新增', '127.0.0.1', '/api/albums/cateAdd', 'com.mdd.admin.controller.AlbumsController.cateAdd()', '[{\"name\":\"图标\",\"pid\":0,\"type\":10}]', '', 1, 1701234659, 1701234659, 2, 1701234659);
INSERT INTO `la_system_log_operate` VALUES (150, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '031_银行卡.png', '', 1, 1701234665, 1701234665, 5, 1701234665);
INSERT INTO `la_system_log_operate` VALUES (151, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '031_联系客服.png', '', 1, 1701234665, 1701234665, 18, 1701234665);
INSERT INTO `la_system_log_operate` VALUES (152, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '031_设置.png', '', 1, 1701234665, 1701234665, 18, 1701234665);
INSERT INTO `la_system_log_operate` VALUES (153, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '031_喜欢.png', '', 1, 1701234665, 1701234665, 29, 1701234665);
INSERT INTO `la_system_log_operate` VALUES (154, 1, 'POST', '页面装修保存', '127.0.0.1', '/api/decorate/pages/save', 'com.mdd.admin.controller.decorate.DecoratePagesController.save()', '[{\"id\":2,\"pageData\":\"[{\\\"title\\\":\\\"用户信息\\\",\\\"name\\\":\\\"user-info\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}},{\\\"title\\\":\\\"我的服务\\\",\\\"name\\\":\\\"my-service\\\",\\\"content\\\":{\\\"style\\\":2,\\\"title\\\":\\\"服务中心\\\",\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20231129/c0c0e05b-1d0d-4b37-9551-0e2b0d27be50.png\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/collection/collection\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/f4ff63a9-a1f5-45d6-88a6-a1d3e2862f4c.png\\\",\\\"name\\\":\\\"个人设置\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/user_set/user_set\\\",\\\"name\\\":\\\"个人设置\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/f899147b-afe0-4ca9-be71-d280de9d1287.png\\\",\\\"name\\\":\\\"联系客服\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/customer_service/customer_service\\\",\\\"name\\\":\\\"联系客服\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/e8de80e1-bae2-4f33-b978-321dad2d279e.png\\\",\\\"name\\\":\\\"我的钱包\\\",\\\"link\\\":{\\\"path\\\":\\\"/packages/pages/user_wallet/user_wallet\\\",\\\"name\\\":\\\"我的钱包\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"title\\\":\\\"个人中心广告图\\\",\\\"name\\\":\\\"user-banner\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20231129/d3e39172-3fbf-4f9e-8356-a90a7ea1de3b.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{}}]},\\\"styles\\\":{}}]\"}]', '', 1, 1701234706, 1701234706, 3, 1701234706);
INSERT INTO `la_system_log_operate` VALUES (155, 1, 'POST', '页面装修保存', '127.0.0.1', '/api/decorate/pages/save', 'com.mdd.admin.controller.decorate.DecoratePagesController.save()', '[{\"id\":2,\"pageData\":\"[{\\\"title\\\":\\\"用户信息\\\",\\\"name\\\":\\\"user-info\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}},{\\\"title\\\":\\\"我的服务\\\",\\\"name\\\":\\\"my-service\\\",\\\"content\\\":{\\\"style\\\":2,\\\"title\\\":\\\"个人中心\\\",\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20231129/c0c0e05b-1d0d-4b37-9551-0e2b0d27be50.png\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/collection/collection\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/f4ff63a9-a1f5-45d6-88a6-a1d3e2862f4c.png\\\",\\\"name\\\":\\\"个人设置\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/user_set/user_set\\\",\\\"name\\\":\\\"个人设置\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/f899147b-afe0-4ca9-be71-d280de9d1287.png\\\",\\\"name\\\":\\\"联系客服\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/customer_service/customer_service\\\",\\\"name\\\":\\\"联系客服\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/e8de80e1-bae2-4f33-b978-321dad2d279e.png\\\",\\\"name\\\":\\\"我的钱包\\\",\\\"link\\\":{\\\"path\\\":\\\"/packages/pages/user_wallet/user_wallet\\\",\\\"name\\\":\\\"我的钱包\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"title\\\":\\\"个人中心广告图\\\",\\\"name\\\":\\\"user-banner\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20231129/d3e39172-3fbf-4f9e-8356-a90a7ea1de3b.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{}}]},\\\"styles\\\":{}}]\"}]', '', 1, 1701234772, 1701234772, 4, 1701234772);
INSERT INTO `la_system_log_operate` VALUES (156, 1, 'POST', '页面装修保存', '127.0.0.1', '/api/decorate/pages/save', 'com.mdd.admin.controller.decorate.DecoratePagesController.save()', '[{\"id\":2,\"pageData\":\"[{\\\"title\\\":\\\"用户信息\\\",\\\"name\\\":\\\"user-info\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}},{\\\"title\\\":\\\"我的服务\\\",\\\"name\\\":\\\"my-service\\\",\\\"content\\\":{\\\"style\\\":1,\\\"title\\\":\\\"个人中心\\\",\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20231129/c0c0e05b-1d0d-4b37-9551-0e2b0d27be50.png\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/collection/collection\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/f4ff63a9-a1f5-45d6-88a6-a1d3e2862f4c.png\\\",\\\"name\\\":\\\"个人设置\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/user_set/user_set\\\",\\\"name\\\":\\\"个人设置\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/f899147b-afe0-4ca9-be71-d280de9d1287.png\\\",\\\"name\\\":\\\"联系客服\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/customer_service/customer_service\\\",\\\"name\\\":\\\"联系客服\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/e8de80e1-bae2-4f33-b978-321dad2d279e.png\\\",\\\"name\\\":\\\"我的钱包\\\",\\\"link\\\":{\\\"path\\\":\\\"/packages/pages/user_wallet/user_wallet\\\",\\\"name\\\":\\\"我的钱包\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"title\\\":\\\"个人中心广告图\\\",\\\"name\\\":\\\"user-banner\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20231129/d3e39172-3fbf-4f9e-8356-a90a7ea1de3b.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{}}]},\\\"styles\\\":{}}]\"}]', '', 1, 1701234777, 1701234777, 2, 1701234777);
INSERT INTO `la_system_log_operate` VALUES (157, 1, 'POST', '字典类型新增', '127.0.0.1', '/api/setting/dict/type/add', 'com.mdd.admin.controller.setting.SettingDictTypeController.add()', '[{\"dictName\":\"是否热门\",\"dictRemark\":\"\",\"dictStatus\":1,\"dictType\":\"is_hot\"}]', '', 1, 1701235861, 1701235861, 15, 1701235861);
INSERT INTO `la_system_log_operate` VALUES (158, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"否\",\"remark\":\"\",\"sort\":0,\"status\":1,\"typeId\":5,\"value\":\"0\"}]', '', 1, 1701235872, 1701235872, 8, 1701235872);
INSERT INTO `la_system_log_operate` VALUES (159, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"是\",\"remark\":\"\",\"sort\":1,\"status\":1,\"typeId\":5,\"value\":\"1\"}]', '', 1, 1701235877, 1701235877, 6, 1701235877);
INSERT INTO `la_system_log_operate` VALUES (160, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '031_消息.png', NULL, 2, 1701425695, 1701425695, 12, 1701425695);
INSERT INTO `la_system_log_operate` VALUES (161, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '031_设置.png', NULL, 2, 1701425695, 1701425695, 12, 1701425695);
INSERT INTO `la_system_log_operate` VALUES (162, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '031_收藏.png', NULL, 2, 1701425695, 1701425695, 12, 1701425695);
INSERT INTO `la_system_log_operate` VALUES (163, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '031_疑问.png', '', 1, 1701425695, 1701425695, 27, 1701425695);
INSERT INTO `la_system_log_operate` VALUES (164, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '031_收藏.png', '', 1, 1701425739, 1701425739, 6, 1701425739);
INSERT INTO `la_system_log_operate` VALUES (165, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '031_消息.png', '', 1, 1701425739, 1701425739, 7, 1701425739);
INSERT INTO `la_system_log_operate` VALUES (166, 1, 'POST', '页面装修保存', '127.0.0.1', '/api/decorate/pages/save', 'com.mdd.admin.controller.decorate.DecoratePagesController.save()', '[{\"id\":1,\"pageData\":\"[{\\\"title\\\":\\\"搜索\\\",\\\"name\\\":\\\"search\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}},{\\\"title\\\":\\\"首页轮播图\\\",\\\"name\\\":\\\"banner\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20231129/d3e39172-3fbf-4f9e-8356-a90a7ea1de3b.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/302de89c-1b8c-4c8e-9390-72f5c91c4c36.jpg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/8e1a27fe-ace5-42a4-9a08-1293c8526145.jpg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"title\\\":\\\"导航菜单\\\",\\\"name\\\":\\\"nav\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20231201/2fdbfffd-3b9e-4394-8ea5-249b04c5de90.png\\\",\\\"name\\\":\\\"资讯中心\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/news/news\\\",\\\"name\\\":\\\"文章资讯\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231201/0e33d4f0-f9ac-431b-babb-787ae466eeed.png\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/collection/collection\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/f4ff63a9-a1f5-45d6-88a6-a1d3e2862f4c.png\\\",\\\"name\\\":\\\"个人设置\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/user_set/user_set\\\",\\\"name\\\":\\\"个人设置\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/f899147b-afe0-4ca9-be71-d280de9d1287.png\\\",\\\"name\\\":\\\"联系客服\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/customer_service/customer_service\\\",\\\"name\\\":\\\"联系客服\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231201/07bc4c93-b363-4b5d-bcf8-a7ac64aed339.png\\\",\\\"name\\\":\\\"关于我们\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/as_us/as_us\\\",\\\"name\\\":\\\"关于我们\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"id\\\":\\\"l84almsk2uhyf\\\",\\\"title\\\":\\\"资讯\\\",\\\"name\\\":\\\"news\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}}]\"}]', '', 1, 1701425762, 1701425762, 8, 1701425762);
INSERT INTO `la_system_log_operate` VALUES (167, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '031_购物.png', '', 1, 1701425868, 1701425868, 5, 1701425868);
INSERT INTO `la_system_log_operate` VALUES (168, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '031_全部功能.png', '', 1, 1701425868, 1701425868, 6, 1701425868);
INSERT INTO `la_system_log_operate` VALUES (169, 1, 'POST', '页面装修保存', '127.0.0.1', '/api/decorate/pages/save', 'com.mdd.admin.controller.decorate.DecoratePagesController.save()', '[{\"id\":1,\"pageData\":\"[{\\\"title\\\":\\\"搜索\\\",\\\"name\\\":\\\"search\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}},{\\\"title\\\":\\\"首页轮播图\\\",\\\"name\\\":\\\"banner\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20231129/d3e39172-3fbf-4f9e-8356-a90a7ea1de3b.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/302de89c-1b8c-4c8e-9390-72f5c91c4c36.jpg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/8e1a27fe-ace5-42a4-9a08-1293c8526145.jpg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"title\\\":\\\"导航菜单\\\",\\\"name\\\":\\\"nav\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20231201/40c92d84-af7d-46cd-8f39-8d9841398112.png\\\",\\\"name\\\":\\\"鲜花分类\\\",\\\"link\\\":{}},{\\\"image\\\":\\\"api/uploads/image/20231201/bf135182-88ed-412d-a794-5328e3c177c2.png\\\",\\\"name\\\":\\\"鲜花列表\\\",\\\"link\\\":{}},{\\\"image\\\":\\\"api/uploads/image/20231201/2fdbfffd-3b9e-4394-8ea5-249b04c5de90.png\\\",\\\"name\\\":\\\"资讯中心\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/news/news\\\",\\\"name\\\":\\\"文章资讯\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231201/0e33d4f0-f9ac-431b-babb-787ae466eeed.png\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/collection/collection\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/f4ff63a9-a1f5-45d6-88a6-a1d3e2862f4c.png\\\",\\\"name\\\":\\\"个人设置\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/user_set/user_set\\\",\\\"name\\\":\\\"个人设置\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/f899147b-afe0-4ca9-be71-d280de9d1287.png\\\",\\\"name\\\":\\\"联系客服\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/customer_service/customer_service\\\",\\\"name\\\":\\\"联系客服\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231201/07bc4c93-b363-4b5d-bcf8-a7ac64aed339.png\\\",\\\"name\\\":\\\"关于我们\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/as_us/as_us\\\",\\\"name\\\":\\\"关于我们\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"id\\\":\\\"l84almsk2uhyf\\\",\\\"title\\\":\\\"资讯\\\",\\\"name\\\":\\\"news\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}}]\"}]', '', 1, 1701425877, 1701425877, 4, 1701425877);
INSERT INTO `la_system_log_operate` VALUES (170, 1, 'POST', '页面装修保存', '127.0.0.1', '/api/decorate/pages/save', 'com.mdd.admin.controller.decorate.DecoratePagesController.save()', '[{\"id\":1,\"pageData\":\"[{\\\"title\\\":\\\"搜索\\\",\\\"name\\\":\\\"search\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}},{\\\"title\\\":\\\"首页轮播图\\\",\\\"name\\\":\\\"banner\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20231129/d3e39172-3fbf-4f9e-8356-a90a7ea1de3b.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/302de89c-1b8c-4c8e-9390-72f5c91c4c36.jpg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/8e1a27fe-ace5-42a4-9a08-1293c8526145.jpg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"title\\\":\\\"导航菜单\\\",\\\"name\\\":\\\"nav\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20231201/40c92d84-af7d-46cd-8f39-8d9841398112.png\\\",\\\"name\\\":\\\"鲜花分类\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/flower_category/flower_category\\\",\\\"name\\\":\\\"鲜花分类\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231201/bf135182-88ed-412d-a794-5328e3c177c2.png\\\",\\\"name\\\":\\\"鲜花列表\\\",\\\"link\\\":{}},{\\\"image\\\":\\\"api/uploads/image/20231201/2fdbfffd-3b9e-4394-8ea5-249b04c5de90.png\\\",\\\"name\\\":\\\"资讯中心\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/news/news\\\",\\\"name\\\":\\\"文章资讯\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231201/0e33d4f0-f9ac-431b-babb-787ae466eeed.png\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/collection/collection\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/f4ff63a9-a1f5-45d6-88a6-a1d3e2862f4c.png\\\",\\\"name\\\":\\\"个人设置\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/user_set/user_set\\\",\\\"name\\\":\\\"个人设置\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/f899147b-afe0-4ca9-be71-d280de9d1287.png\\\",\\\"name\\\":\\\"联系客服\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/customer_service/customer_service\\\",\\\"name\\\":\\\"联系客服\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231201/07bc4c93-b363-4b5d-bcf8-a7ac64aed339.png\\\",\\\"name\\\":\\\"关于我们\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/as_us/as_us\\\",\\\"name\\\":\\\"关于我们\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"id\\\":\\\"l84almsk2uhyf\\\",\\\"title\\\":\\\"资讯\\\",\\\"name\\\":\\\"news\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}}]\"}]', '', 1, 1701429907, 1701429907, 5, 1701429907);
INSERT INTO `la_system_log_operate` VALUES (171, 1, 'POST', '页面装修保存', '127.0.0.1', '/api/decorate/pages/save', 'com.mdd.admin.controller.decorate.DecoratePagesController.save()', '[{\"id\":1,\"pageData\":\"[{\\\"title\\\":\\\"搜索\\\",\\\"name\\\":\\\"search\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}},{\\\"title\\\":\\\"首页轮播图\\\",\\\"name\\\":\\\"banner\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20231129/d3e39172-3fbf-4f9e-8356-a90a7ea1de3b.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/302de89c-1b8c-4c8e-9390-72f5c91c4c36.jpg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/8e1a27fe-ace5-42a4-9a08-1293c8526145.jpg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"title\\\":\\\"导航菜单\\\",\\\"name\\\":\\\"nav\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20231201/40c92d84-af7d-46cd-8f39-8d9841398112.png\\\",\\\"name\\\":\\\"鲜花分类\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/flower_category/flower_category\\\",\\\"name\\\":\\\"鲜花分类\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231201/bf135182-88ed-412d-a794-5328e3c177c2.png\\\",\\\"name\\\":\\\"鲜花列表\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/flower/flower\\\",\\\"name\\\":\\\"鲜花列表\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231201/2fdbfffd-3b9e-4394-8ea5-249b04c5de90.png\\\",\\\"name\\\":\\\"资讯中心\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/news/news\\\",\\\"name\\\":\\\"文章资讯\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231201/0e33d4f0-f9ac-431b-babb-787ae466eeed.png\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/collection/collection\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/f4ff63a9-a1f5-45d6-88a6-a1d3e2862f4c.png\\\",\\\"name\\\":\\\"个人设置\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/user_set/user_set\\\",\\\"name\\\":\\\"个人设置\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/f899147b-afe0-4ca9-be71-d280de9d1287.png\\\",\\\"name\\\":\\\"联系客服\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/customer_service/customer_service\\\",\\\"name\\\":\\\"联系客服\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231201/07bc4c93-b363-4b5d-bcf8-a7ac64aed339.png\\\",\\\"name\\\":\\\"关于我们\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/as_us/as_us\\\",\\\"name\\\":\\\"关于我们\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"id\\\":\\\"l84almsk2uhyf\\\",\\\"title\\\":\\\"资讯\\\",\\\"name\\\":\\\"news\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}}]\"}]', '', 1, 1701528925, 1701528925, 8, 1701528925);
INSERT INTO `la_system_log_operate` VALUES (172, 1, 'POST', '字典类型新增', '127.0.0.1', '/api/setting/dict/type/add', 'com.mdd.admin.controller.setting.SettingDictTypeController.add()', '[{\"dictName\":\"是否默认\",\"dictRemark\":\"\",\"dictStatus\":1,\"dictType\":\"is_default\"}]', '', 1, 1703567874, 1703567874, 8, 1703567874);
INSERT INTO `la_system_log_operate` VALUES (173, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"否\",\"remark\":\"\",\"sort\":0,\"status\":1,\"typeId\":6,\"value\":\"0\"}]', '字典数据已存在！', 2, 1703567909, 1703567909, 4, 1703567909);
INSERT INTO `la_system_log_operate` VALUES (174, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"不默认\",\"remark\":\"\",\"sort\":0,\"status\":1,\"typeId\":6,\"value\":\"0\"}]', '', 1, 1703567956, 1703567956, 6, 1703567956);
INSERT INTO `la_system_log_operate` VALUES (175, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"默认\",\"remark\":\"\",\"sort\":1,\"status\":1,\"typeId\":6,\"value\":\"1\"}]', '', 1, 1703567961, 1703567961, 5, 1703567961);
INSERT INTO `la_system_log_operate` VALUES (176, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '031_留言.png', NULL, 2, 1706580646, 1706580646, 9, 1706580646);
INSERT INTO `la_system_log_operate` VALUES (177, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '031_留言 (1).png', '', 1, 1706580646, 1706580646, 20, 1706580646);
INSERT INTO `la_system_log_operate` VALUES (178, 1, 'POST', '相册文件删除', '127.0.0.1', '/api/albums/albumDel', 'com.mdd.admin.controller.AlbumsController.albumDel()', '[{\"ids\":[33]}]', '', 1, 1706580681, 1706580681, 9, 1706580681);
INSERT INTO `la_system_log_operate` VALUES (179, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '031_留言.png', '', 1, 1706580694, 1706580694, 5, 1706580694);
INSERT INTO `la_system_log_operate` VALUES (180, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '031_留言 (1).png', '', 1, 1706580698, 1706580698, 5, 1706580698);
INSERT INTO `la_system_log_operate` VALUES (181, 1, 'POST', '底部导航编辑', '127.0.0.1', '/api/decorate/tabbar/save', 'com.mdd.admin.controller.decorate.DecorateTabbarController.save()', '[{\"list\":[{\"createTime\":\"2023-11-29 13:00:43\",\"id\":24,\"link\":{\"path\":\"/pages/index/index\",\"name\":\"商城首页\",\"type\":\"shop\"},\"name\":\"首页\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/941c856a-74e1-401d-9b37-8a74e1407785.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/5751c228-47b0-4b91-9042-0d773620de06.png\",\"updateTime\":\"2023-11-29 13:00:43\"},{\"createTime\":\"2023-11-29 13:00:43\",\"id\":25,\"link\":{\"path\":\"/pages/cart/cart\",\"name\":\"购物车\",\"type\":\"shop\"},\"name\":\"购物车\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/85dfc002-05b2-4637-86f2-5ee46f61703b.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/3709a6dc-2a4a-410e-897a-06dd0d46f57a.png\",\"updateTime\":\"2023-11-29 13:00:43\"},{\"createTime\":\"2023-11-29 13:00:43\",\"id\":26,\"link\":{\"path\":\"/pages/order/order\",\"name\":\"订单\",\"type\":\"shop\"},\"name\":\"订单\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/37e400c6-4e7b-4b58-941b-97aa7b77bb12.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/3610a8f3-9f38-49a4-815c-f96bb1d1fb93.png\",\"updateTime\":\"2023-11-29 13:00:43\"},{\"link\":{\"path\":\"/pages/order/message\",\"name\":\"留言\",\"type\":\"shop\"},\"name\":\"留言\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20240130/2ee402e1-34d4-4a3e-8686-52d5f6b6ed6b.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20240130/3d172ddd-694e-409f-bcd3-1e962c42f3b7.png\"},{\"createTime\":\"2023-11-29 13:00:43\",\"id\":27,\"link\":{\"path\":\"/pages/user/user\",\"name\":\"个人中心\",\"type\":\"shop\"},\"name\":\"我的\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/b8132392-de92-4766-9f92-c565a708f916.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/2651fd5e-df00-4d57-9a88-27a181f4473f.png\",\"updateTime\":\"2023-11-29 13:00:43\"}],\"style\":{}}]', '', 1, 1706580706, 1706580706, 40, 1706580706);
INSERT INTO `la_system_log_operate` VALUES (182, 1, 'POST', '底部导航编辑', '127.0.0.1', '/api/decorate/tabbar/save', 'com.mdd.admin.controller.decorate.DecorateTabbarController.save()', '[{\"list\":[{\"createTime\":\"2024-01-30 10:11:46\",\"id\":28,\"link\":{\"path\":\"/pages/index/index\",\"name\":\"商城首页\",\"type\":\"shop\"},\"name\":\"首页\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/941c856a-74e1-401d-9b37-8a74e1407785.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/5751c228-47b0-4b91-9042-0d773620de06.png\",\"updateTime\":\"2024-01-30 10:11:46\"},{\"createTime\":\"2024-01-30 10:11:46\",\"id\":29,\"link\":{\"path\":\"/pages/cart/cart\",\"name\":\"购物车\",\"type\":\"shop\"},\"name\":\"购物车\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/85dfc002-05b2-4637-86f2-5ee46f61703b.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/3709a6dc-2a4a-410e-897a-06dd0d46f57a.png\",\"updateTime\":\"2024-01-30 10:11:46\"},{\"createTime\":\"2024-01-30 10:11:46\",\"id\":30,\"link\":{\"path\":\"/pages/order/order\",\"name\":\"订单\",\"type\":\"shop\"},\"name\":\"订单\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/37e400c6-4e7b-4b58-941b-97aa7b77bb12.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/3610a8f3-9f38-49a4-815c-f96bb1d1fb93.png\",\"updateTime\":\"2024-01-30 10:11:46\"},{\"createTime\":\"2024-01-30 10:11:46\",\"id\":31,\"link\":{\"path\":\"/pages/message/message\",\"name\":\"留言\",\"type\":\"shop\"},\"name\":\"留言\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20240130/2ee402e1-34d4-4a3e-8686-52d5f6b6ed6b.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20240130/3d172ddd-694e-409f-bcd3-1e962c42f3b7.png\",\"updateTime\":\"2024-01-30 10:11:46\"},{\"createTime\":\"2024-01-30 10:11:46\",\"id\":32,\"link\":{\"path\":\"/pages/user/user\",\"name\":\"个人中心\",\"type\":\"shop\"},\"name\":\"我的\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/b8132392-de92-4766-9f92-c565a708f916.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20231129/2651fd5e-df00-4d57-9a88-27a181f4473f.png\",\"updateTime\":\"2024-01-30 10:11:46\"}],\"style\":{}}]', '', 1, 1706584398, 1706584398, 22, 1706584398);
INSERT INTO `la_system_log_operate` VALUES (183, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '031_地址簿 (1).png', '', 1, 1706586351, 1706586351, 5, 1706586351);
INSERT INTO `la_system_log_operate` VALUES (184, 1, 'POST', '页面装修保存', '127.0.0.1', '/api/decorate/pages/save', 'com.mdd.admin.controller.decorate.DecoratePagesController.save()', '[{\"id\":2,\"pageData\":\"[{\\\"title\\\":\\\"用户信息\\\",\\\"name\\\":\\\"user-info\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}},{\\\"title\\\":\\\"我的服务\\\",\\\"name\\\":\\\"my-service\\\",\\\"content\\\":{\\\"style\\\":1,\\\"title\\\":\\\"个人中心\\\",\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20231129/c0c0e05b-1d0d-4b37-9551-0e2b0d27be50.png\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/collection/collection\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/f4ff63a9-a1f5-45d6-88a6-a1d3e2862f4c.png\\\",\\\"name\\\":\\\"个人设置\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/user_set/user_set\\\",\\\"name\\\":\\\"个人设置\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/f899147b-afe0-4ca9-be71-d280de9d1287.png\\\",\\\"name\\\":\\\"联系客服\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/customer_service/customer_service\\\",\\\"name\\\":\\\"联系客服\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/e8de80e1-bae2-4f33-b978-321dad2d279e.png\\\",\\\"name\\\":\\\"我的钱包\\\",\\\"link\\\":{\\\"path\\\":\\\"/packages/pages/user_wallet/user_wallet\\\",\\\"name\\\":\\\"我的钱包\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240130/1a5ea583-e82e-4959-b00a-fc5d66d1bba4.png\\\",\\\"name\\\":\\\"收货地址\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/address/address\\\",\\\"name\\\":\\\"收货地址\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"title\\\":\\\"个人中心广告图\\\",\\\"name\\\":\\\"user-banner\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20231129/d3e39172-3fbf-4f9e-8356-a90a7ea1de3b.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{}}]},\\\"styles\\\":{}}]\"}]', '', 1, 1706586360, 1706586360, 7, 1706586360);
INSERT INTO `la_system_log_operate` VALUES (185, 1, 'POST', '页面装修保存', '127.0.0.1', '/api/decorate/pages/save', 'com.mdd.admin.controller.decorate.DecoratePagesController.save()', '[{\"id\":2,\"pageData\":\"[{\\\"title\\\":\\\"用户信息\\\",\\\"name\\\":\\\"user-info\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}},{\\\"title\\\":\\\"我的服务\\\",\\\"name\\\":\\\"my-service\\\",\\\"content\\\":{\\\"style\\\":1,\\\"title\\\":\\\"个人中心\\\",\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20231129/c0c0e05b-1d0d-4b37-9551-0e2b0d27be50.png\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/collection/collection\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/f4ff63a9-a1f5-45d6-88a6-a1d3e2862f4c.png\\\",\\\"name\\\":\\\"个人设置\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/user_set/user_set\\\",\\\"name\\\":\\\"个人设置\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/f899147b-afe0-4ca9-be71-d280de9d1287.png\\\",\\\"name\\\":\\\"联系客服\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/customer_service/customer_service\\\",\\\"name\\\":\\\"联系客服\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240130/1a5ea583-e82e-4959-b00a-fc5d66d1bba4.png\\\",\\\"name\\\":\\\"收货地址\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/address/address\\\",\\\"name\\\":\\\"收货地址\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"title\\\":\\\"个人中心广告图\\\",\\\"name\\\":\\\"user-banner\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20231129/d3e39172-3fbf-4f9e-8356-a90a7ea1de3b.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{}}]},\\\"styles\\\":{}}]\"}]', '', 1, 1706586417, 1706586417, 4, 1706586417);
INSERT INTO `la_system_log_operate` VALUES (186, 1, 'GET', '角色列表', '127.0.0.1', '/api/system/role/list', 'com.mdd.admin.controller.system.SystemAuthRoleController.list()', 'pageNo=1&pageSize=15', '', 1, 1706590870, 1706590870, 16, 1706590870);
INSERT INTO `la_system_log_operate` VALUES (187, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"待发货\",\"remark\":\"\",\"sort\":1,\"status\":1,\"typeId\":2,\"value\":\"1\"}]', '', 1, 1706592257, 1706592257, 13, 1706592257);
INSERT INTO `la_system_log_operate` VALUES (188, 1, 'POST', '字典数据编辑', '127.0.0.1', '/api/setting/dict/data/edit', 'com.mdd.admin.controller.setting.SettingDictDataController.edit()', '[{\"id\":7,\"name\":\"已取消\",\"remark\":\"\",\"sort\":5,\"status\":1,\"typeId\":2,\"value\":\"5\"}]', '', 1, 1706592266, 1706592266, 10, 1706592266);
INSERT INTO `la_system_log_operate` VALUES (189, 1, 'POST', '字典数据编辑', '127.0.0.1', '/api/setting/dict/data/edit', 'com.mdd.admin.controller.setting.SettingDictDataController.edit()', '[{\"id\":4,\"name\":\"待收货\",\"remark\":\"\",\"sort\":2,\"status\":1,\"typeId\":2,\"value\":\"2\"}]', '', 1, 1706592275, 1706592275, 6, 1706592275);
INSERT INTO `la_system_log_operate` VALUES (190, 1, 'POST', '字典数据编辑', '127.0.0.1', '/api/setting/dict/data/edit', 'com.mdd.admin.controller.setting.SettingDictDataController.edit()', '[{\"id\":5,\"name\":\"待评价\",\"remark\":\"\",\"sort\":3,\"status\":1,\"typeId\":2,\"value\":\"3\"}]', '', 1, 1706592280, 1706592280, 6, 1706592280);
INSERT INTO `la_system_log_operate` VALUES (191, 1, 'POST', '字典数据编辑', '127.0.0.1', '/api/setting/dict/data/edit', 'com.mdd.admin.controller.setting.SettingDictDataController.edit()', '[{\"id\":6,\"name\":\"已完成\",\"remark\":\"\",\"sort\":4,\"status\":1,\"typeId\":2,\"value\":\"4\"}]', '', 1, 1706592285, 1706592285, 7, 1706592285);
INSERT INTO `la_system_log_operate` VALUES (192, 1, 'POST', '网站配置编辑', '127.0.0.1', '/api/setting/website/save', 'com.mdd.admin.controller.setting.SettingWebsiteController.save()', '[{\"backdrop\":\"http://127.0.0.1:8082/api/uploads/image/20231129/5f928a7b-f0a0-4dd3-8a07-ddcd9816a38c.jpg\",\"favicon\":\"http://127.0.0.1:8082/api/uploads/image/20231129/b2c8e7f8-9c9a-4ac7-93a8-9674e9ed7671.jpg\",\"logo\":\"http://127.0.0.1:8082/api/uploads/image/20231129/b2c8e7f8-9c9a-4ac7-93a8-9674e9ed7671.jpg\",\"name\":\"虞美人花草后台\",\"pcDesc\":\"\",\"pcIco\":\"http://127.0.0.1:8082/api/static/pc_favicon.ico\",\"pcKeywords\":\"\",\"pcLogo\":\"http://127.0.0.1:8082/api/static/pc_logo.png\",\"pcTitle\":\"虞美人花草预定与销售小程序\",\"shopLogo\":\"http://127.0.0.1:8082/api/uploads/image/20231129/5f928a7b-f0a0-4dd3-8a07-ddcd9816a38c.jpg\",\"shopName\":\"虞美人花草预定与销售小程序\"}]', '', 1, 1706601571, 1706601571, 93, 1706601571);
INSERT INTO `la_system_log_operate` VALUES (193, 1, 'POST', '网站配置编辑', '127.0.0.1', '/api/setting/website/save', 'com.mdd.admin.controller.setting.SettingWebsiteController.save()', '[{\"backdrop\":\"http://127.0.0.1:8082/api/uploads/image/20231129/5f928a7b-f0a0-4dd3-8a07-ddcd9816a38c.jpg\",\"favicon\":\"http://127.0.0.1:8082/api/uploads/image/20231129/cac637bd-3311-4abd-9736-d1ad044e3bcf.jpg\",\"logo\":\"http://127.0.0.1:8082/api/uploads/image/20231129/cac637bd-3311-4abd-9736-d1ad044e3bcf.jpg\",\"name\":\"虞美人花草后台\",\"pcDesc\":\"\",\"pcIco\":\"http://127.0.0.1:8082/api/static/pc_favicon.ico\",\"pcKeywords\":\"\",\"pcLogo\":\"http://127.0.0.1:8082/api/static/pc_logo.png\",\"pcTitle\":\"虞美人花草预定与销售小程序\",\"shopLogo\":\"http://127.0.0.1:8082/api/uploads/image/20231129/5f928a7b-f0a0-4dd3-8a07-ddcd9816a38c.jpg\",\"shopName\":\"虞美人花草预定与销售小程序\"}]', '', 1, 1706601586, 1706601586, 63, 1706601586);
INSERT INTO `la_system_log_operate` VALUES (194, 1, 'POST', '网站配置编辑', '127.0.0.1', '/api/setting/website/save', 'com.mdd.admin.controller.setting.SettingWebsiteController.save()', '[{\"backdrop\":\"http://127.0.0.1:8082/api/uploads/image/20231129/cac637bd-3311-4abd-9736-d1ad044e3bcf.jpg\",\"favicon\":\"http://127.0.0.1:8082/api/uploads/image/20231129/cac637bd-3311-4abd-9736-d1ad044e3bcf.jpg\",\"logo\":\"http://127.0.0.1:8082/api/uploads/image/20231129/cac637bd-3311-4abd-9736-d1ad044e3bcf.jpg\",\"name\":\"虞美人花草后台\",\"pcDesc\":\"\",\"pcIco\":\"http://127.0.0.1:8082/api/static/pc_favicon.ico\",\"pcKeywords\":\"\",\"pcLogo\":\"http://127.0.0.1:8082/api/static/pc_logo.png\",\"pcTitle\":\"虞美人花草预定与销售小程序\",\"shopLogo\":\"http://127.0.0.1:8082/api/uploads/image/20231129/cac637bd-3311-4abd-9736-d1ad044e3bcf.jpg\",\"shopName\":\"虞美人花草预定与销售小程序\"}]', '', 1, 1706601600, 1706601600, 59, 1706601600);
INSERT INTO `la_system_log_operate` VALUES (195, 1, 'GET', '角色列表', '127.0.0.1', '/api/system/role/list', 'com.mdd.admin.controller.system.SystemAuthRoleController.list()', 'pageNo=1&pageSize=15', '', 1, 1706601739, 1706601739, 15, 1706601739);
INSERT INTO `la_system_log_operate` VALUES (196, 1, 'POST', '微信小程序渠道设置保存', '127.0.0.1', '/api/channel/mp/save', 'com.mdd.admin.controller.channel.ChannelMpController.save()', '[{\"appId\":\"\",\"appSecret\":\"\",\"name\":\"虞美人花草预定与销售小程序\",\"primaryId\":\"\",\"qrCode\":\"\"}]', '', 1, 1706601796, 1706601796, 27, 1706601796);
INSERT INTO `la_system_log_operate` VALUES (197, 1, 'POST', '相册文件删除', '127.0.0.1', '/api/albums/albumDel', 'com.mdd.admin.controller.AlbumsController.albumDel()', '[{\"ids\":[21]}]', '', 1, 1711857718, 1711857718, 10, 1711857718);
INSERT INTO `la_system_log_operate` VALUES (198, 1, 'POST', '相册文件删除', '127.0.0.1', '/api/albums/albumDel', 'com.mdd.admin.controller.AlbumsController.albumDel()', '[{\"ids\":[22]}]', '', 1, 1711857720, 1711857720, 5, 1711857720);
INSERT INTO `la_system_log_operate` VALUES (199, 1, 'POST', '相册文件删除', '127.0.0.1', '/api/albums/albumDel', 'com.mdd.admin.controller.AlbumsController.albumDel()', '[{\"ids\":[23]}]', '', 1, 1711857722, 1711857722, 5, 1711857722);
INSERT INTO `la_system_log_operate` VALUES (200, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '4c71aac0c45c55f679c854002a684a76.jpg', NULL, 2, 1711857773, 1711857773, 8, 1711857773);
INSERT INTO `la_system_log_operate` VALUES (201, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', 'f95d11fa1c42b394cde99cc87e8a6287.jpeg', NULL, 2, 1711857773, 1711857773, 8, 1711857773);
INSERT INTO `la_system_log_operate` VALUES (202, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '1ce3b4c6b9c06e0f1b6d9064918908fc.png', NULL, 2, 1711857773, 1711857773, 2, 1711857773);
INSERT INTO `la_system_log_operate` VALUES (203, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '56c41f07aedcfa8284118cd3a2d85ec8.jpeg', NULL, 2, 1711857773, 1711857773, 8, 1711857773);
INSERT INTO `la_system_log_operate` VALUES (204, 1, 'POST', '相册分类删除', '127.0.0.1', '/api/albums/cateDel', 'com.mdd.admin.controller.AlbumsController.cateDel()', '[{\"id\":3}]', '当前分类正被使用中,不能删除！', 2, 1711857903, 1711857903, 7, 1711857903);
INSERT INTO `la_system_log_operate` VALUES (205, 1, 'POST', '相册文件删除', '127.0.0.1', '/api/albums/albumDel', 'com.mdd.admin.controller.AlbumsController.albumDel()', '[{\"ids\":[36,35,34,32,31,30,29,28,27,26,25,24,20,19,18,17,16,15,14,13]}]', '', 1, 1711857918, 1711857918, 54, 1711857918);
INSERT INTO `la_system_log_operate` VALUES (206, 1, 'POST', '相册文件删除', '127.0.0.1', '/api/albums/albumDel', 'com.mdd.admin.controller.AlbumsController.albumDel()', '[{\"ids\":[12,11,10,9,8,7,6,5,4,3,2,1]}]', '', 1, 1711857922, 1711857922, 27, 1711857922);
INSERT INTO `la_system_log_operate` VALUES (207, 1, 'POST', '相册分类删除', '127.0.0.1', '/api/albums/cateDel', 'com.mdd.admin.controller.AlbumsController.cateDel()', '[{\"id\":1}]', '', 1, 1711857926, 1711857926, 7, 1711857926);
INSERT INTO `la_system_log_operate` VALUES (208, 1, 'POST', '相册分类重命名', '127.0.0.1', '/api/albums/cateRename', 'com.mdd.admin.controller.AlbumsController.cateRename()', '[{\"id\":3,\"name\":\"商品图片\"}]', '', 1, 1711857943, 1711857943, 4, 1711857943);
INSERT INTO `la_system_log_operate` VALUES (209, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '4c71aac0c45c55f679c854002a684a76.jpg', NULL, 2, 1711857957, 1711857957, 8, 1711857957);
INSERT INTO `la_system_log_operate` VALUES (210, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '56c41f07aedcfa8284118cd3a2d85ec8.jpeg', NULL, 2, 1711857957, 1711857957, 8, 1711857957);
INSERT INTO `la_system_log_operate` VALUES (211, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', 'f95d11fa1c42b394cde99cc87e8a6287.jpeg', '', 1, 1711857957, 1711857957, 17, 1711857957);
INSERT INTO `la_system_log_operate` VALUES (212, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '1ce3b4c6b9c06e0f1b6d9064918908fc.png', '', 1, 1711857957, 1711857957, 9, 1711857957);
INSERT INTO `la_system_log_operate` VALUES (213, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '56c41f07aedcfa8284118cd3a2d85ec8.jpeg', '', 1, 1711857976, 1711857976, 5, 1711857976);
INSERT INTO `la_system_log_operate` VALUES (214, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '4c71aac0c45c55f679c854002a684a76.jpg', '', 1, 1711857984, 1711857984, 6, 1711857984);
INSERT INTO `la_system_log_operate` VALUES (215, 1, 'POST', '页面装修保存', '127.0.0.1', '/api/decorate/pages/save', 'com.mdd.admin.controller.decorate.DecoratePagesController.save()', '[{\"id\":1,\"pageData\":\"[{\\\"title\\\":\\\"搜索\\\",\\\"name\\\":\\\"search\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}},{\\\"title\\\":\\\"首页轮播图\\\",\\\"name\\\":\\\"banner\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20240331/aabf4b32-a6cb-4678-9f62-9f80057f808f.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/0b2c3758-c72f-4fbc-a7de-f532928b2f30.png\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/111644eb-d87e-4c60-8432-6df93181e544.jpg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/cc478a0f-9284-4185-80c5-a633a07077d9.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"title\\\":\\\"导航菜单\\\",\\\"name\\\":\\\"nav\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20231201/40c92d84-af7d-46cd-8f39-8d9841398112.png\\\",\\\"name\\\":\\\"鲜花分类\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/flower_category/flower_category\\\",\\\"name\\\":\\\"鲜花分类\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231201/bf135182-88ed-412d-a794-5328e3c177c2.png\\\",\\\"name\\\":\\\"鲜花列表\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/flower/flower\\\",\\\"name\\\":\\\"鲜花列表\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231201/2fdbfffd-3b9e-4394-8ea5-249b04c5de90.png\\\",\\\"name\\\":\\\"资讯中心\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/news/news\\\",\\\"name\\\":\\\"文章资讯\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231201/0e33d4f0-f9ac-431b-babb-787ae466eeed.png\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/collection/collection\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/f4ff63a9-a1f5-45d6-88a6-a1d3e2862f4c.png\\\",\\\"name\\\":\\\"个人设置\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/user_set/user_set\\\",\\\"name\\\":\\\"个人设置\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/f899147b-afe0-4ca9-be71-d280de9d1287.png\\\",\\\"name\\\":\\\"联系客服\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/customer_service/customer_service\\\",\\\"name\\\":\\\"联系客服\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231201/07bc4c93-b363-4b5d-bcf8-a7ac64aed339.png\\\",\\\"name\\\":\\\"关于我们\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/as_us/as_us\\\",\\\"name\\\":\\\"关于我们\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"id\\\":\\\"l84almsk2uhyf\\\",\\\"title\\\":\\\"资讯\\\",\\\"name\\\":\\\"news\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}}]\"}]', '', 1, 1711858027, 1711858027, 6, 1711858027);
INSERT INTO `la_system_log_operate` VALUES (216, 1, 'POST', '页面装修保存', '127.0.0.1', '/api/decorate/pages/save', 'com.mdd.admin.controller.decorate.DecoratePagesController.save()', '[{\"id\":2,\"pageData\":\"[{\\\"title\\\":\\\"用户信息\\\",\\\"name\\\":\\\"user-info\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}},{\\\"title\\\":\\\"我的服务\\\",\\\"name\\\":\\\"my-service\\\",\\\"content\\\":{\\\"style\\\":1,\\\"title\\\":\\\"个人中心\\\",\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20231129/c0c0e05b-1d0d-4b37-9551-0e2b0d27be50.png\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/collection/collection\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/f4ff63a9-a1f5-45d6-88a6-a1d3e2862f4c.png\\\",\\\"name\\\":\\\"个人设置\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/user_set/user_set\\\",\\\"name\\\":\\\"个人设置\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/f899147b-afe0-4ca9-be71-d280de9d1287.png\\\",\\\"name\\\":\\\"联系客服\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/customer_service/customer_service\\\",\\\"name\\\":\\\"联系客服\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240130/1a5ea583-e82e-4959-b00a-fc5d66d1bba4.png\\\",\\\"name\\\":\\\"收货地址\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/address/address\\\",\\\"name\\\":\\\"收货地址\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"title\\\":\\\"个人中心广告图\\\",\\\"name\\\":\\\"user-banner\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20240331/cc478a0f-9284-4185-80c5-a633a07077d9.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{}}]},\\\"styles\\\":{}}]\"}]', '', 1, 1711858072, 1711858072, 4, 1711858072);
INSERT INTO `la_system_log_operate` VALUES (217, 1, 'POST', '页面装修保存', '127.0.0.1', '/api/decorate/pages/save', 'com.mdd.admin.controller.decorate.DecoratePagesController.save()', '[{\"id\":1,\"pageData\":\"[{\\\"title\\\":\\\"搜索\\\",\\\"name\\\":\\\"search\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}},{\\\"title\\\":\\\"首页轮播图\\\",\\\"name\\\":\\\"banner\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20240331/aabf4b32-a6cb-4678-9f62-9f80057f808f.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/0b2c3758-c72f-4fbc-a7de-f532928b2f30.png\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/111644eb-d87e-4c60-8432-6df93181e544.jpg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/cc478a0f-9284-4185-80c5-a633a07077d9.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"title\\\":\\\"导航菜单\\\",\\\"name\\\":\\\"nav\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20231201/40c92d84-af7d-46cd-8f39-8d9841398112.png\\\",\\\"name\\\":\\\"商品分类\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/goods_category/goods_category\\\",\\\"name\\\":\\\"商品分类\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231201/bf135182-88ed-412d-a794-5328e3c177c2.png\\\",\\\"name\\\":\\\"商品列表\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/goods/goods\\\",\\\"name\\\":\\\"商品列表\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231201/2fdbfffd-3b9e-4394-8ea5-249b04c5de90.png\\\",\\\"name\\\":\\\"资讯中心\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/news/news\\\",\\\"name\\\":\\\"文章资讯\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231201/0e33d4f0-f9ac-431b-babb-787ae466eeed.png\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/collection/collection\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/f4ff63a9-a1f5-45d6-88a6-a1d3e2862f4c.png\\\",\\\"name\\\":\\\"个人设置\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/user_set/user_set\\\",\\\"name\\\":\\\"个人设置\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231129/f899147b-afe0-4ca9-be71-d280de9d1287.png\\\",\\\"name\\\":\\\"联系客服\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/customer_service/customer_service\\\",\\\"name\\\":\\\"联系客服\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20231201/07bc4c93-b363-4b5d-bcf8-a7ac64aed339.png\\\",\\\"name\\\":\\\"关于我们\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/as_us/as_us\\\",\\\"name\\\":\\\"关于我们\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"id\\\":\\\"l84almsk2uhyf\\\",\\\"title\\\":\\\"资讯\\\",\\\"name\\\":\\\"news\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}}]\"}]', '', 1, 1711858106, 1711858106, 4, 1711858106);
INSERT INTO `la_system_log_operate` VALUES (218, 1, 'POST', '微信小程序渠道设置保存', '127.0.0.1', '/api/channel/mp/save', 'com.mdd.admin.controller.channel.ChannelMpController.save()', '[{\"appId\":\"wx5ba80b232c38351a\",\"appSecret\":\"aab7536dc0c4515260fbdc549d073af2\",\"name\":\"酷选精场小程序\",\"primaryId\":\"\",\"qrCode\":\"\"}]', '', 1, 1711858233, 1711858233, 41, 1711858233);
INSERT INTO `la_system_log_operate` VALUES (219, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"\",\"id\":501,\"isCache\":0,\"isDisable\":0,\"isShow\":1,\"menuIcon\":\"el-icon-Basketball\",\"menuName\":\"网站设置\",\"menuSort\":10,\"menuType\":\"M\",\"params\":\"\",\"paths\":\"website\",\"perms\":\"\",\"pid\":0,\"selected\":\"\"}]', '', 1, 1711858578, 1711858578, 11, 1711858578);
INSERT INTO `la_system_log_operate` VALUES (220, 1, 'POST', '菜单编辑', '127.0.0.1', '/api/system/menu/edit', 'com.mdd.admin.controller.system.SystemAuthMenuController.edit()', '[{\"component\":\"\",\"id\":500,\"isCache\":0,\"isDisable\":0,\"isShow\":0,\"menuIcon\":\"el-icon-Setting\",\"menuName\":\"系统设置\",\"menuSort\":0,\"menuType\":\"M\",\"params\":\"\",\"paths\":\"setting\",\"perms\":\"\",\"pid\":0,\"selected\":\"\"}]', '', 1, 1711858587, 1711858587, 4, 1711858587);
INSERT INTO `la_system_log_operate` VALUES (221, 1, 'GET', '角色列表', '127.0.0.1', '/api/system/role/list', 'com.mdd.admin.controller.system.SystemAuthRoleController.list()', 'pageNo=1&pageSize=15', '', 1, 1711858623, 1711858623, 26, 1711858623);
INSERT INTO `la_system_log_operate` VALUES (222, 1, 'POST', '余额调整', '127.0.0.1', '/api/user/adjustWallet', 'com.mdd.admin.controller.UserController.adjustWallet()', '[{\"action\":1,\"amount\":0,\"remark\":\"\",\"userId\":1}]', '', 1, 1711860318, 1711860318, 63, 1711860318);
INSERT INTO `la_system_log_operate` VALUES (223, 1, 'POST', '余额调整', '127.0.0.1', '/api/user/adjustWallet', 'com.mdd.admin.controller.UserController.adjustWallet()', '[{\"action\":1,\"amount\":1000000,\"remark\":\"\",\"userId\":1}]', '\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'money\' at row 1\r\n### The error may exist in com/mdd/common/mapper/user/UserMapper.java (best guess)\r\n### The error may involve com.mdd.common.mapper.user.UserMapper.updateById-Inline\r\n### The error occurred while setting parameters\r\n### SQL: UPDATE la_user  SET sn=?, avatar=?, real_name=?, nickname=?, username=?, password=?, mobile=?, money=?, channel=?, salt=?, sex=?, is_disable=?, is_delete=?, last_login_ip=?, last_login_time=?, create_time=?, update_time=?, delete_time=?, is_new=?  WHERE id=?\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'money\' at row 1\n; Data truncation: Out of range value for column \'money\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'money\' at row 1', 2, 1711860323, 1711860323, 78, 1711860323);
INSERT INTO `la_system_log_operate` VALUES (224, 1, 'POST', '余额调整', '127.0.0.1', '/api/user/adjustWallet', 'com.mdd.admin.controller.UserController.adjustWallet()', '[{\"action\":1,\"amount\":1000000,\"remark\":\"\",\"userId\":1}]', '', 1, 1711860353, 1711860353, 12, 1711860353);
INSERT INTO `la_system_log_operate` VALUES (225, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '3.1订单 (1).png', '', 1, 1711872904, 1711872904, 41, 1711872904);
INSERT INTO `la_system_log_operate` VALUES (226, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '3.1订单.png', '', 1, 1711872904, 1711872904, 42, 1711872904);
INSERT INTO `la_system_log_operate` VALUES (227, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '3.1我的-选中.png', '', 1, 1711872904, 1711872904, 55, 1711872904);
INSERT INTO `la_system_log_operate` VALUES (228, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '3.1 评论.png', '', 1, 1711872904, 1711872904, 55, 1711872904);
INSERT INTO `la_system_log_operate` VALUES (229, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '3.1我的.png', '', 1, 1711872904, 1711872904, 65, 1711872904);
INSERT INTO `la_system_log_operate` VALUES (230, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '3.1 评论 (1).png', '', 1, 1711872904, 1711872904, 67, 1711872904);
INSERT INTO `la_system_log_operate` VALUES (231, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '3.1购物车-选中.png', '', 1, 1711872904, 1711872904, 32, 1711872904);
INSERT INTO `la_system_log_operate` VALUES (232, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '3.1首页.png', '', 1, 1711872904, 1711872904, 33, 1711872904);
INSERT INTO `la_system_log_operate` VALUES (233, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '3.1首页-选中.png', '', 1, 1711872904, 1711872904, 48, 1711872904);
INSERT INTO `la_system_log_operate` VALUES (234, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '3.1购物车.png', '', 1, 1711872904, 1711872904, 48, 1711872904);
INSERT INTO `la_system_log_operate` VALUES (235, 1, 'POST', '底部导航编辑', '127.0.0.1', '/api/decorate/tabbar/save', 'com.mdd.admin.controller.decorate.DecorateTabbarController.save()', '[{\"list\":[{\"createTime\":\"2024-01-30 11:13:18\",\"id\":33,\"link\":{\"path\":\"/pages/index/index\",\"name\":\"商城首页\",\"type\":\"shop\"},\"name\":\"首页\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20240331/0decbc48-f3e5-4aea-923b-ec080f575af7.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20240331/6c1b1aa2-9cf5-4eb1-94ce-98a8972d8903.png\",\"updateTime\":\"2024-01-30 11:13:18\"},{\"createTime\":\"2024-01-30 11:13:18\",\"id\":34,\"link\":{\"path\":\"/pages/cart/cart\",\"name\":\"购物车\",\"type\":\"shop\"},\"name\":\"购物车\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20240331/79d8ad7b-bdfa-4dec-be40-47f9caafb417.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20240331/3d4d21f9-01a1-4117-9cdd-9692ab0b4eae.png\",\"updateTime\":\"2024-01-30 11:13:18\"},{\"createTime\":\"2024-01-30 11:13:18\",\"id\":35,\"link\":{\"path\":\"/pages/order/order\",\"name\":\"订单\",\"type\":\"shop\"},\"name\":\"订单\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20240331/819394bc-a90c-4630-a2d9-2e523c6019fd.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20240331/21ea197b-3df1-42d3-8c07-939ad62df82f.png\",\"updateTime\":\"2024-01-30 11:13:18\"},{\"createTime\":\"2024-01-30 11:13:18\",\"id\":36,\"link\":{\"path\":\"/pages/message/message\",\"name\":\"留言\",\"type\":\"shop\"},\"name\":\"留言\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20240331/177aa560-5538-41d8-968e-66edd10365b4.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20240331/36da0a87-f2d6-4530-968a-f2a39764f6d5.png\",\"updateTime\":\"2024-01-30 11:13:18\"},{\"createTime\":\"2024-01-30 11:13:18\",\"id\":37,\"link\":{\"path\":\"/pages/user/user\",\"name\":\"个人中心\",\"type\":\"shop\"},\"name\":\"我的\",\"selected\":\"http://127.0.0.1:8082/api/uploads/image/20240331/d22a72ad-3e52-475f-9ca2-02ba63d45b34.png\",\"unselected\":\"http://127.0.0.1:8082/api/uploads/image/20240331/f8c2f34a-ee63-47a4-827a-5c4abd87c7ee.png\",\"updateTime\":\"2024-01-30 11:13:18\"}],\"style\":{}}]', '', 1, 1711872970, 1711872970, 31, 1711872970);
INSERT INTO `la_system_log_operate` VALUES (236, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '3.1定位.png', '', 1, 1711873152, 1711873152, 5, 1711873152);
INSERT INTO `la_system_log_operate` VALUES (237, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '设置.png', '', 1, 1711873152, 1711873152, 5, 1711873152);
INSERT INTO `la_system_log_operate` VALUES (238, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '3.1收藏-选中.png', '', 1, 1711873152, 1711873152, 5, 1711873152);
INSERT INTO `la_system_log_operate` VALUES (239, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '3.1-客服 (1).png', '', 1, 1711873152, 1711873152, 5, 1711873152);
INSERT INTO `la_system_log_operate` VALUES (240, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '3.1-提示.png', '', 1, 1711873152, 1711873152, 5, 1711873152);
INSERT INTO `la_system_log_operate` VALUES (241, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '3.1 全部商品.png', '', 1, 1711873197, 1711873197, 5, 1711873197);
INSERT INTO `la_system_log_operate` VALUES (242, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '3.1列表.png', '', 1, 1711873197, 1711873197, 15, 1711873197);
INSERT INTO `la_system_log_operate` VALUES (243, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '3.1类目.png', '', 1, 1711873219, 1711873219, 5, 1711873219);
INSERT INTO `la_system_log_operate` VALUES (244, 1, 'POST', '页面装修保存', '127.0.0.1', '/api/decorate/pages/save', 'com.mdd.admin.controller.decorate.DecoratePagesController.save()', '[{\"id\":1,\"pageData\":\"[{\\\"title\\\":\\\"搜索\\\",\\\"name\\\":\\\"search\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}},{\\\"title\\\":\\\"首页轮播图\\\",\\\"name\\\":\\\"banner\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20240331/aabf4b32-a6cb-4678-9f62-9f80057f808f.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/0b2c3758-c72f-4fbc-a7de-f532928b2f30.png\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/111644eb-d87e-4c60-8432-6df93181e544.jpg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/cc478a0f-9284-4185-80c5-a633a07077d9.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"title\\\":\\\"导航菜单\\\",\\\"name\\\":\\\"nav\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20240331/2c9e1b89-e901-42d3-800b-ba0003a613a4.png\\\",\\\"name\\\":\\\"商品分类\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/goods_category/goods_category\\\",\\\"name\\\":\\\"商品分类\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/a368f17d-3edc-4174-b740-6efd43b43834.png\\\",\\\"name\\\":\\\"商品列表\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/goods/goods\\\",\\\"name\\\":\\\"商品列表\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/177aa560-5538-41d8-968e-66edd10365b4.png\\\",\\\"name\\\":\\\"资讯中心\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/news/news\\\",\\\"name\\\":\\\"文章资讯\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/d2dc9f40-76c7-4699-b556-d0c849471c88.png\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/collection/collection\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/f2a54b31-7373-49d2-a31b-db4d7ce68bd9.png\\\",\\\"name\\\":\\\"个人设置\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/user_set/user_set\\\",\\\"name\\\":\\\"个人设置\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/044b8478-121a-45ef-a8f9-66d02160ee3b.png\\\",\\\"name\\\":\\\"联系客服\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/customer_service/customer_service\\\",\\\"name\\\":\\\"联系客服\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/61e77f6c-c85d-4a73-8c8e-debf6bb3c9db.png\\\",\\\"name\\\":\\\"关于我们\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/as_us/as_us\\\",\\\"name\\\":\\\"关于我们\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"id\\\":\\\"l84almsk2uhyf\\\",\\\"title\\\":\\\"资讯\\\",\\\"name\\\":\\\"news\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}}]\"}]', '', 1, 1711873250, 1711873250, 6, 1711873250);
INSERT INTO `la_system_log_operate` VALUES (245, 1, 'POST', '页面装修保存', '127.0.0.1', '/api/decorate/pages/save', 'com.mdd.admin.controller.decorate.DecoratePagesController.save()', '[{\"id\":2,\"pageData\":\"[{\\\"title\\\":\\\"用户信息\\\",\\\"name\\\":\\\"user-info\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}},{\\\"title\\\":\\\"我的服务\\\",\\\"name\\\":\\\"my-service\\\",\\\"content\\\":{\\\"style\\\":1,\\\"title\\\":\\\"个人中心\\\",\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20240331/d2dc9f40-76c7-4699-b556-d0c849471c88.png\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/collection/collection\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/f2a54b31-7373-49d2-a31b-db4d7ce68bd9.png\\\",\\\"name\\\":\\\"个人设置\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/user_set/user_set\\\",\\\"name\\\":\\\"个人设置\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/044b8478-121a-45ef-a8f9-66d02160ee3b.png\\\",\\\"name\\\":\\\"联系客服\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/customer_service/customer_service\\\",\\\"name\\\":\\\"联系客服\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/86a241f0-4c07-459d-b7ac-ba330e504484.png\\\",\\\"name\\\":\\\"收货地址\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/address/address\\\",\\\"name\\\":\\\"收货地址\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"title\\\":\\\"个人中心广告图\\\",\\\"name\\\":\\\"user-banner\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20240331/cc478a0f-9284-4185-80c5-a633a07077d9.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{}}]},\\\"styles\\\":{}}]\"}]', '', 1, 1711873270, 1711873270, 4, 1711873270);
INSERT INTO `la_system_log_operate` VALUES (246, 1, 'POST', '文章分类编辑', '127.0.0.1', '/api/article/cate/edit', 'com.mdd.admin.controller.ArtCateController.edit()', '[{\"id\":2,\"isShow\":1,\"name\":\"服装前沿\",\"sort\":0}]', '', 1, 1711873351, 1711873351, 5, 1711873351);
INSERT INTO `la_system_log_operate` VALUES (247, 1, 'POST', '文章分类编辑', '127.0.0.1', '/api/article/cate/edit', 'com.mdd.admin.controller.ArtCateController.edit()', '[{\"id\":1,\"isShow\":1,\"name\":\"社会热点\",\"sort\":0}]', '', 1, 1711873366, 1711873366, 5, 1711873366);
INSERT INTO `la_system_log_operate` VALUES (248, 1, 'POST', '相册分类新增', '127.0.0.1', '/api/albums/cateAdd', 'com.mdd.admin.controller.AlbumsController.cateAdd()', '[{\"name\":\"新闻\",\"pid\":0,\"type\":10}]', '', 1, 1711873464, 1711873464, 3, 1711873464);
INSERT INTO `la_system_log_operate` VALUES (249, 1, 'POST', '相册分类重命名', '127.0.0.1', '/api/albums/cateRename', 'com.mdd.admin.controller.AlbumsController.cateRename()', '[{\"id\":7,\"name\":\"文章\"}]', '', 1, 1711873472, 1711873472, 4, 1711873472);
INSERT INTO `la_system_log_operate` VALUES (250, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '2656f6b3-ff6a-4b38-aa2c-33d8066fd863.jpg', '', 1, 1711873483, 1711873483, 4, 1711873483);
INSERT INTO `la_system_log_operate` VALUES (251, 1, 'POST', '文章编辑', '127.0.0.1', '/api/article/edit', 'com.mdd.admin.controller.ArticleController.edit()', '[{\"author\":\"都市丽人\",\"cid\":2,\"content\":\"<p style=\\\"text-align: left;\\\"><br></p><p style=\\\"text-align: start;\\\">3月27日，港股上市公司<a href=\\\"http://brand.efu.com.cn/brandshow-929247.html\\\" target=\\\"_blank\\\">都市丽人</a>(中国)控股有限公司(股份代码:2298)发布2023年业绩业绩公告，公告内容显示：</p><p style=\\\"text-align: start;\\\">　　2023年度，<a href=\\\"http://brand.efu.com.cn/brandshow-929247.html\\\" target=\\\"_blank\\\">都市丽人</a>销售收入为***27.57亿，同比2022年30.09亿销售收入减少约8.37%，其中自营/联营店铺销售收入约为12.12亿，渠道收入占比44%，加盟商端销售收入约为9.07亿，渠道收入占比32.9%，电子商务销售收入约为5.24亿，渠道收入占比19%，其它渠道销售收入约为1.14亿，渠道收入占比4.1%。</p><p style=\\\"text-align: start;\\\">　　毛利率方面，毛利率上升至约47.5%(二零二二年：46.4%)，主要是由于供应链管理、产品营运及产品规划能力持续改善，导致产品售罄增加及销售折扣减少。</p><p style=\\\"text-align: start;\\\"><strong> 二零二三年年业务回顾分析</strong></p><p style=\\\"text-align: start;\\\"><strong> 以战略为***，构建强势品牌力</strong></p><p style=\\\"text-align: start;\\\">　　实施多品牌战略，对都市丽人主品牌、<a href=\\\"http://brand.efu.com.cn/brandshow-146376.html\\\" target=\\\"_blank\\\">欧迪芬</a>及纯绵居物品牌定位校准，构建了高、中、大众，高度协调配合的品牌组合，以满足不同细分市场的消费者需求。</p><p style=\\\"text-align: start;\\\">　　都市丽人25周年品牌战略升级暨24春夏新品发布会，于二零二三年八月在广东东莞圆满落幕，发布会正式官宣都市丽人新的品牌战略，重磅推出新的产品系列;同时，联合亿邦智库，Promostyl，中国纺织品商业协会<a href=\\\"http://brand.efu.com.cn/list-1-12-0-0-0-0-1.html\\\" target=\\\"_blank\\\">内衣</a>专业委员会共同发布《2023<a href=\\\"http://brand.efu.com.cn/list-1-12-65-0-0-0-1.html\\\" target=\\\"_blank\\\">女性内衣</a>行业消费趋势研究报告》，为行业健康发展提供参考和启发，确定都市丽人行业的地位。</p><p style=\\\"text-align: start;\\\">　　持续优化品牌营销策略，一方面，有效整合终端营销活动，提升整体营销效率;另一方面，建立并优化门店广告分级沟通体系，更好突出产品独特卖点的同时，让价格沟通更直观明确，给顾客更清晰的视觉展示，提升顾客消费体验;此外，升级新品推广内容，强化产品心智，沉淀品牌资产，并协同线上小程序及线下门店，形成统一势能。</p><p style=\\\"text-align: start;\\\"><strong> 以消费者需求为导向，打造「好而不贵」的产品</strong></p><p style=\\\"text-align: start;\\\">　　继续强化市场和消费者洞察，根据不同细分市场的需求，打造适配的产品组合。</p><p style=\\\"text-align: start;\\\">　　在产品上寻求创新突破，聚焦材料、技术、版型创新，不断挖掘产品核心竞争力，同时，联合供应商围绕产品研发、面料集约、成本控制，进行产品共创，在***产品品质，提高产品市场敏感性的同时，降低产品成本，提升产品竞争力。</p><p style=\\\"text-align: start;\\\">　　持续打造爆品矩阵，联合材料供应商、工厂，共同开发爆品材料，推进爆品的迭代升级和创新。二零二三年推出塑颜C、蜜桃杯、聚薄杯、高弹裤、茶舒裤、舒柔裤、无尘棉、软绵绵、热可可、润肤衣等爆款产品，获得市场良好反饋。</p><p style=\\\"text-align: start;\\\">　　不断强化供应链管理能力，通过材料开发创新、采购、生产工艺及流程的不断优化，以及供应商管理体系的持续完善，在***产品品质的基础上，提高供应链快反能力，降低成本。</p><p style=\\\"text-align: start;\\\"><strong> 集中资源，推进渠道战略布局，实现渠道突破</strong></p><p style=\\\"text-align: start;\\\">　　二零二三年启动的县镇战役，在强化下沉市场布局方面，已取得阶段性成果，开店数量实现显着突破，二零二三年，加盟及联营渠道新开店铺数量800多家，同比增加超70%。</p><p style=\\\"text-align: start;\\\">　　持续优化渠道分级分类标准，为商品渠道匹配奠定更好基础，提升整体门店效益。</p><p style=\\\"text-align: start;\\\">　　全渠道布局，不断强化线上线下融合发展，在私域布局方面，以会员运营为基础，完善到店服务，同时，小程序承接离店购物全时空需求;在公域引流方面，通过京东到家、美团闪购等即时销售，结合抖音和视频号直播，为门店引流的同时促进门店业績提升，形成线上线下互动体验模式。</p><p style=\\\"text-align: start;\\\">　　多措并举提升顾客到店体验，例如，升级试衣间布置及场景功能，以满足不同顾客的需求。</p><p style=\\\"text-align: start;\\\"><strong> 持续推进数字化转型，助力运营效率提升</strong></p><p style=\\\"text-align: start;\\\">　　二零二三年，集团继续围绕数字化规划，以消费者为中心、以数字化运营为目标，完成了全域消费者管理平台、B2B系统平台、数据中台和数据治理等多个重点项目的落地。为集团业务变革及整体运营效率提升奠定了良好基础。</p><p style=\\\"text-align: start;\\\">　　建立应用的全域消费者平台，将充分挖掘6,000多万会员的价值，在实现各渠道会员数据互通的基础上，通过统一标签体系及会员全生命周期营销场景的搭建，实现精准营销推广，并结合社群管理平台赋能终端，为业績持续增长提供强大动力。</p><p style=\\\"text-align: start;\\\">　　B2B系统平台进一步升级优化，在原有功能基础上，增加了商品运营营销功能，上线直播预告、提醒、分享及商品推送功能，同时，搭建数字报表，支持商品补货精准决策，B2B订货量持续增长。</p><p style=\\\"text-align: start;\\\">　　数据治理和数据中台项目取得阶段性成果，在数据中台基础上，建立了商品、渠道、会员和零售的管理驾驶舱，为实现数据驱动决策，全面提升运营效能奠定了坚实基础。</p><p style=\\\"text-align: start;\\\"><strong> 二零二四年年业务部署方向</strong></p><p style=\\\"text-align: start;\\\">　　在品牌方面，我们将以爆品营销的方式带动品牌力的增长，持续构建都市丽人强大的品牌势能。二零二四年三月，都市丽人正式成为中国国家花样游泳队官方合作伙伴，都市丽人与国家花样游泳队的战略合作不仅在产品输出上实现了「刚柔并济」与「舒适又有型」的契合，而且通过品牌形象的强化和品牌价值的提升，为塑造国民品牌形象奠定了坚实基础;</p><p style=\\\"text-align: start;\\\">　　在产品方面，我们将继续以消费者需求为导向，持续完善产品创新研发体系，不断强化产品的品质，同时，推进商品渠道精准匹配，从而更精准、高效地满足消费者需求;</p><p style=\\\"text-align: start;\\\">　　在渠道方面，进一步推进「千店战役」，实现品牌力与销售规模的双***，并统筹兼顾其他各层级市场的布局和发展。在强化渠道店铺布局的基础上，打造高效终端，全面提升单店竞争力。</p><p style=\\\"text-align: start;\\\">　　内容引用来源：都市丽人截至二零二三年十二月三十一日止年度之全年业绩公告</p>\",\"id\":3,\"image\":\"http://127.0.0.1:8082/api/uploads/image/20240331/f45f2a33-855a-4fd5-ab69-e1ac4e4c7bda.jpg\",\"intro\":\"年收入27.57亿，毛利率约47.5%，都市丽人2023年度业绩如何？\",\"isShow\":1,\"sort\":0,\"summary\":\"2023年度，都市丽人销售收入为***27.57亿，同比2022年30.09亿销售收入减少约8.37%，其中自营/联营店铺销售收入约为12.12亿，渠道收入占比44%，加盟商端销售收入约为9.07亿，渠道收入占比32.9%，电子商务销售收入约为5.24亿，渠道收入占比19%，其它渠道销售收入约为1.14亿，渠道收入占比4.1%。\",\"title\":\"年收入27.57亿，毛利率约47.5%，都市丽人2023年度业绩如何？\",\"visit\":9}]', '', 1, 1711873488, 1711873488, 11, 1711873488);
INSERT INTO `la_system_log_operate` VALUES (252, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', 'Xw2ujNZi0BlCIQzkZXmuBw.jpg', '', 1, 1711874592, 1711874592, 4, 1711874592);
INSERT INTO `la_system_log_operate` VALUES (253, 1, 'POST', '商品编辑', '127.0.0.1', '/api/goods/edit', 'com.mdd.admin.controller.shop.ShopGoodsController.edit()', '[{\"categoryId\":5,\"descript\":\"BROOKINGS女士大衣\",\"detail\":\"<p><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/XmNKs1uyjqXonn6qZvqVMg.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/X8YhIO8qyEHTx5AzwLed5w.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/to87jnL2aRo8dQlMNSBQlQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/ygoauMjua8l1qIhowpVfwQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/0DvY8CuCBIWWf7ojqa_Qpw.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/X31m1nWr273qz9syfmN6Gg.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/Ftzdg6IfMKCmPNP6raLXbA.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/bQhyoyt13uNRpxsaNO-e8w.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/xaGDgcKEpqz_f75BRaUgpg.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/6u65w7tzNQVpx3-1TVnV3g.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/9vU8WmoGNjVubV4SHbKRGw.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/r9RCOJepVPfWqEm5Y7Ur_Q.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/pAILjAjrfXqJlWkPlcK7PQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/hWDwxUCodemtbgU_wm-nJQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/El6-CV4RWTcia0z6spkx-A.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/Bzqwdn9eSEGKUokySC5xbw.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/WGVGOJSbSsC4Dh9z0qGAfA.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/Yp0WT8ZfmRoqmfwuWcbMVg.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/_6AeV575fsL-9Sdd-5t6ig.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/chGGiQwXpdiDfliEVm8Kgw.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/nnqAfHOk9em_N9kjU0H29Q.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/9_ojIcVpV8GC31CWbPbQVA.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/m0gvK3ZBHZ-_QdktcSGiTA.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/KdYb6noTHkdGRHKZ4u4jUA.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/></p>\",\"goodsName\":\"简奢风 桑蚕丝+羊驼毛双面呢西装大衣女秋冬新款单排扣毛呢外套女\",\"id\":2,\"image\":\"http://127.0.0.1:8082/api/uploads/image/20240331/c21afdd3-ae40-47e1-a965-d0e2028d4e47.jpg\",\"isHot\":\"1\",\"isOnSale\":\"1\",\"price\":1080,\"sales\":200,\"sort\":1,\"stock\":50}]', '', 1, 1711874682, 1711874682, 7, 1711874682);
INSERT INTO `la_system_log_operate` VALUES (254, 1, 'POST', '商品分类编辑', '127.0.0.1', '/api/category/edit', 'com.mdd.admin.controller.shop.ShopCategoryController.edit()', '[{\"id\":2,\"name\":\"服装鞋帽\",\"pid\":0,\"sort\":1}]', '', 1, 1711874713, 1711874713, 4, 1711874713);
INSERT INTO `la_system_log_operate` VALUES (255, 1, 'POST', '商品分类编辑', '127.0.0.1', '/api/category/edit', 'com.mdd.admin.controller.shop.ShopCategoryController.edit()', '[{\"id\":2,\"name\":\"女装\",\"pid\":0,\"sort\":1}]', '', 1, 1711874799, 1711874799, 4, 1711874799);
INSERT INTO `la_system_log_operate` VALUES (256, 1, 'POST', '商品分类编辑', '127.0.0.1', '/api/category/edit', 'com.mdd.admin.controller.shop.ShopCategoryController.edit()', '[{\"id\":1,\"name\":\"男装\",\"pid\":0,\"sort\":0}]', '', 1, 1711874811, 1711874811, 3, 1711874811);
INSERT INTO `la_system_log_operate` VALUES (257, 1, 'POST', '商品分类编辑', '127.0.0.1', '/api/category/edit', 'com.mdd.admin.controller.shop.ShopCategoryController.edit()', '[{\"id\":5,\"name\":\"女士大衣\",\"pid\":2,\"sort\":1}]', '', 1, 1711874832, 1711874832, 4, 1711874832);
INSERT INTO `la_system_log_operate` VALUES (258, 1, 'POST', '商品分类编辑', '127.0.0.1', '/api/category/edit', 'com.mdd.admin.controller.shop.ShopCategoryController.edit()', '[{\"id\":3,\"name\":\"男士大衣\",\"pid\":1,\"sort\":0}]', '', 1, 1711874840, 1711874840, 3, 1711874840);
INSERT INTO `la_system_log_operate` VALUES (259, 1, 'POST', '商品分类编辑', '127.0.0.1', '/api/category/edit', 'com.mdd.admin.controller.shop.ShopCategoryController.edit()', '[{\"id\":4,\"name\":\"女士风衣\",\"pid\":2,\"sort\":0}]', '', 1, 1711874874, 1711874874, 4, 1711874874);
INSERT INTO `la_system_log_operate` VALUES (260, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', 'fjN7PBvp4mQ5rnm1BJwkaw.jpg', '', 1, 1711874926, 1711874926, 5, 1711874926);
INSERT INTO `la_system_log_operate` VALUES (261, 1, 'POST', '商品编辑', '127.0.0.1', '/api/goods/edit', 'com.mdd.admin.controller.shop.ShopGoodsController.edit()', '[{\"categoryId\":4,\"descript\":\"班俏(BANQIAO)女士风衣\",\"detail\":\"<p><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/5f928a7b-f0a0-4dd3-8a07-ddcd9816a38c.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/a35e958e-1c9a-4a71-a8cc-0c0e30913a76.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/b2c8e7f8-9c9a-4ac7-93a8-9674e9ed7671.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/42ea84c8-72dc-4881-bfe6-532e744cc9f1.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><br><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/uwkr2gEP2yyMw-Nukpy4rQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/aFdWMIz82Dv3ZBNzx_bD-g.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/2BVo3kgF4-xBmPBkTlhgtg.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/iAGrVuzSp153kXi6qrXQyA.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/hQsCiT7jSYdEodMGeUfi5w.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/8cf2bc82-eb97-4079-91f9-b8832bcd7535.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/f0da2ec0-a79c-4528-970b-692497214147.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/e0ec7241-38b0-40f3-883b-6671fdd92ef5.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/e205e290-88b4-4ade-b413-3f9e5220ac6a.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/71dbc9ed-c5d8-4ea0-a939-64078455c151.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/></p>\",\"goodsName\":\"班俏BANQIAO风衣夹克短薄外套女士春秋2020新款韩版宽松矮小个子时尚气质洋气外套\",\"id\":1,\"image\":\"http://127.0.0.1:8082/api/uploads/image/20240331/8e6acdcd-3132-43e4-bba2-b04e3da43e07.jpg\",\"isHot\":\"1\",\"isOnSale\":\"1\",\"price\":108,\"sales\":999,\"sort\":0,\"stock\":100}]', '\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'goods_name\' at row 1\r\n### The error may exist in com/mdd/common/mapper/shop/ShopGoodsMapper.java (best guess)\r\n### The error may involve com.mdd.common.mapper.shop.ShopGoodsMapper.updateById-Inline\r\n### The error occurred while setting parameters\r\n### SQL: UPDATE la_shop_goods  SET goods_name=?, image=?, descript=?, detail=?, category_id=?, price=?, sales=?, stock=?, sort=?, is_on_sale=?, create_time=?, update_time=?, is_hot=?  WHERE id=?\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'goods_name\' at row 1\n; Data truncation: Data too long for column \'goods_name\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'goods_name\' at row 1', 2, 1711874956, 1711874956, 7, 1711874956);
INSERT INTO `la_system_log_operate` VALUES (262, 1, 'POST', '商品编辑', '127.0.0.1', '/api/goods/edit', 'com.mdd.admin.controller.shop.ShopGoodsController.edit()', '[{\"categoryId\":4,\"descript\":\"班俏(BANQIAO)女士风衣\",\"detail\":\"<p><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/5f928a7b-f0a0-4dd3-8a07-ddcd9816a38c.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/a35e958e-1c9a-4a71-a8cc-0c0e30913a76.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/b2c8e7f8-9c9a-4ac7-93a8-9674e9ed7671.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/42ea84c8-72dc-4881-bfe6-532e744cc9f1.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><br><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/uwkr2gEP2yyMw-Nukpy4rQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/aFdWMIz82Dv3ZBNzx_bD-g.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/2BVo3kgF4-xBmPBkTlhgtg.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/iAGrVuzSp153kXi6qrXQyA.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/hQsCiT7jSYdEodMGeUfi5w.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/8cf2bc82-eb97-4079-91f9-b8832bcd7535.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/f0da2ec0-a79c-4528-970b-692497214147.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/e0ec7241-38b0-40f3-883b-6671fdd92ef5.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/e205e290-88b4-4ade-b413-3f9e5220ac6a.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"http://127.0.0.1:8082/api/uploads/image/20231129/71dbc9ed-c5d8-4ea0-a939-64078455c151.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/></p>\",\"goodsName\":\"班俏BANQIAO风衣夹克短薄外套女士春秋2020新款韩版宽松矮小个子时尚气质洋气外套\",\"id\":1,\"image\":\"http://127.0.0.1:8082/api/uploads/image/20240331/8e6acdcd-3132-43e4-bba2-b04e3da43e07.jpg\",\"isHot\":\"1\",\"isOnSale\":\"1\",\"price\":108,\"sales\":999,\"sort\":0,\"stock\":100}]', '', 1, 1711874974, 1711874974, 5, 1711874974);
INSERT INTO `la_system_log_operate` VALUES (263, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', 'logo.png', '', 1, 1711875566, 1711875566, 4, 1711875566);
INSERT INTO `la_system_log_operate` VALUES (264, 1, 'POST', '网站配置编辑', '127.0.0.1', '/api/setting/website/save', 'com.mdd.admin.controller.setting.SettingWebsiteController.save()', '[{\"backdrop\":\"http://127.0.0.1:8082/api/uploads/image/20240331/f45f2a33-855a-4fd5-ab69-e1ac4e4c7bda.jpg\",\"favicon\":\"http://127.0.0.1:8082/api/uploads/image/20240331/c5793a19-f079-4ff6-9cf3-25f48fd8732a.png\",\"logo\":\"http://127.0.0.1:8082/api/uploads/image/20240331/c5793a19-f079-4ff6-9cf3-25f48fd8732a.png\",\"name\":\"酷选精场后台\",\"pcDesc\":\"\",\"pcIco\":\"http://127.0.0.1:8082/api/static/pc_favicon.ico\",\"pcKeywords\":\"\",\"pcLogo\":\"http://127.0.0.1:8082/api/static/pc_logo.png\",\"pcTitle\":\"虞美人花草预定与销售小程序\",\"shopLogo\":\"http://127.0.0.1:8082/api/uploads/image/20240331/c5793a19-f079-4ff6-9cf3-25f48fd8732a.png\",\"shopName\":\"酷选精场小程序\"}]', '', 1, 1711875585, 1711875586, 54, 1711875586);
INSERT INTO `la_system_log_operate` VALUES (265, 1, 'POST', '微信小程序渠道设置保存', '127.0.0.1', '/api/channel/mp/save', 'com.mdd.admin.controller.channel.ChannelMpController.save()', '[{\"appId\":\"wx5ba80b232c38351a\",\"appSecret\":\"aab7536dc0c4515260fbdc549d073af2\",\"name\":\"酷选精场小程序\",\"primaryId\":\"wx5ba80b232c38351a\",\"qrCode\":\"\"}]', '', 1, 1711883930, 1711883930, 56, 1711883930);
INSERT INTO `la_system_log_operate` VALUES (266, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '收藏.png', '', 1, 1711886708, 1711886708, 14, 1711886708);
INSERT INTO `la_system_log_operate` VALUES (267, 1, 'POST', '相册文件删除', '127.0.0.1', '/api/albums/albumDel', 'com.mdd.admin.controller.AlbumsController.albumDel()', '[{\"ids\":[63]}]', '', 1, 1711886730, 1711886730, 9, 1711886730);
INSERT INTO `la_system_log_operate` VALUES (268, 1, 'POST', '相册文件删除', '127.0.0.1', '/api/albums/albumDel', 'com.mdd.admin.controller.AlbumsController.albumDel()', '[{\"ids\":[53]}]', '', 1, 1711886734, 1711886734, 5, 1711886734);
INSERT INTO `la_system_log_operate` VALUES (269, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '3.1收藏.png', '', 1, 1711886737, 1711886737, 6, 1711886737);
INSERT INTO `la_system_log_operate` VALUES (270, 1, 'POST', '页面装修保存', '127.0.0.1', '/api/decorate/pages/save', 'com.mdd.admin.controller.decorate.DecoratePagesController.save()', '[{\"id\":1,\"pageData\":\"[{\\\"title\\\":\\\"搜索\\\",\\\"name\\\":\\\"search\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}},{\\\"title\\\":\\\"首页轮播图\\\",\\\"name\\\":\\\"banner\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20240331/aabf4b32-a6cb-4678-9f62-9f80057f808f.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/0b2c3758-c72f-4fbc-a7de-f532928b2f30.png\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/111644eb-d87e-4c60-8432-6df93181e544.jpg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/cc478a0f-9284-4185-80c5-a633a07077d9.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"title\\\":\\\"导航菜单\\\",\\\"name\\\":\\\"nav\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20240331/2c9e1b89-e901-42d3-800b-ba0003a613a4.png\\\",\\\"name\\\":\\\"商品分类\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/goods_category/goods_category\\\",\\\"name\\\":\\\"商品分类\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/a368f17d-3edc-4174-b740-6efd43b43834.png\\\",\\\"name\\\":\\\"商品列表\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/goods/goods\\\",\\\"name\\\":\\\"商品列表\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/177aa560-5538-41d8-968e-66edd10365b4.png\\\",\\\"name\\\":\\\"资讯中心\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/news/news\\\",\\\"name\\\":\\\"文章资讯\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/39045b65-6401-4574-a5d3-5f1afb2a65b5.png\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/collection/collection\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/f2a54b31-7373-49d2-a31b-db4d7ce68bd9.png\\\",\\\"name\\\":\\\"个人设置\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/user_set/user_set\\\",\\\"name\\\":\\\"个人设置\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/044b8478-121a-45ef-a8f9-66d02160ee3b.png\\\",\\\"name\\\":\\\"联系客服\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/customer_service/customer_service\\\",\\\"name\\\":\\\"联系客服\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/61e77f6c-c85d-4a73-8c8e-debf6bb3c9db.png\\\",\\\"name\\\":\\\"关于我们\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/as_us/as_us\\\",\\\"name\\\":\\\"关于我们\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"id\\\":\\\"l84almsk2uhyf\\\",\\\"title\\\":\\\"资讯\\\",\\\"name\\\":\\\"news\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}}]\"}]', '', 1, 1711886742, 1711886742, 7, 1711886742);
INSERT INTO `la_system_log_operate` VALUES (271, 1, 'POST', '页面装修保存', '127.0.0.1', '/api/decorate/pages/save', 'com.mdd.admin.controller.decorate.DecoratePagesController.save()', '[{\"id\":2,\"pageData\":\"[{\\\"title\\\":\\\"用户信息\\\",\\\"name\\\":\\\"user-info\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}},{\\\"title\\\":\\\"我的服务\\\",\\\"name\\\":\\\"my-service\\\",\\\"content\\\":{\\\"style\\\":1,\\\"title\\\":\\\"个人中心\\\",\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20240331/39045b65-6401-4574-a5d3-5f1afb2a65b5.png\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/collection/collection\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/f2a54b31-7373-49d2-a31b-db4d7ce68bd9.png\\\",\\\"name\\\":\\\"个人设置\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/user_set/user_set\\\",\\\"name\\\":\\\"个人设置\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/044b8478-121a-45ef-a8f9-66d02160ee3b.png\\\",\\\"name\\\":\\\"联系客服\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/customer_service/customer_service\\\",\\\"name\\\":\\\"联系客服\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/86a241f0-4c07-459d-b7ac-ba330e504484.png\\\",\\\"name\\\":\\\"收货地址\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/address/address\\\",\\\"name\\\":\\\"收货地址\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"title\\\":\\\"个人中心广告图\\\",\\\"name\\\":\\\"user-banner\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20240331/cc478a0f-9284-4185-80c5-a633a07077d9.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{}}]},\\\"styles\\\":{}}]\"}]', '', 1, 1711886750, 1711886750, 4, 1711886750);
INSERT INTO `la_system_log_operate` VALUES (272, 1, 'POST', '余额调整', '127.0.0.1', '/api/user/adjustWallet', 'com.mdd.admin.controller.UserController.adjustWallet()', '[{\"action\":1,\"amount\":1000000,\"remark\":\"\",\"userId\":1}]', '', 1, 1711887127, 1711887127, 39, 1711887127);
INSERT INTO `la_system_log_operate` VALUES (273, 1, 'GET', '角色列表', '127.0.0.1', '/api/system/role/list', 'com.mdd.admin.controller.system.SystemAuthRoleController.list()', 'pageNo=1&pageSize=15', '', 1, 1711887178, 1711887178, 18, 1711887178);
INSERT INTO `la_system_log_operate` VALUES (274, 1, 'GET', '角色列表', '127.0.0.1', '/api/system/role/list', 'com.mdd.admin.controller.system.SystemAuthRoleController.list()', 'pageNo=1&pageSize=15', '', 1, 1711888837, 1711888837, 17, 1711888837);
INSERT INTO `la_system_log_operate` VALUES (275, 1, 'POST', '微信小程序渠道设置保存', '127.0.0.1', '/api/channel/mp/save', 'com.mdd.admin.controller.channel.ChannelMpController.save()', '[{\"appId\":\"wx5ba80b232c38351a\",\"appSecret\":\"aab7536dc0c4515260fbdc549d073af2\",\"name\":\"手机平板商城小程序\",\"primaryId\":\"wx5ba80b232c38351a\",\"qrCode\":\"\"}]', '', 1, 1713065708, 1713065708, 45, 1713065708);
INSERT INTO `la_system_log_operate` VALUES (276, 1, 'POST', '相册文件删除', '127.0.0.1', '/api/albums/albumDel', 'com.mdd.admin.controller.AlbumsController.albumDel()', '[{\"ids\":[62]}]', '', 1, 1713065791, 1713065791, 10, 1713065791);
INSERT INTO `la_system_log_operate` VALUES (277, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', 'ca8aac1328089d4ca268dbb9586bd68b.jpg', NULL, 2, 1713065811, 1713065811, 7, 1713065811);
INSERT INTO `la_system_log_operate` VALUES (278, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', 'ca8aac1328089d4ca268dbb9586bd68b.jpg', '', 1, 1713065873, 1713065873, 58, 1713065873);
INSERT INTO `la_system_log_operate` VALUES (279, 1, 'POST', '相册文件删除', '127.0.0.1', '/api/albums/albumDel', 'com.mdd.admin.controller.AlbumsController.albumDel()', '[{\"ids\":[59]}]', '', 1, 1713065944, 1713065944, 14, 1713065944);
INSERT INTO `la_system_log_operate` VALUES (280, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '6dd9668c7f5a1a3156577330670461ff.jpg', '', 1, 1713065950, 1713065950, 7, 1713065950);
INSERT INTO `la_system_log_operate` VALUES (281, 1, 'POST', '网站配置编辑', '127.0.0.1', '/api/setting/website/save', 'com.mdd.admin.controller.setting.SettingWebsiteController.save()', '[{\"backdrop\":\"http://127.0.0.1:8082/api/uploads/image/20240414/18857c25-9b86-434f-bf9d-54ec8870c691.jpg\",\"favicon\":\"http://127.0.0.1:8082/api/uploads/image/20240414/fd3115b3-1765-4516-8c2f-7999079a4d34.jpg\",\"logo\":\"http://127.0.0.1:8082/api/uploads/image/20240414/fd3115b3-1765-4516-8c2f-7999079a4d34.jpg\",\"name\":\"手机平板商城小程序后台\",\"pcDesc\":\"\",\"pcIco\":\"http://127.0.0.1:8082/api/static/pc_favicon.ico\",\"pcKeywords\":\"\",\"pcLogo\":\"http://127.0.0.1:8082/api/static/pc_logo.png\",\"pcTitle\":\"酷选精场小程序\",\"shopLogo\":\"http://127.0.0.1:8082/api/uploads/image/20240414/fd3115b3-1765-4516-8c2f-7999079a4d34.jpg\",\"shopName\":\"手机平板商城小程序\"}]', '', 1, 1713065954, 1713065954, 93, 1713065954);
INSERT INTO `la_system_log_operate` VALUES (282, 1, 'POST', '商品分类编辑', '127.0.0.1', '/api/category/edit', 'com.mdd.admin.controller.shop.ShopCategoryController.edit()', '[{\"id\":2,\"name\":\"手机\",\"pid\":0,\"sort\":1}]', '', 1, 1713066271, 1713066271, 6, 1713066271);
INSERT INTO `la_system_log_operate` VALUES (283, 1, 'POST', '商品分类编辑', '127.0.0.1', '/api/category/edit', 'com.mdd.admin.controller.shop.ShopCategoryController.edit()', '[{\"id\":1,\"name\":\"平板\",\"pid\":0,\"sort\":0}]', '', 1, 1713066280, 1713066280, 4, 1713066280);
INSERT INTO `la_system_log_operate` VALUES (284, 1, 'POST', '商品分类编辑', '127.0.0.1', '/api/category/edit', 'com.mdd.admin.controller.shop.ShopCategoryController.edit()', '[{\"id\":5,\"name\":\"Apple\",\"pid\":2,\"sort\":1}]', '', 1, 1713181611, 1713181611, 9, 1713181611);
INSERT INTO `la_system_log_operate` VALUES (285, 1, 'POST', '商品分类编辑', '127.0.0.1', '/api/category/edit', 'com.mdd.admin.controller.shop.ShopCategoryController.edit()', '[{\"id\":4,\"name\":\"三星\",\"pid\":2,\"sort\":0}]', '', 1, 1713181626, 1713181626, 5, 1713181626);
INSERT INTO `la_system_log_operate` VALUES (286, 1, 'POST', '商品分类编辑', '127.0.0.1', '/api/category/edit', 'com.mdd.admin.controller.shop.ShopCategoryController.edit()', '[{\"id\":3,\"name\":\"苹果\",\"pid\":1,\"sort\":0}]', '', 1, 1713181648, 1713181648, 5, 1713181648);
INSERT INTO `la_system_log_operate` VALUES (287, 1, 'POST', '商品分类新增', '127.0.0.1', '/api/category/add', 'com.mdd.admin.controller.shop.ShopCategoryController.add()', '[{\"name\":\"三星\",\"pid\":1,\"sort\":0}]', '', 1, 1713181660, 1713181660, 3, 1713181660);
INSERT INTO `la_system_log_operate` VALUES (288, 1, 'POST', '商品分类新增', '127.0.0.1', '/api/category/add', 'com.mdd.admin.controller.shop.ShopCategoryController.add()', '[{\"name\":\"华为\",\"pid\":1,\"sort\":0}]', '', 1, 1713181670, 1713181670, 3, 1713181670);
INSERT INTO `la_system_log_operate` VALUES (289, 1, 'POST', '商品分类新增', '127.0.0.1', '/api/category/add', 'com.mdd.admin.controller.shop.ShopCategoryController.add()', '[{\"name\":\"华为\",\"pid\":2,\"sort\":0}]', '', 1, 1713181676, 1713181676, 3, 1713181676);
INSERT INTO `la_system_log_operate` VALUES (290, 1, 'POST', '商品分类编辑', '127.0.0.1', '/api/category/edit', 'com.mdd.admin.controller.shop.ShopCategoryController.edit()', '[{\"id\":3,\"name\":\"苹果\",\"pid\":1,\"sort\":1}]', '', 1, 1713181686, 1713181686, 6, 1713181686);
INSERT INTO `la_system_log_operate` VALUES (291, 1, 'POST', '相册文件删除', '127.0.0.1', '/api/albums/albumDel', 'com.mdd.admin.controller.AlbumsController.albumDel()', '[{\"ids\":[61]}]', '', 1, 1713181894, 1713181894, 8, 1713181894);
INSERT INTO `la_system_log_operate` VALUES (292, 1, 'POST', '相册文件删除', '127.0.0.1', '/api/albums/albumDel', 'com.mdd.admin.controller.AlbumsController.albumDel()', '[{\"ids\":[60]}]', '', 1, 1713181898, 1713181898, 5, 1713181898);
INSERT INTO `la_system_log_operate` VALUES (293, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', 'B-BiBzaNkIeDRSi5DAaBfQ.jpg', '', 1, 1713181907, 1713181907, 11, 1713181907);
INSERT INTO `la_system_log_operate` VALUES (294, 1, 'POST', '商品编辑', '127.0.0.1', '/api/goods/edit', 'com.mdd.admin.controller.shop.ShopGoodsController.edit()', '[{\"categoryId\":5,\"descript\":\"全新4800万像素主摄上位；开心上镜大作上手速度； A16仿生芯片Pro级实力认证；\",\"detail\":\"<p><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/6zPgSGJSFZBIJNpfcjNZdQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/></p>\",\"goodsName\":\"Apple iPhone 15 256G 黑色 移动联通电信手机 5G全网通手机\",\"id\":10,\"image\":\"http://127.0.0.1:8082/api/uploads/image/20240415/5f56ae12-f8d7-4980-94b3-3c29b17a1989.jpg\",\"isHot\":\"1\",\"isOnSale\":\"1\",\"price\":5999,\"sales\":200,\"sort\":1,\"stock\":50}]', '', 1, 1713181993, 1713181993, 10, 1713181993);
INSERT INTO `la_system_log_operate` VALUES (295, 1, 'POST', '商品编辑', '127.0.0.1', '/api/goods/edit', 'com.mdd.admin.controller.shop.ShopGoodsController.edit()', '[{\"categoryId\":3,\"descript\":\"由 M2 强势驱动，ProMotion自适应刷新屏幕，支持 Pencil （第二代)  \",\"detail\":\"<p><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/3VMHueoikoykgPKKNhHqyg.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/Z1jcG42Cy6B_144cJZJNmQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/6Tg9Em4bVedZaDX9DO7xJw.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/Ucz7qAZojv1hTDxFH2hopA.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/y7Uu2ThA7rHcUesMMaWuRg.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/xqryhLbOhH0TB-L9UuhycQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/></p>\",\"goodsName\":\"Apple iPad Pro 12.9英寸平板电脑 2022年款 256G WLAN版 M2芯片 Liquid视网膜XDR屏 MNXR3CH/A 深空灰色\",\"id\":8,\"image\":\"http://127.0.0.1:8082/api/uploads/image/20240331/c21afdd3-ae40-47e1-a965-d0e2028d4e47.jpg\",\"isHot\":\"1\",\"isOnSale\":\"1\",\"price\":9349,\"sales\":200,\"sort\":1,\"stock\":50}]', '\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'goods_name\' at row 1\r\n### The error may exist in com/mdd/common/mapper/shop/ShopGoodsMapper.java (best guess)\r\n### The error may involve com.mdd.common.mapper.shop.ShopGoodsMapper.updateById-Inline\r\n### The error occurred while setting parameters\r\n### SQL: UPDATE la_shop_goods  SET goods_name=?, image=?, descript=?, detail=?, category_id=?, price=?, sales=?, stock=?, sort=?, is_on_sale=?, create_time=?, update_time=?, is_hot=?  WHERE id=?\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'goods_name\' at row 1\n; Data truncation: Data too long for column \'goods_name\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'goods_name\' at row 1', 2, 1713182085, 1713182085, 76, 1713182085);
INSERT INTO `la_system_log_operate` VALUES (296, 1, 'POST', '商品编辑', '127.0.0.1', '/api/goods/edit', 'com.mdd.admin.controller.shop.ShopGoodsController.edit()', '[{\"categoryId\":3,\"descript\":\"由 M2 强势驱动，ProMotion自适应刷新屏幕，支持 Pencil （第二代)  \",\"detail\":\"<p><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/3VMHueoikoykgPKKNhHqyg.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/Z1jcG42Cy6B_144cJZJNmQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/6Tg9Em4bVedZaDX9DO7xJw.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/Ucz7qAZojv1hTDxFH2hopA.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/y7Uu2ThA7rHcUesMMaWuRg.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/xqryhLbOhH0TB-L9UuhycQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/></p>\",\"goodsName\":\"Apple iPad Pro 12.9英寸平板电脑 2022年款 256G WLAN版 M2芯片 Liquid视网膜XDR屏 MNXR3CH/A 深空灰色\",\"id\":8,\"image\":\"http://127.0.0.1:8082/api/uploads/image/20240331/c21afdd3-ae40-47e1-a965-d0e2028d4e47.jpg\",\"isHot\":\"1\",\"isOnSale\":\"1\",\"price\":9349,\"sales\":200,\"sort\":1,\"stock\":50}]', '', 1, 1713182101, 1713182101, 6, 1713182101);
INSERT INTO `la_system_log_operate` VALUES (297, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', 'YKuTnPShhnLrsA_KMwIM3A.jpg', '', 1, 1713182121, 1713182121, 5, 1713182121);
INSERT INTO `la_system_log_operate` VALUES (298, 1, 'POST', '商品编辑', '127.0.0.1', '/api/goods/edit', 'com.mdd.admin.controller.shop.ShopGoodsController.edit()', '[{\"categoryId\":3,\"descript\":\"由 M2 强势驱动，ProMotion自适应刷新屏幕，支持 Pencil （第二代)  \",\"detail\":\"<p><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/3VMHueoikoykgPKKNhHqyg.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/Z1jcG42Cy6B_144cJZJNmQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/6Tg9Em4bVedZaDX9DO7xJw.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/Ucz7qAZojv1hTDxFH2hopA.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/y7Uu2ThA7rHcUesMMaWuRg.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/xqryhLbOhH0TB-L9UuhycQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/></p>\",\"goodsName\":\"Apple iPad Pro 12.9英寸平板电脑 2022年款 256G WLAN版 M2芯片 Liquid视网膜XDR屏 MNXR3CH/A 深空灰色\",\"id\":8,\"image\":\"http://127.0.0.1:8082/api/uploads/image/20240415/2ec06d29-3a5c-4c48-8723-6450bac923cc.jpg\",\"isHot\":\"0\",\"isOnSale\":\"1\",\"price\":9349,\"sales\":200,\"sort\":1,\"stock\":50}]', '', 1, 1713182125, 1713182125, 6, 1713182125);
INSERT INTO `la_system_log_operate` VALUES (299, 1, 'POST', '商品分类编辑', '127.0.0.1', '/api/category/edit', 'com.mdd.admin.controller.shop.ShopCategoryController.edit()', '[{\"id\":3,\"name\":\"Apple\",\"pid\":1,\"sort\":1}]', '', 1, 1713182138, 1713182138, 3, 1713182138);
INSERT INTO `la_system_log_operate` VALUES (300, 1, 'POST', '商品删除', '127.0.0.1', '/api/goods/del', 'com.mdd.admin.controller.shop.ShopGoodsController.del()', '[{\"id\":6}]', '', 1, 1713182144, 1713182144, 8, 1713182144);
INSERT INTO `la_system_log_operate` VALUES (301, 1, 'POST', '商品删除', '127.0.0.1', '/api/goods/del', 'com.mdd.admin.controller.shop.ShopGoodsController.del()', '[{\"id\":4}]', '', 1, 1713182145, 1713182145, 4, 1713182145);
INSERT INTO `la_system_log_operate` VALUES (302, 1, 'POST', '商品删除', '127.0.0.1', '/api/goods/del', 'com.mdd.admin.controller.shop.ShopGoodsController.del()', '[{\"id\":2}]', '', 1, 1713182146, 1713182146, 5, 1713182146);
INSERT INTO `la_system_log_operate` VALUES (303, 1, 'POST', '商品删除', '127.0.0.1', '/api/goods/del', 'com.mdd.admin.controller.shop.ShopGoodsController.del()', '[{\"id\":9}]', '', 1, 1713182147, 1713182147, 6, 1713182147);
INSERT INTO `la_system_log_operate` VALUES (304, 1, 'POST', '商品删除', '127.0.0.1', '/api/goods/del', 'com.mdd.admin.controller.shop.ShopGoodsController.del()', '[{\"id\":7}]', '', 1, 1713182148, 1713182148, 5, 1713182148);
INSERT INTO `la_system_log_operate` VALUES (305, 1, 'POST', '商品删除', '127.0.0.1', '/api/goods/del', 'com.mdd.admin.controller.shop.ShopGoodsController.del()', '[{\"id\":5}]', '', 1, 1713182149, 1713182149, 5, 1713182149);
INSERT INTO `la_system_log_operate` VALUES (306, 1, 'POST', '商品删除', '127.0.0.1', '/api/goods/del', 'com.mdd.admin.controller.shop.ShopGoodsController.del()', '[{\"id\":3}]', '', 1, 1713182151, 1713182151, 4, 1713182151);
INSERT INTO `la_system_log_operate` VALUES (307, 1, 'POST', '商品删除', '127.0.0.1', '/api/goods/del', 'com.mdd.admin.controller.shop.ShopGoodsController.del()', '[{\"id\":1}]', '', 1, 1713182152, 1713182152, 4, 1713182152);
INSERT INTO `la_system_log_operate` VALUES (308, 1, 'POST', '相册文件删除', '127.0.0.1', '/api/albums/albumDel', 'com.mdd.admin.controller.AlbumsController.albumDel()', '[{\"ids\":[40]}]', '', 1, 1713182398, 1713182398, 5, 1713182398);
INSERT INTO `la_system_log_operate` VALUES (309, 1, 'POST', '相册文件删除', '127.0.0.1', '/api/albums/albumDel', 'com.mdd.admin.controller.AlbumsController.albumDel()', '[{\"ids\":[39]}]', '', 1, 1713182399, 1713182399, 4, 1713182399);
INSERT INTO `la_system_log_operate` VALUES (310, 1, 'POST', '相册文件删除', '127.0.0.1', '/api/albums/albumDel', 'com.mdd.admin.controller.AlbumsController.albumDel()', '[{\"ids\":[38]}]', '', 1, 1713182401, 1713182401, 5, 1713182401);
INSERT INTO `la_system_log_operate` VALUES (311, 1, 'POST', '相册文件删除', '127.0.0.1', '/api/albums/albumDel', 'com.mdd.admin.controller.AlbumsController.albumDel()', '[{\"ids\":[37]}]', '', 1, 1713182403, 1713182403, 4, 1713182403);
INSERT INTO `la_system_log_operate` VALUES (312, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', 'dd14283f098b30e6d5ff3d3f26addfca.jpeg', '', 1, 1713182407, 1713182407, 5, 1713182407);
INSERT INTO `la_system_log_operate` VALUES (313, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '427890c8b15a88b3f013fb2c700f7fa8.jpeg', '', 1, 1713182410, 1713182410, 6, 1713182410);
INSERT INTO `la_system_log_operate` VALUES (314, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '8876e6524849d593fae9254fb03d874a.jpeg', '', 1, 1713182413, 1713182413, 5, 1713182413);
INSERT INTO `la_system_log_operate` VALUES (315, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '1a9933b1ba8b75c67a00032776383880.jpeg', '', 1, 1713182443, 1713182443, 5, 1713182443);
INSERT INTO `la_system_log_operate` VALUES (316, 1, 'POST', '页面装修保存', '127.0.0.1', '/api/decorate/pages/save', 'com.mdd.admin.controller.decorate.DecoratePagesController.save()', '[{\"id\":1,\"pageData\":\"[{\\\"title\\\":\\\"搜索\\\",\\\"name\\\":\\\"search\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}},{\\\"title\\\":\\\"首页轮播图\\\",\\\"name\\\":\\\"banner\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20240415/66f2ca35-a5d3-4916-917d-fd75f5f6da14.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240415/5a172fbd-d204-4e84-ae63-31b9e0adc22f.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240415/50aa8f3e-33d2-41ef-9070-2fe0a3f0711c.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240415/ff25f47b-3adb-4f30-8a16-425de826b6e5.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/index/index\\\",\\\"name\\\":\\\"商城首页\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"title\\\":\\\"导航菜单\\\",\\\"name\\\":\\\"nav\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20240331/2c9e1b89-e901-42d3-800b-ba0003a613a4.png\\\",\\\"name\\\":\\\"商品分类\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/goods_category/goods_category\\\",\\\"name\\\":\\\"商品分类\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/a368f17d-3edc-4174-b740-6efd43b43834.png\\\",\\\"name\\\":\\\"商品列表\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/goods/goods\\\",\\\"name\\\":\\\"商品列表\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/177aa560-5538-41d8-968e-66edd10365b4.png\\\",\\\"name\\\":\\\"资讯中心\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/news/news\\\",\\\"name\\\":\\\"文章资讯\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/39045b65-6401-4574-a5d3-5f1afb2a65b5.png\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/collection/collection\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/f2a54b31-7373-49d2-a31b-db4d7ce68bd9.png\\\",\\\"name\\\":\\\"个人设置\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/user_set/user_set\\\",\\\"name\\\":\\\"个人设置\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/044b8478-121a-45ef-a8f9-66d02160ee3b.png\\\",\\\"name\\\":\\\"联系客服\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/customer_service/customer_service\\\",\\\"name\\\":\\\"联系客服\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/61e77f6c-c85d-4a73-8c8e-debf6bb3c9db.png\\\",\\\"name\\\":\\\"关于我们\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/as_us/as_us\\\",\\\"name\\\":\\\"关于我们\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"id\\\":\\\"l84almsk2uhyf\\\",\\\"title\\\":\\\"资讯\\\",\\\"name\\\":\\\"news\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}}]\"}]', '', 1, 1713182447, 1713182447, 6, 1713182447);
INSERT INTO `la_system_log_operate` VALUES (317, 1, 'POST', '文章分类编辑', '127.0.0.1', '/api/article/cate/edit', 'com.mdd.admin.controller.ArtCateController.edit()', '[{\"id\":2,\"isShow\":1,\"name\":\"科技前沿\",\"sort\":0}]', '', 1, 1713182476, 1713182476, 5, 1713182476);
INSERT INTO `la_system_log_operate` VALUES (318, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', '661cedbd8e9f097dd057069c_1024.jpg', '', 1, 1713182573, 1713182573, 5, 1713182573);
INSERT INTO `la_system_log_operate` VALUES (319, 1, 'POST', '文章编辑', '127.0.0.1', '/api/article/edit', 'com.mdd.admin.controller.ArticleController.edit()', '[{\"author\":\"三星\",\"cid\":2,\"content\":\"<p style=\\\"text-align: start;\\\"><span style=\\\"color: rgb(59, 59, 59); background-color: rgb(255, 255, 255);\\\">具体来说，1 月份月产量为 2150 万台，2 月份为 2300 万台，3 月份为 2000 万台。1 月和 2 月产量分别比目标高 36% 和 28%，3 月产量超出目标 5%。整体来看，一季度总产量（6450 万台）比目标（5300 万台）高出 22%。</span></p><p style=\\\"text-align: start;\\\"><br></p><p style=\\\"text-align: start;\\\">韩媒分析称，三星一季度智能手机和平板电脑产量超出目标 22% 的原因似乎是，为了在下半年推出新的折叠手机屏之前确保稳定的库存。此外，加上旗舰手机 S24 系列引领的设备端 AI（人工智能）营销效应，印度等地区低价智能手机销量的扩大也促成了产量的增加。</p><p style=\\\"text-align: start;\\\">韩媒预测称，考虑到三星一季度智能手机和平板电脑产量超出原定目标 22%，如果二季度产量没有远低于预期，上半年整体产量有望超出预期。</p><p style=\\\"text-align: start;\\\"><img src=\\\"http://zkres1.myzaker.com/202404/661cedbd8e9f097dd057069d_1024.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"width: 820px;height: 228.233px;\\\"><span style=\\\"color: rgb(59, 59, 59); background-color: rgb(255, 255, 255);\\\">相关报道</span></p><p style=\\\"text-align: start;\\\"><br></p><p style=\\\"text-align: start;\\\">去年底，三星计划今年智能手机出货量总计达 2.53 亿台。这个数字不仅包括今年新产品的出货量，还包括去年发布的旧型号在今年的出货量。其中，5100 万台为 S 系列、折叠屏手机等旗舰机型，1.58 亿台为 A 系列等中端机型，4400 万台为 ODM 机型。</p>\",\"id\":3,\"image\":\"http://127.0.0.1:8082/api/uploads/image/20240415/c04e5b2f-ee1c-4263-898a-4fa1f10981ff.jpg\",\"intro\":\"三星一季度手机和平板产量超出目标 22% 高达 6450 万台\",\"isShow\":1,\"sort\":0,\"summary\":\"【CNMO 科技消息】CNMO 从韩媒获悉，业内人士 15 日透露，三星一季度智能手机和平板电脑的生产总量为 6450 万部，比今年业务计划中最初设定的目标—— 5300 万台多了 1150 万台。据悉，这个数字不包括中国闻泰科技等公司生产的 ODM（原始设计制造商）机型数量。\",\"title\":\"三星一季度手机和平板产量超出目标 22% 高达 6450 万台\",\"visit\":12}]', '', 1, 1713182604, 1713182604, 10, 1713182604);
INSERT INTO `la_system_log_operate` VALUES (320, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', 'd009b3de9c82d15855808f78302265d5bd3e42ab.jpg', '', 1, 1713182670, 1713182670, 4, 1713182670);
INSERT INTO `la_system_log_operate` VALUES (321, 1, 'POST', '文章编辑', '127.0.0.1', '/api/article/edit', 'com.mdd.admin.controller.ArticleController.edit()', '[{\"author\":\"一一\",\"cid\":1,\"content\":\"<p style=\\\"text-align: justify;\\\"><br></p><p style=\\\"text-align: justify;\\\"><br></p><p>作为专注“硬”科技的新媒体，雷科技以及旗下账号持续观察科技行业、追踪产业趋势、解析前沿技术、体验创新产品，给读者提供有价值的内容。开年，我们推出“雷科技·年度”专题，其中“2024瞭望台”系列将结合我们的洞察，对2024年的科技产业的行业、技术、公司与产品进行前瞻展望，一起窥探潮水的方向。欢迎订阅关注。</p><p><br></p><p>2023年，是安卓平板全面复兴的一年，各大品牌都推出了新品，完成了从入门到中高端产品的全面覆盖。不过，2023年平板市场，作为平板电脑缔造者的苹果却让人意外地缺位了一整年，没有发布任何一款新品。</p><p><br></p><p>2024年，一月份基本没有平板产品发布，但不少新品已有爆料消息释放。各大厂商都在摩拳擦掌，准备在2024年的平板市场上大展拳脚。</p><p><br></p><h2>iPad Pro领衔，一堆重磅平板在路上</h2><p><br></p><p><strong>1、苹果：iPad进一步高端化，定价创纪录</strong></p><p><br></p><p>2023年年底，彭博记者、知名苹果爆料人Mark Gurman表示，苹果将于2024年对iPad产品线做出重要调整。未来一年，苹果带来多款平板新品。</p><p><br></p><p>其中，OLED版iPad Pro可能是最让人期待的苹果平板，它将搭载显示效果更好、功耗更低、成本更高的OLED面板，起售价也将逼近万元，再次刷新iPad的定价。<strong>据韩媒The Elec报道，OLED版iPad Pro上的OLED面板已进入生产阶段，对应的iPad将于4月发布。新款iPad Pro很可能会是苹果2024年的开胃大菜。</strong></p><p><br></p><p>同时，下一代iPad Air的相关信息也被放出。91Mobiles报道称，新款iPad Air将会有12.9英寸版本，这是该系列首次采用12.9英寸大屏。外观设计方面，从渲染图来看，新iPad Air的变化不是特别大，采用四边等宽全面屏设计，背部摄像头增加了闪光灯。<strong>按照小雷的猜测，iPad Pro配备OLED屏幕进一步上探更高端定位后，iPad Air则要承接它留下来的位置，因此它有可能配备高刷LCD屏幕。</strong></p><p><img src=\\\"https://pics2.baidu.com/feed/d833c895d143ad4b58a45ec7382a26a2a50f06e0.jpeg@f_auto?token=e8fc1e1939654a694d4cacef70770d71\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"width: 699.734px;\\\"/></p><p><br></p><p>（图源：91Mobiles）</p><p><br></p><p>至于许久未更新的iPad mini系列，X平台科技博主Tech_Reve曾透露，iPad mini 7将升级芯片，但屏幕不会有太大变化，不会上高刷。iPad mini 7还没有曝光出确切的上市时间，比较可能的两个时间节点一个是三四月的春季发布会或六月份的WWDC。</p><p><br></p><p><strong>目前来看，iPad 2024年的主要动向是多款新品发布，同时上探更加高端的市场。</strong></p><p><br></p><p><strong>2、小米：高端新品将至，能和小米SU7汽车联动？</strong></p><p><br></p><p>近日，@数码闲聊站曝光了一款安卓平板的参数：12.45英寸144Hz LCD屏幕、骁龙8 Gen 2芯片、120W快充。更早些时候，一款型号为“24018RPACC”的小米平板电脑出现在了国家质量认证网站上，暴露出它的最高充电功率为120W。现在看来，它们是同一款产品。</p><p><img src=\\\"https://pics3.baidu.com/feed/d50735fae6cd7b8965a1b3b9be0c3eaad8330ef5.jpeg@f_auto?token=805df71d37dffdc1589cee4226a74507\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"width: 699.734px;\\\"/></p><p><br></p><p>（图源：微博）</p><p><br></p><p><strong>从芯片和快充参数来看，这款小米平板基本可以确定是高端产品，大概率是下一代新品小米平板7 Pro。</strong>2023年，小米平板6系列共推出了小米平板6、小米平板6 Pro、小米平板6 Max三款机型。如无意外的话，小米平板7系列应该也有至少三款机型。</p><p><img src=\\\"https://pics5.baidu.com/feed/203fb80e7bec54e73b526b2e0a10e75d4fc26a7d.jpeg@f_auto?token=83cead0df1cef9b922f20bbc83fbe72d\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"width: 699.734px;\\\"/></p><p><br></p><p>（图源：雷科技摄制）</p><p><br></p><p><strong>另外，@数码闲聊站还曾透露，小米平板还会有骁龙8 Gen 3机型，这应该是小米首次在平板上用最旗舰的芯片。</strong>这样来看，这款新品估计会突破现有产品的定位，上探更高端市场。而且，小米平板未来大概率可以和小米汽车联动，通过“妙享桌面”之类的功能，实现应用跨屏流转。</p><p><br></p><p><strong>3、vivo：吃上天玑9300，暗中酿大招</strong></p><p><br></p><p>目前，vivo Pad 3也有部分消息放出，@数码闲聊站表示它会采用天玑9300芯片、13英寸3K屏幕、80W快充。考虑到联发科和vivo的紧密合作关系，这条爆料还是比较靠谱的。当然，vivo越过天玑9200，直接上天玑9300这款联发科的最新旗舰芯片，也是有冲高端的意图。</p><p><img src=\\\"https://pics1.baidu.com/feed/6a600c338744ebf8b0a422396bd1ab276159a791.jpeg@f_auto?token=dfd6a3c816f126ca5162472e6a23ed8f\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"width: 699.734px;\\\"/></p><p><br></p><p>（图源：IT之家）</p><p><br></p><p>现在，其他品牌的平板新品爆料还不多，但从去年的情况来看，大部分品牌都会持续更新平板产品线。华为、三星、OPPO等品牌都会有相应的新品发布。</p><p><br></p><h2>2024年的平板：性能追平手机，AI平板要来了？</h2><p><br></p><p>在总结2023年的平板市场时，小雷发现大屏化是去年整个行业的大趋势，很多厂商都推出了超大屏产品，平板屏幕尺寸直追笔记本。2024年平板的产品发展趋势，也已经初露端倪。</p><p><br></p><p><strong>1.性能追平旗舰机，用上最新款芯片。</strong></p><p><br></p><p>最近几年，国内头部品牌给高端平板配备的芯片通常是上一代旗舰芯片，和主流旗舰手机上用的芯片往往差一代。比如，去年发布的小米平板6 Pro、OPPO Pad 2，搭载的芯片分别为骁龙8+、天玑9000，它们都是2022年的旗舰芯片，和2023年主流的旗舰手机芯片骁龙8 Gen 2、天玑9200有代差。</p><p><br></p><p><strong>安卓品牌们做这样的决策并不难理解，一方面是平板的定价低于旗舰手机，用旧款芯片可以降低成本；另一方面是平板的使用场景相对手机更加简单和聚焦，对极限性能没有那么高的需求。</strong></p><p><br></p><p>但从小米、vivo新款平板的爆料来看，2024年会出现很多用最新款旗舰芯片的平板产品。对于这种做法，小雷认为比较合理的解释是，安卓品牌们想要上探更高端平板市场，同时试图在平板上打造出更多场景。</p><p><img src=\\\"https://pics4.baidu.com/feed/7e3e6709c93d70cffc6b57144cf4ad0dbba12bc8.jpeg@f_auto?token=9f5f4238522ac9a418f591c393701b00\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"width: 699.734px;\\\"/></p><p><br></p><p>（图源：联发科）</p><p><br></p><p>目前，大部分安卓平板主攻2000-3000元价位段，属于甜点级产品，距离苹果、华为占据的高端市场仍然很遥远。而随着它们逐渐在中端市场站稳了脚跟，自然就有意愿尝试占领利润更客观的高端市场。<strong>这样一来，在硬件配置上继续堆料，把芯片卷到和旗舰手机一致，就是必然会发生在平板产品上的事情。</strong></p><p><br></p><p><strong>2.不甘只做追剧神器，不断拓宽使用场景。</strong></p><p><br></p><p>平板电脑最初主要被用于玩儿“切水果”等游戏，这让其具备很强的娱乐设备基因，今天很多人的平板电脑的重要用途之一，依然是追剧观影。不过，后来平板不断丰富功能、提升性能和升级交互，逐渐延展出许多新的核心价值，比如成为专业人士的生产力工具；比如成为商店的商品展示工具；再比如成为孩子们的学习工具。</p><p><br></p><p><strong>2024年，安卓平板们还将继续拓宽场景。</strong>去年涌现的超大尺寸平板，厂商们宣传的卖点就是可以覆盖部分传统笔记本的场景，比如在平板上用Office办公、用会议软件远程开会。2024年，平板电脑将更加深入地围绕生产力场景去做升级迭代。</p><p><br></p><p><strong>还有一个值得期待的是IoT。</strong>小米、华为、vivo等安卓品牌近年猛发平板，主要原因并非其能带来多少营收和利润，而是为了补足自家硬件生态的缺口。<strong>现在几乎每一家手机厂商，旗下都有一整套的智能硬件产品线，涵盖了手机、PC、平板、穿戴、IoT等等，华为与小米甚至还拥有汽车生态，因此，平板和其他设备的协同互动，会是未来安卓平板的一大看点。</strong></p><p><br></p><p>前面我们已经说到，小米平板7 Pro将会具备和小米汽车协同的能力，而OPPO、vivo、荣耀等品牌的平板产品，也在大力发展平板的跨屏能力，进一步加速相关的硬件生态建设。</p><p><br></p><p><strong>3.AI新技术试验田，AI平板要来了？</strong></p><p><br></p><p>2023年，AI PC概念甚嚣尘上。为什么PC行业会如此重视大模型技术？因为今天PC的核心价值只具备“专业生产力工具”这一点，大模型可生成内容，在智能生成会议纪要，智能生成与处理Word、表格、PPT、脑图等文档上有巨大的应用潜力。简而言之，<strong>大模型的核心应用场景之一就是工作生产。</strong></p><p><br></p><p><strong>平板电脑今天也已具备生产力工具的属性，同时，在娱乐、教育、商业等场景下也有广泛应用，因此AI大模型与平板电脑的融合同样值得期待，“AI平板”势必会成为2024年的一大看点。</strong></p><p><br></p><p>小雷（ID：leitech）预测，2024年，平板和大模型等技术的结合会更加紧密。旗舰芯片对AI的能力做了大幅增强，无论是高通还是联发科，都在旗舰芯片中植入了算力强劲的NPU/APU，同时在底层技术上提供支持，可以直接带来本地生成式AI能力。安卓品牌们，可以借助这一力量，同时融入自己的AI研究成果，加入自家的服务，在旗舰平板上大规模试验大模型之类的技术，缔造AI平板这样的新品类。</p><p><img src=\\\"https://pics0.baidu.com/feed/5d6034a85edf8db1ddd7137fbb0ba159574e74e1.jpeg@f_auto?token=88a562bdb8eb67b3f94e79aec032848c\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"width: 699.734px;\\\"/></p><p><br></p><p>（图源：小米）</p><p><br></p><h2>写在最后</h2><p><br></p><p>手机、平板和PC是TOP消费电子类目。和手机、PC等品类一样，平板电脑同样面临着市场容量饱和、出货量下滑的困境。IDC公布的数据显示，2023年Q3，中国平板电脑市场出货705万台，同比下降3.4%。不过，好消息是平板销量跌幅在收窄，华为、小米这两家头部品牌还实现销量增长。</p><p><br></p><p><strong>可以预见的是，2024年的平板电脑市场将会变得更加卷，苹果会继续强化在超高端市场上的地位，带来产品力更强劲的新品；安卓品牌们则会不断上探更高端市场，在硬件上疯狂堆料，在系统上打通跨屏场景、强化生态竞争优势，同时会推进AI平板的普及。</strong></p><p><br></p><p>对于普通用户而言，2024年的平板产品类型将会更丰富、价位覆盖更全面、场景更多样，这也就意味着我们将会有更多的选择，能够买到更有竞争力的产品。过去曾一度沉寂、甚至被视作夕阳产品的平板电脑，有望迎来最好的发展时代。</p>\",\"id\":2,\"image\":\"http://127.0.0.1:8082/api/uploads/image/20240415/74e65f53-49ee-4a37-ab3b-a5dc18cf8dd9.jpg\",\"intro\":\"\",\"isShow\":1,\"sort\":0,\"summary\":\"大模型打开AI新世界，Vision Pro引领空间计算，智能电车超越油车，拼多多“新王”已立，智能手机狂卷创新，新硬件层出不穷，鸿蒙系统加速壮大，AI芯片驱动万物……2023年，科技产业发生了太多重大事件。\",\"title\":\"苹果安卓平板大乱斗！2024年“AI平板”要火了？\",\"visit\":23}]', '', 1, 1713182675, 1713182676, 9, 1713182676);
INSERT INTO `la_system_log_operate` VALUES (322, 1, 'POST', '上传图片', '127.0.0.1', '/api/upload/image', 'com.mdd.admin.controller.UploadController.image()', 'b4e3afd1216f4844a333dce621aaa489.jpg', '', 1, 1713182727, 1713182727, 4, 1713182727);
INSERT INTO `la_system_log_operate` VALUES (323, 1, 'POST', '文章编辑', '127.0.0.1', '/api/article/edit', 'com.mdd.admin.controller.ArticleController.edit()', '[{\"author\":\"TCL@CES\",\"cid\":1,\"content\":\"<p><br></p><p style=\\\"text-align: left;\\\">TCL通讯CEO 张欣先生表示，\\\"在数字时代，技术已经融入用户日常生活的方式。在TCL，我们始终保持创新驱动力，通过对于用户的深刻洞察，提出\\\"未来纸\\\"（NXTPAPER）解决方案，提供真正能赋能大众的智慧健康生活方式。放眼未来，我们将继续洞察消费者需求，持续推进在5G普及化、科技人性化的思想领导力和长期愿景，用科技‘智\'敬健康生活。\\\"</p><p style=\\\"text-align: left;\\\">“未来纸”（NXTPAPER）3.0技术 – 让技术更人性化，提升用户数字视觉体验</p><p style=\\\"text-align: left;\\\">TCL认为，科技的创新不是性能的盲目叠加，而是使用技术为用户带来更加人性化的体验。基于这一理念，TCL深入研究了用户长时间使用设备时眼部疲劳的问题，并不断钻研开发护眼技术，为用户视力健康保驾护航。</p><p style=\\\"text-align: left;\\\">自2021年推出\\\"未来纸\\\"（NXTPAPER）技术以来，TCL已经在手机、平板、笔电等设备上实现了硬件级低蓝光和舒适无反射的体验，视觉体验成功结合电子阅读器的舒适和手机屏幕的流畅度，\\\"未来纸\\\"产品广受媒体和用户认可。2023年8月海外发布的TCL 40 NXTPAPER系列，首次将这一独有的护眼科技运用到手机屏幕上。正是凭借对消费者习惯的洞察和技术创新赋能智慧生活，TCL 40 NXTPAPER在手机这一品类上实现了全时刻舒适护眼，产品荣获由CES主办方颁发的CES 2024移动设备品类创新奖（The CES 2024 Innovation Award for Mobile Devices）。</p><p style=\\\"text-align: left;\\\"><img src=\\\"https://q7.itc.cn/q_70/images03/20240110/b5aaaf91e0b342b499d6ed8f0f3cad1b.jpeg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"height: auto;\\\"></p><p style=\\\"text-align: left;\\\">TCL 40 NXTPAPER荣获CES 2024创新奖</p><p style=\\\"text-align: left;\\\">此次\\\"未来纸\\\" 3.0技术的发布，将这一开创性技术推向了一个全新的高度，标志着TCL护眼显示技术再一次升级。通过一系列软硬件的功能的优化，实现了数字视觉舒适体验的进一步飞跃。这一革新性技术以人为中心，不仅仅是一次性能的提升，更是科技人性化的典范。</p><p style=\\\"text-align: left;\\\">在硬件方面，\\\"未来纸\\\" 3.0技术新增了圆偏振光屏幕（CPL），模拟自然光的传播路径\\\"发射-反射-折射\\\"，打造一种在接近自然光下阅读书籍的体验，并进一步增强了屏幕的纸质观感，为用户的眼睛带来轻松舒适体验。</p><p style=\\\"text-align: left;\\\">此外，\\\"未来纸\\\" 3.0还整合了DC调光技术，能够实现在任何场景下屏幕均无闪烁，减轻眼睛疲劳。同时，更新的RGB传感器可以自适应色温，使NXTPAPER显示屏能够根据时间和环境光线的变化而自动调整最适合眼部舒适度的色温，让用户随时随地都能够享受沉浸式阅读。</p><p style=\\\"text-align: left;\\\">在软件方面，TCL 增加了一系列健康护眼功能。\\\"未来纸\\\" 3.0 根据专家对用眼健康的相关研究建议，设计了屏幕使用时间提醒功能，鼓励消费者养成更健康的用眼习惯。</p><p style=\\\"text-align: left;\\\">NXTPAPER平板电脑 – 重新定义视觉舒适度</p><p style=\\\"text-align: left;\\\">多年来，TCL不断推出具有创新设计和领先技术的平板电脑，满足用户对更高质量移动办公和日常娱乐的多种需求。此次发布的TCL NXTPAPER 14 Pro和TCL TAB 10 NXTPAPER 5G平板电脑，完美融合了数字视觉舒适性和设计感。每一款设备都代表着TCL专注于整合创新技术、以用户的体验和健康为中心的设计理念。</p><p style=\\\"text-align: left;\\\"><img src=\\\"https://q5.itc.cn/q_70/images03/20240110/1dc048555fb845d7b13f3ec52a11e9c5.jpeg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"height: auto;\\\"></p><p style=\\\"text-align: left;\\\">TCL NXTPAPER 14 Pro</p><p style=\\\"text-align: left;\\\">作为此次发布的拳头产品，TCL NXTPAPER 14 Pro平板电脑搭载了14寸大尺寸高清2.8K“未来纸”3.0显示屏，在配备包括圆偏振光技术和DC调光技术的同时，实现120Hz高刷，营造全时流畅高清纸质阅读的视觉舒适感，为用户带来护眼且沉浸式的观看体验。性能方面，天玑8020主控平台和12GB RAM+512GB ROM带来高效处理速度，可轻松应对多任务处理、高清视频播放等场景。平板配备12000毫安时超大电池和33W快充，但仍保持超轻设计，用户可以畅享全天无忧使用。同时，作为首款搭载NXTPAPER模式的平板，它配备独特切换按钮，用户可一键轻松切换不同的显示模式，包括原彩、更低饱和度的彩墨模式或适合阅读的单色黑墨模式，首次将电子阅读器的舒适和平板电脑的流畅度结合，提供多样且便捷体验。</p><p style=\\\"text-align: left;\\\"><img src=\\\"https://q8.itc.cn/q_70/images03/20240110/8f16a5866447405b9efc1491d2b0d1e7.jpeg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"height: auto;\\\"></p><p style=\\\"text-align: left;\\\">TCL TAB 10 NXTPAPER 5G</p><p style=\\\"text-align: left;\\\">TCL TAB 10 NXTPAPER 5G将高速互联网与\\\"未来纸\\\" 3.0技术相结合，提供安全、高速、可靠的上网体验，一个设备便能满足多种适用场景。用户外出时不必额外携带电子阅读器等多种设备，便可随时在高清舒适的\\\"未来纸\\\"屏幕上使用阅读、影音、娱乐和社交等多种功能，不论是聊天、看电影、还是浏览新闻，TAB 10 NXTPAPER 5G都能提供流畅且舒适的视觉效果和绝佳体验。最新的\\\"未来纸\\\"3.0技术还能进一步减轻眼部疲劳，让用户感受到技术对健康生活的赋能。</p><p style=\\\"text-align: left;\\\">TCL 50系列智能手机 – 全新升级体验，带来更多选择</p><p style=\\\"text-align: left;\\\">作为TCL第五代智能手机，全新的TCL 50系列阵容强大，共包括七款独特的产品。该系列产品为用户提供了从经济实惠的5G机型到NXTPAPER智能手机的多种选择，每款均配备了双扬声器，让用户不受网络环境、时间地点的限制，随时享受舒适且沉浸的视听盛宴。</p><p style=\\\"text-align: left;\\\">TCL 50 Series</p><p style=\\\"text-align: left;\\\">其中，有五款机型主要面向北美市场，计划于上半年在北美上市：TCL 50 XL NXTPAPER 5G, TCL 50 XE NXTPAPER 5G, TCL 50 XE 5G、TCL 50 XL 5G和TCL 50 LE。</p><p style=\\\"text-align: left;\\\">TCL 50 XL NXTPAPER 5G和TCL 50 XE NXTPAPER 5G是首批进入美国市场的两款NXTPAPER智能手机，均搭载TCL NXTPAPER显示屏与双扬声器的组合，观看效果清晰细腻，视听体验自然舒适。</p><p style=\\\"text-align: left;\\\">TCL 50 XE 5G以6.6英寸HD+ 90Hz显示屏和双扬声器脱颖而出，带来丰富的音频体验。包括一颗5000万像素主摄镜头的三摄系统能捕捉清晰、高质量的照片。同时，该款手机配备4GB RAM，且可拓展至8GB，为用户提供流畅用机体验。其搭载NXTURBO技术，进一步优化系统运行速度，并配有5010mAh电池，可供用户长时间流畅使用。</p><p style=\\\"text-align: left;\\\">TCL 50 XL 5G配备6.8英寸FHD+ 120Hz更大屏幕，将观看体验提升到全新的高度。同时，该机型搭载拥有DTS音效的双扬声器、三摄后置摄像头以及可扩展至8GB的RAM，集流畅、沉浸、便捷体验于一身。</p><p style=\\\"text-align: left;\\\">TCL 50 LE则是TCL 50系列中一款小巧而强大的新成员，拥有6.6英寸的HD+ 90Hz显示屏和双扬声器。它配备1300万像素的混合摄像头和NXTURBO技术，性能流畅，另含4000mAh电池，4GB的RAM和64GB的ROM，适合经常外出的用户人群。</p><p style=\\\"text-align: left;\\\">关于价格和具体上市时间，TCL预计会于今年二月在巴塞罗那公布更多详细信息。</p><p style=\\\"text-align: left;\\\">关于TCL通讯</p><p style=\\\"text-align: left;\\\">TCL通讯专注于智能手机、平板电脑和连接设备的研究、开发和制造。TCL通讯以为所有人提供5G为使命，通过行业领先的技术和解决方案帮助其客户在生活中\\\"激发伟大\\\"。TCL通讯是TCL电子的全资子公司。</p>\",\"id\":1,\"image\":\"http://127.0.0.1:8082/api/uploads/image/20240415/b5318340-a044-422d-a691-48b2f68a2984.jpg\",\"intro\":\"##好物推荐🔥\",\"isShow\":1,\"sort\":0,\"summary\":\"2024年1月8日，全球领先的智慧科技品牌商TCL在国际消费类电子产品展览会（CES）上宣布推出升级的“未来纸”（NXTPAPER）3.0 护眼显示技术，为用户提供更健康的视觉体验。此外，搭载\\\"未来纸\\\"技术的TCL全新的平板电脑产品组合、TCL 50系列智能手机也在展会上亮相，进一步丰富了TCL 智能设备生态阵容，彰显出TCL\\\"让科技更加人性化\\\"的长期愿景。\",\"title\":\"TCL全新系列手机和平板亮相CES 2024, “未来纸”（NXTPAPER）技术进入3.0时代 \",\"visit\":10}]', '', 1, 1713182748, 1713182748, 8, 1713182748);
INSERT INTO `la_system_log_operate` VALUES (324, 1, 'POST', '页面装修保存', '127.0.0.1', '/api/decorate/pages/save', 'com.mdd.admin.controller.decorate.DecoratePagesController.save()', '[{\"id\":2,\"pageData\":\"[{\\\"title\\\":\\\"用户信息\\\",\\\"name\\\":\\\"user-info\\\",\\\"disabled\\\":1,\\\"content\\\":{},\\\"styles\\\":{}},{\\\"title\\\":\\\"我的服务\\\",\\\"name\\\":\\\"my-service\\\",\\\"content\\\":{\\\"style\\\":1,\\\"title\\\":\\\"个人中心\\\",\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20240331/39045b65-6401-4574-a5d3-5f1afb2a65b5.png\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/collection/collection\\\",\\\"name\\\":\\\"我的收藏\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/f2a54b31-7373-49d2-a31b-db4d7ce68bd9.png\\\",\\\"name\\\":\\\"个人设置\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/user_set/user_set\\\",\\\"name\\\":\\\"个人设置\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/044b8478-121a-45ef-a8f9-66d02160ee3b.png\\\",\\\"name\\\":\\\"联系客服\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/customer_service/customer_service\\\",\\\"name\\\":\\\"联系客服\\\",\\\"type\\\":\\\"shop\\\"}},{\\\"image\\\":\\\"api/uploads/image/20240331/86a241f0-4c07-459d-b7ac-ba330e504484.png\\\",\\\"name\\\":\\\"收货地址\\\",\\\"link\\\":{\\\"path\\\":\\\"/pages/address/address\\\",\\\"name\\\":\\\"收货地址\\\",\\\"type\\\":\\\"shop\\\"}}]},\\\"styles\\\":{}},{\\\"title\\\":\\\"个人中心广告图\\\",\\\"name\\\":\\\"user-banner\\\",\\\"content\\\":{\\\"enabled\\\":1,\\\"data\\\":[{\\\"image\\\":\\\"api/uploads/image/20240415/5a172fbd-d204-4e84-ae63-31b9e0adc22f.jpeg\\\",\\\"name\\\":\\\"\\\",\\\"link\\\":{}}]},\\\"styles\\\":{}}]\"}]', '', 1, 1713182777, 1713182777, 4, 1713182777);
INSERT INTO `la_system_log_operate` VALUES (325, 1, 'GET', '角色列表', '127.0.0.1', '/api/system/role/list', 'com.mdd.admin.controller.system.SystemAuthRoleController.list()', 'pageNo=1&pageSize=15', '', 1, 1713360157, 1713360157, 18, 1713360157);
INSERT INTO `la_system_log_operate` VALUES (326, 1, 'GET', '角色详情', '127.0.0.1', '/api/system/role/detail', 'com.mdd.admin.controller.system.SystemAuthRoleController.detail()', 'id=1', '', 1, 1713360166, 1713360166, 9, 1713360166);
INSERT INTO `la_system_log_operate` VALUES (327, 1, 'POST', '角色编辑', '127.0.0.1', '/api/system/role/edit', 'com.mdd.admin.controller.system.SystemAuthRoleController.edit()', '[{\"id\":1,\"isDisable\":0,\"menuIds\":\"\",\"name\":\"商家\",\"remark\":\"商家\",\"sort\":0}]', '', 1, 1713360184, 1713360184, 21, 1713360184);
INSERT INTO `la_system_log_operate` VALUES (328, 1, 'GET', '角色列表', '127.0.0.1', '/api/system/role/list', 'com.mdd.admin.controller.system.SystemAuthRoleController.list()', 'pageNo=1&pageSize=15', '', 1, 1713360184, 1713360184, 14, 1713360184);
INSERT INTO `la_system_log_operate` VALUES (329, 1, 'POST', '角色新增', '127.0.0.1', '/api/system/role/add', 'com.mdd.admin.controller.system.SystemAuthRoleController.add()', '[{\"isDisable\":0,\"menuIds\":\"\",\"name\":\"用户\",\"remark\":\"用户\",\"sort\":0}]', '', 1, 1713360192, 1713360192, 8, 1713360192);
INSERT INTO `la_system_log_operate` VALUES (330, 1, 'GET', '角色列表', '127.0.0.1', '/api/system/role/list', 'com.mdd.admin.controller.system.SystemAuthRoleController.list()', 'pageNo=1&pageSize=15', '', 1, 1713360192, 1713360192, 12, 1713360192);
INSERT INTO `la_system_log_operate` VALUES (331, 1, 'POST', '管理员新增', '127.0.0.1', '/api/system/admin/add', 'com.mdd.admin.controller.system.SystemAuthAdminController.add()', '[{\"avatar\":\"\",\"deptIds\":[],\"isDisable\":0,\"isMultipoint\":1,\"nickname\":\"商家1\",\"password\":\"123456\",\"postIds\":[],\"roleIds\":[1],\"sort\":0,\"username\":\"shop1\"}]', '', 1, 1713360835, 1713360835, 12, 1713360835);
INSERT INTO `la_system_log_operate` VALUES (332, 1, 'POST', '管理员删除', '127.0.0.1', '/api/system/admin/del', 'com.mdd.admin.controller.system.SystemAuthAdminController.del()', '[{\"id\":2}]', '', 1, 1713361279, 1713361279, 30, 1713361279);
INSERT INTO `la_system_log_operate` VALUES (333, 1, 'GET', '角色列表', '127.0.0.1', '/api/system/role/list', 'com.mdd.admin.controller.system.SystemAuthRoleController.list()', 'pageNo=1&pageSize=15', '', 1, 1713361281, 1713361281, 11, 1713361281);
INSERT INTO `la_system_log_operate` VALUES (334, 1, 'POST', '角色删除', '127.0.0.1', '/api/system/role/del', 'com.mdd.admin.controller.system.SystemAuthRoleController.del()', '[{\"id\":2}]', '\r\n### Error querying database.  Cause: java.sql.SQLSyntaxErrorException: Unknown column \'role\' in \'field list\'\r\n### The error may exist in com/mdd/common/mapper/system/SystemAuthAdminMapper.java (best guess)\r\n### The error may involve defaultParameterMap\r\n### The error occurred while setting parameters\r\n### SQL: SELECT     id,role,nickname     FROM la_system_auth_admin           WHERE (role = ? AND is_delete = ?)\r\n### Cause: java.sql.SQLSyntaxErrorException: Unknown column \'role\' in \'field list\'\n; bad SQL grammar []; nested exception is java.sql.SQLSyntaxErrorException: Unknown column \'role\' in \'field list\'', 2, 1713361284, 1713361284, 70, 1713361284);
INSERT INTO `la_system_log_operate` VALUES (335, 1, 'POST', '角色删除', '127.0.0.1', '/api/system/role/del', 'com.mdd.admin.controller.system.SystemAuthRoleController.del()', '[{\"id\":1}]', '\r\n### Error querying database.  Cause: java.sql.SQLSyntaxErrorException: Unknown column \'role\' in \'field list\'\r\n### The error may exist in com/mdd/common/mapper/system/SystemAuthAdminMapper.java (best guess)\r\n### The error may involve defaultParameterMap\r\n### The error occurred while setting parameters\r\n### SQL: SELECT     id,role,nickname     FROM la_system_auth_admin           WHERE (role = ? AND is_delete = ?)\r\n### Cause: java.sql.SQLSyntaxErrorException: Unknown column \'role\' in \'field list\'\n; bad SQL grammar []; nested exception is java.sql.SQLSyntaxErrorException: Unknown column \'role\' in \'field list\'', 2, 1713361289, 1713361289, 4, 1713361289);
INSERT INTO `la_system_log_operate` VALUES (336, 1, 'GET', '角色列表', '127.0.0.1', '/api/system/role/list', 'com.mdd.admin.controller.system.SystemAuthRoleController.list()', 'pageNo=1&pageSize=15', '', 1, 1713361398, 1713361398, 8, 1713361398);
INSERT INTO `la_system_log_operate` VALUES (337, 1, 'POST', '角色新增', '127.0.0.1', '/api/system/role/add', 'com.mdd.admin.controller.system.SystemAuthRoleController.add()', '[{\"isDisable\":0,\"menuIds\":\"\",\"name\":\"商家\",\"remark\":\"商家\",\"sort\":0}]', '', 1, 1713361472, 1713361472, 7, 1713361472);
INSERT INTO `la_system_log_operate` VALUES (338, 1, 'GET', '角色列表', '127.0.0.1', '/api/system/role/list', 'com.mdd.admin.controller.system.SystemAuthRoleController.list()', 'pageNo=1&pageSize=15', '', 1, 1713361472, 1713361472, 12, 1713361472);
INSERT INTO `la_system_log_operate` VALUES (339, 1, 'POST', '管理员新增', '127.0.0.1', '/api/system/admin/add', 'com.mdd.admin.controller.system.SystemAuthAdminController.add()', '[{\"avatar\":\"\",\"deptIds\":[],\"isDisable\":0,\"isMultipoint\":1,\"nickname\":\"shop1\",\"password\":\"123456\",\"postIds\":[],\"roleIds\":[3],\"sort\":0,\"username\":\"商家1\"}]', '', 1, 1713361550, 1713361550, 5, 1713361550);
INSERT INTO `la_system_log_operate` VALUES (340, 1, 'GET', '角色列表', '127.0.0.1', '/api/system/role/list', 'com.mdd.admin.controller.system.SystemAuthRoleController.list()', 'pageNo=1&pageSize=15', '', 1, 1713372756, 1713372756, 13, 1713372756);
INSERT INTO `la_system_log_operate` VALUES (341, 1, 'POST', '字典类型新增', '127.0.0.1', '/api/setting/dict/type/add', 'com.mdd.admin.controller.setting.SettingDictTypeController.add()', '[{\"dictName\":\"审核状态\",\"dictRemark\":\"\",\"dictStatus\":1,\"dictType\":\"verify_status\"}]', '', 1, 1713373057, 1713373057, 8, 1713373057);
INSERT INTO `la_system_log_operate` VALUES (342, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"审核中\",\"remark\":\"\",\"sort\":0,\"status\":1,\"typeId\":7,\"value\":\"0\"}]', '', 1, 1713373102, 1713373102, 5, 1713373102);
INSERT INTO `la_system_log_operate` VALUES (343, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"审核通过\",\"remark\":\"\",\"sort\":1,\"status\":1,\"typeId\":7,\"value\":\"1\"}]', '', 1, 1713373115, 1713373115, 3, 1713373115);
INSERT INTO `la_system_log_operate` VALUES (344, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"审核不通过\",\"remark\":\"\",\"sort\":2,\"status\":1,\"typeId\":7,\"value\":\"2\"}]', '', 1, 1713373124, 1713373124, 4, 1713373124);
INSERT INTO `la_system_log_operate` VALUES (345, 1, 'POST', '字典类型新增', '127.0.0.1', '/api/setting/dict/type/add', 'com.mdd.admin.controller.setting.SettingDictTypeController.add()', '[{\"dictName\":\"规格\",\"dictRemark\":\"\",\"dictStatus\":1,\"dictType\":\"spec_type\"}]', '', 1, 1713373156, 1713373156, 4, 1713373156);
INSERT INTO `la_system_log_operate` VALUES (346, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"单\",\"remark\":\"\",\"sort\":0,\"status\":1,\"typeId\":8,\"value\":\"0\"}]', '', 1, 1713373165, 1713373165, 5, 1713373165);
INSERT INTO `la_system_log_operate` VALUES (347, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"多\",\"remark\":\"\",\"sort\":1,\"status\":1,\"typeId\":8,\"value\":\"1\"}]', '', 1, 1713373173, 1713373173, 4, 1713373173);
INSERT INTO `la_system_log_operate` VALUES (348, 1, 'POST', '字典类型新增', '127.0.0.1', '/api/setting/dict/type/add', 'com.mdd.admin.controller.setting.SettingDictTypeController.add()', '[{\"dictName\":\"优惠券状态\",\"dictRemark\":\"\",\"dictStatus\":1,\"dictType\":\"coupon_status\"}]', '', 1, 1713373349, 1713373349, 5, 1713373349);
INSERT INTO `la_system_log_operate` VALUES (349, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"未使用\",\"remark\":\"\",\"sort\":0,\"status\":1,\"typeId\":9,\"value\":\"0\"}]', '', 1, 1713373355, 1713373355, 5, 1713373355);
INSERT INTO `la_system_log_operate` VALUES (350, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"已使用\",\"remark\":\"\",\"sort\":1,\"status\":1,\"typeId\":9,\"value\":\"1\"}]', '', 1, 1713373361, 1713373361, 4, 1713373361);
INSERT INTO `la_system_log_operate` VALUES (351, 1, 'POST', '字典数据新增', '127.0.0.1', '/api/setting/dict/data/add', 'com.mdd.admin.controller.setting.SettingDictDataController.add()', '[{\"name\":\"已过期\",\"remark\":\"\",\"sort\":2,\"status\":1,\"typeId\":9,\"value\":\"2\"}]', '', 1, 1713373368, 1713373368, 4, 1713373368);
INSERT INTO `la_system_log_operate` VALUES (352, 1, 'POST', '商品规格新增', '127.0.0.1', '/api/spec/add', 'com.mdd.admin.controller.shop.ShopGoodsSpecController.add()', '[{\"sort\":0,\"specName\":\"内存\",\"specValue\":\"64g\"}]', '', 1, 1713376169, 1713376169, 9, 1713376169);
INSERT INTO `la_system_log_operate` VALUES (353, 1, 'POST', '商品规格新增', '127.0.0.1', '/api/spec/add', 'com.mdd.admin.controller.shop.ShopGoodsSpecController.add()', '[{\"sort\":0,\"specName\":\"内存\",\"specValue\":\"128g\"}]', '', 1, 1713376180, 1713376180, 3, 1713376180);
INSERT INTO `la_system_log_operate` VALUES (354, 1, 'POST', '商品规格新增', '127.0.0.1', '/api/spec/add', 'com.mdd.admin.controller.shop.ShopGoodsSpecController.add()', '[{\"sort\":0,\"specName\":\"内存\",\"specValue\":\"256g\"}]', '', 1, 1713376204, 1713376204, 3, 1713376204);
INSERT INTO `la_system_log_operate` VALUES (355, 1, 'POST', '商品编辑', '127.0.0.1', '/api/goods/edit', 'com.mdd.admin.controller.shop.ShopGoodsController.edit()', '[{\"attrs\":[{\"id\":3,\"price\":7999,\"sort\":0,\"stock\":20},{\"id\":2,\"price\":6999,\"sort\":0,\"stock\":10},{\"id\":1,\"price\":5999,\"sort\":0,\"stock\":5}],\"categoryId\":5,\"descript\":\"全新4800万像素主摄上位；开心上镜大作上手速度； A16仿生芯片Pro级实力认证；\",\"detail\":\"<p><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/6zPgSGJSFZBIJNpfcjNZdQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/></p>\",\"goodsName\":\"Apple iPhone 15 256G 黑色 移动联通电信手机 5G全网通手机\",\"id\":10,\"image\":\"http://127.0.0.1:8082/api/uploads/image/20240415/5f56ae12-f8d7-4980-94b3-3c29b17a1989.jpg\",\"isHot\":\"0\",\"isOnSale\":\"1\",\"price\":5999,\"sales\":200,\"sort\":1,\"specType\":\"1\",\"stock\":50,\"verifyStatus\":\"0\"}]', '', 1, 1713457575, 1713457575, 64, 1713457575);
INSERT INTO `la_system_log_operate` VALUES (356, 1, 'POST', '商品编辑', '127.0.0.1', '/api/goods/edit', 'com.mdd.admin.controller.shop.ShopGoodsController.edit()', '[{\"attrs\":[{\"id\":3,\"price\":7999,\"sort\":0,\"stock\":10},{\"id\":2,\"price\":6999,\"sort\":0,\"stock\":20},{\"id\":1,\"price\":5999,\"sort\":0,\"stock\":5}],\"categoryId\":5,\"descript\":\"全新4800万像素主摄上位；开心上镜大作上手速度； A16仿生芯片Pro级实力认证；\",\"detail\":\"<p><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/6zPgSGJSFZBIJNpfcjNZdQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/></p>\",\"goodsName\":\"Apple iPhone 15 256G 黑色 移动联通电信手机 5G全网通手机\",\"id\":10,\"image\":\"http://127.0.0.1:8082/api/uploads/image/20240415/5f56ae12-f8d7-4980-94b3-3c29b17a1989.jpg\",\"isHot\":\"0\",\"isOnSale\":\"1\",\"price\":5999,\"sales\":200,\"sort\":1,\"specType\":\"1\",\"stock\":50,\"verifyStatus\":\"0\"}]', '', 1, 1713457779, 1713457799, 19530, 1713457799);
INSERT INTO `la_system_log_operate` VALUES (357, 1, 'POST', '商品编辑', '127.0.0.1', '/api/goods/edit', 'com.mdd.admin.controller.shop.ShopGoodsController.edit()', '[{\"attrs\":[{\"id\":3,\"price\":7999,\"sort\":0,\"stock\":10},{\"id\":2,\"price\":6999,\"sort\":0,\"stock\":20},{\"id\":1,\"price\":5999,\"sort\":0,\"stock\":5}],\"categoryId\":5,\"descript\":\"全新4800万像素主摄上位；开心上镜大作上手速度； A16仿生芯片Pro级实力认证；\",\"detail\":\"<p><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/6zPgSGJSFZBIJNpfcjNZdQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/></p>\",\"goodsName\":\"Apple iPhone 15 256G 黑色 移动联通电信手机 5G全网通手机\",\"id\":10,\"image\":\"http://127.0.0.1:8082/api/uploads/image/20240415/5f56ae12-f8d7-4980-94b3-3c29b17a1989.jpg\",\"isHot\":\"0\",\"isOnSale\":\"1\",\"price\":5999,\"sales\":200,\"sort\":1,\"specType\":\"1\",\"stock\":50,\"verifyStatus\":\"0\"}]', '', 1, 1713457873, 1713457873, 69, 1713457873);
INSERT INTO `la_system_log_operate` VALUES (358, 1, 'POST', '评价编辑', '127.0.0.1', '/api/appraise/edit', 'com.mdd.admin.controller.shop.ShopAppraiseController.edit()', '[{\"id\":2,\"replay\":\"fasfasf所发生的发达\"}]', '', 1, 1713495627, 1713495627, 13, 1713495627);
INSERT INTO `la_system_log_operate` VALUES (359, 1, 'POST', '评价编辑', '127.0.0.1', '/api/appraise/edit', 'com.mdd.admin.controller.shop.ShopAppraiseController.edit()', '[{\"id\":2,\"replay\":\"的法国队撒旦发射点\"}]', '', 1, 1713495682, 1713495682, 18, 1713495682);
INSERT INTO `la_system_log_operate` VALUES (360, 1, 'GET', '角色列表', '127.0.0.1', '/api/system/role/list', 'com.mdd.admin.controller.system.SystemAuthRoleController.list()', 'pageNo=1&pageSize=15', '', 1, 1713495725, 1713495725, 30, 1713495725);
INSERT INTO `la_system_log_operate` VALUES (361, 1, 'GET', '角色列表', '127.0.0.1', '/api/system/role/list', 'com.mdd.admin.controller.system.SystemAuthRoleController.list()', 'pageNo=1&pageSize=15', '', 1, 1713495743, 1713495743, 12, 1713495743);
INSERT INTO `la_system_log_operate` VALUES (362, 1, 'GET', '角色详情', '127.0.0.1', '/api/system/role/detail', 'com.mdd.admin.controller.system.SystemAuthRoleController.detail()', 'id=3', '', 1, 1713495746, 1713495746, 11, 1713495746);
INSERT INTO `la_system_log_operate` VALUES (363, 1, 'POST', '角色编辑', '127.0.0.1', '/api/system/role/edit', 'com.mdd.admin.controller.system.SystemAuthRoleController.edit()', '[{\"id\":3,\"isDisable\":0,\"menuIds\":\"100,1,703,704,730,732,733,738,755,705,716,734,735,736,737,775,712,713,739,740,804,830,831,832,833,834,815,816,817,818,819,805,806,807,808,809,825,826,827,828,829,810,811,812,813,814,835,836,837,838,839,840,841,842,843,844,845,846,847,848,849,855,856,857,858,859,860,861,862,863,864,101,102,103,104,105,106,110,111,112,113,114\",\"name\":\"商家\",\"remark\":\"商家\",\"sort\":0}]', '', 1, 1713495809, 1713495809, 111, 1713495809);
INSERT INTO `la_system_log_operate` VALUES (364, 1, 'GET', '角色列表', '127.0.0.1', '/api/system/role/list', 'com.mdd.admin.controller.system.SystemAuthRoleController.list()', 'pageNo=1&pageSize=15', '', 1, 1713495810, 1713495810, 14, 1713495810);
INSERT INTO `la_system_log_operate` VALUES (365, 1, 'POST', '商品编辑', '127.0.0.1', '/api/goods/edit', 'com.mdd.admin.controller.shop.ShopGoodsController.edit()', '[{\"attrs\":[{\"attrName\":\"内存\",\"attrValue\":\"512\",\"goodsId\":10,\"price\":7999,\"sort\":0,\"stock\":10},{\"attrName\":\"内存\",\"attrValue\":\"256\",\"goodsId\":10,\"price\":6999,\"sort\":0,\"stock\":20},{\"attrName\":\"内存\",\"attrValue\":\"128\",\"goodsId\":10,\"price\":5999,\"sort\":0,\"stock\":5}],\"categoryId\":5,\"descript\":\"全新4800万像素主摄上位；开心上镜大作上手速度； A16仿生芯片Pro级实力认证；\",\"detail\":\"<p><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/6zPgSGJSFZBIJNpfcjNZdQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/></p>\",\"discPrice\":\"\",\"goodsName\":\"Apple iPhone 15 256G 黑色 移动联通电信手机 5G全网通手机\",\"id\":10,\"image\":\"http://127.0.0.1:8082/api/uploads/image/20240415/5f56ae12-f8d7-4980-94b3-3c29b17a1989.jpg\",\"isHot\":\"1\",\"isOnSale\":\"1\",\"price\":5999,\"sales\":200,\"sort\":1,\"specName\":\"内存\",\"specType\":\"1\",\"stock\":50,\"verifyStatus\":\"0\"}]', '', 1, 1713495975, 1713495975, 28, 1713495975);
INSERT INTO `la_system_log_operate` VALUES (366, 1, 'POST', '商品编辑', '127.0.0.1', '/api/goods/edit', 'com.mdd.admin.controller.shop.ShopGoodsController.edit()', '[{\"attrs\":[],\"categoryId\":3,\"descript\":\"由 M2 强势驱动，ProMotion自适应刷新屏幕，支持 Pencil （第二代)  \",\"detail\":\"<p><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/3VMHueoikoykgPKKNhHqyg.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/Z1jcG42Cy6B_144cJZJNmQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/6Tg9Em4bVedZaDX9DO7xJw.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/Ucz7qAZojv1hTDxFH2hopA.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/y7Uu2ThA7rHcUesMMaWuRg.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/xqryhLbOhH0TB-L9UuhycQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/></p>\",\"discPrice\":\"\",\"goodsName\":\"Apple iPad Pro 12.9英寸平板电脑 2022年款 256G WLAN版 M2芯片 Liquid视网膜XDR屏 MNXR3CH/A 深空灰色\",\"id\":8,\"image\":\"http://127.0.0.1:8082/api/uploads/image/20240415/2ec06d29-3a5c-4c48-8723-6450bac923cc.jpg\",\"isHot\":\"1\",\"isOnSale\":\"1\",\"price\":9349,\"sales\":200,\"sort\":1,\"specName\":\"\",\"specType\":\"0\",\"stock\":50,\"verifyStatus\":\"0\"}]', '', 1, 1713495979, 1713495979, 7, 1713495979);
INSERT INTO `la_system_log_operate` VALUES (367, 1, 'POST', '商品编辑', '127.0.0.1', '/api/goods/edit', 'com.mdd.admin.controller.shop.ShopGoodsController.edit()', '[{\"attrs\":[{\"attrName\":\"内存\",\"attrValue\":\"512\",\"goodsId\":10,\"price\":7999,\"sort\":0,\"stock\":10},{\"attrName\":\"内存\",\"attrValue\":\"256\",\"goodsId\":10,\"price\":6999,\"sort\":0,\"stock\":20},{\"attrName\":\"内存\",\"attrValue\":\"128\",\"goodsId\":10,\"price\":5999,\"sort\":0,\"stock\":5}],\"categoryId\":5,\"descript\":\"全新4800万像素主摄上位；开心上镜大作上手速度； A16仿生芯片Pro级实力认证；\",\"detail\":\"<p><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/6zPgSGJSFZBIJNpfcjNZdQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/></p>\",\"discPrice\":\"\",\"goodsName\":\"Apple iPhone 15 256G 黑色 移动联通电信手机 5G全网通手机\",\"id\":10,\"image\":\"http://127.0.0.1:8082/api/uploads/image/20240415/5f56ae12-f8d7-4980-94b3-3c29b17a1989.jpg\",\"isHot\":\"1\",\"isOnSale\":\"1\",\"price\":5999,\"sales\":200,\"sort\":1,\"specName\":\"内存\",\"specType\":\"1\",\"stock\":50,\"verifyStatus\":\"1\"}]', '', 1, 1713496638, 1713496639, 19, 1713496639);
INSERT INTO `la_system_log_operate` VALUES (368, 1, 'POST', '商品编辑', '127.0.0.1', '/api/goods/edit', 'com.mdd.admin.controller.shop.ShopGoodsController.edit()', '[{\"attrs\":[],\"categoryId\":3,\"descript\":\"由 M2 强势驱动，ProMotion自适应刷新屏幕，支持 Pencil （第二代)  \",\"detail\":\"<p><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/3VMHueoikoykgPKKNhHqyg.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/Z1jcG42Cy6B_144cJZJNmQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/6Tg9Em4bVedZaDX9DO7xJw.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/Ucz7qAZojv1hTDxFH2hopA.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/y7Uu2ThA7rHcUesMMaWuRg.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/xqryhLbOhH0TB-L9UuhycQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/></p>\",\"discPrice\":\"\",\"goodsName\":\"Apple iPad Pro 12.9英寸平板电脑 2022年款 256G WLAN版 M2芯片 Liquid视网膜XDR屏 MNXR3CH/A 深空灰色\",\"id\":8,\"image\":\"http://127.0.0.1:8082/api/uploads/image/20240415/2ec06d29-3a5c-4c48-8723-6450bac923cc.jpg\",\"isHot\":\"1\",\"isOnSale\":\"1\",\"price\":9349,\"sales\":200,\"sort\":1,\"specName\":\"\",\"specType\":\"0\",\"stock\":50,\"verifyStatus\":\"1\"}]', '', 1, 1713496642, 1713496642, 6, 1713496642);
INSERT INTO `la_system_log_operate` VALUES (369, 1, 'POST', '商品活动新增', '127.0.0.1', '/api/activity/add', 'com.mdd.admin.controller.shop.ShopGoodsActivityController.add()', '[{\"endFlag\":0,\"endTime\":\"2024-04-20 14:00:00\",\"goodsId\":10,\"limitBuy\":2,\"name\":\"促销限购活动\",\"sort\":0,\"startTime\":\"2024-04-19 09:00:00\"}]', '', 1, 1713517963, 1713517963, 14, 1713517963);
INSERT INTO `la_system_log_operate` VALUES (370, 1, 'POST', '商品活动编辑', '127.0.0.1', '/api/activity/edit', 'com.mdd.admin.controller.shop.ShopGoodsActivityController.edit()', '[{\"endFlag\":0,\"endTime\":\"2024-04-20 14:00:00\",\"goodsId\":10,\"id\":1,\"limitBuy\":2,\"name\":\"促销限购活动\",\"sort\":0,\"startTime\":\"2024-04-19 09:00:00\"}]', '', 1, 1713518487, 1713518487, 13, 1713518487);
INSERT INTO `la_system_log_operate` VALUES (371, 1, 'POST', '商品活动新增', '127.0.0.1', '/api/activity/add', 'com.mdd.admin.controller.shop.ShopGoodsActivityController.add()', '[{\"endFlag\":\"0\",\"endTime\":\"2024-04-21 00:00:00\",\"goodsId\":8,\"limitBuy\":1,\"name\":\"大甩卖\",\"sort\":1,\"startTime\":\"2024-04-19 00:00:00\"}]', '', 1, 1713518678, 1713518678, 13, 1713518678);
INSERT INTO `la_system_log_operate` VALUES (372, 1, 'POST', '商品活动编辑', '127.0.0.1', '/api/activity/edit', 'com.mdd.admin.controller.shop.ShopGoodsActivityController.edit()', '[{\"endFlag\":\"0\",\"endTime\":\"2024-04-20 14:00:00\",\"goodsId\":10,\"id\":1,\"limitBuy\":2,\"name\":\"促销限购活动\",\"sort\":1,\"startTime\":\"2024-04-19 09:00:00\"}]', '', 1, 1713518684, 1713518684, 11, 1713518684);
INSERT INTO `la_system_log_operate` VALUES (373, 1, 'POST', '商品活动编辑', '127.0.0.1', '/api/activity/edit', 'com.mdd.admin.controller.shop.ShopGoodsActivityController.edit()', '[{\"endFlag\":\"0\",\"endTime\":\"2024-04-21 00:00:00\",\"goodsId\":8,\"id\":2,\"limitBuy\":1,\"name\":\"大甩卖\",\"sort\":0,\"startTime\":\"2024-04-19 00:00:00\"}]', '', 1, 1713518689, 1713518689, 5, 1713518689);
INSERT INTO `la_system_log_operate` VALUES (374, 1, 'POST', '商品活动编辑', '127.0.0.1', '/api/activity/edit', 'com.mdd.admin.controller.shop.ShopGoodsActivityController.edit()', '[{\"endFlag\":\"0\",\"endTime\":\"2024-04-20 14:00:00\",\"goodsId\":10,\"id\":1,\"limitBuy\":2,\"name\":\"促销限购活动\",\"sort\":1,\"startTime\":\"2024-04-19 09:00:00\"}]', '', 1, 1713520193, 1713520193, 5, 1713520193);
INSERT INTO `la_system_log_operate` VALUES (375, 1, 'POST', '商品活动编辑', '127.0.0.1', '/api/activity/edit', 'com.mdd.admin.controller.shop.ShopGoodsActivityController.edit()', '[{\"cprice\":5499,\"endFlag\":\"0\",\"endTime\":\"2024-04-20 14:00:00\",\"goodsId\":10,\"id\":1,\"limitBuy\":2,\"name\":\"促销限购活动\",\"sort\":1,\"startTime\":\"2024-04-19 09:00:00\"}]', '', 1, 1713520260, 1713520260, 13, 1713520260);
INSERT INTO `la_system_log_operate` VALUES (376, 1, 'POST', '商品活动编辑', '127.0.0.1', '/api/activity/edit', 'com.mdd.admin.controller.shop.ShopGoodsActivityController.edit()', '[{\"cprice\":7499,\"endFlag\":\"0\",\"endTime\":\"2024-04-21 00:00:00\",\"goodsId\":8,\"id\":2,\"limitBuy\":1,\"name\":\"大甩卖\",\"sort\":0,\"startTime\":\"2024-04-19 00:00:00\"}]', '', 1, 1713520270, 1713520270, 7, 1713520270);
INSERT INTO `la_system_log_operate` VALUES (377, 1, 'GET', '角色列表', '127.0.0.1', '/api/system/role/list', 'com.mdd.admin.controller.system.SystemAuthRoleController.list()', 'pageNo=1&pageSize=15', '', 1, 1713524224, 1713524224, 16, 1713524224);
INSERT INTO `la_system_log_operate` VALUES (378, 1, 'POST', '优惠券编辑', '127.0.0.1', '/api/coupon/edit', 'com.mdd.admin.controller.shop.ShopCouponController.edit()', '[{\"endTime\":\"2024-04-18 00:00:00\",\"id\":2,\"instr\":\"满5元可用\",\"minPrice\":5,\"name\":\"新人优惠券\",\"price\":10,\"startTime\":\"2024-04-16 00:00:00\",\"tag\":\"全场可用\"}]', '', 1, 1714657740, 1714657740, 11, 1714657740);
INSERT INTO `la_system_log_operate` VALUES (379, 1, 'POST', '优惠券编辑', '127.0.0.1', '/api/coupon/edit', 'com.mdd.admin.controller.shop.ShopCouponController.edit()', '[{\"endTime\":\"2024-04-18 00:00:00\",\"id\":1,\"instr\":\"无使用限制\",\"minPrice\":0,\"name\":\"新人优惠券\",\"price\":2,\"startTime\":\"2024-04-16 00:00:00\",\"tag\":\"全场可用\"}]', '', 1, 1714657798, 1714657798, 5, 1714657798);
INSERT INTO `la_system_log_operate` VALUES (380, 1, 'POST', '优惠券编辑', '127.0.0.1', '/api/coupon/edit', 'com.mdd.admin.controller.shop.ShopCouponController.edit()', '[{\"endTime\":\"2024-04-18 00:00:00\",\"id\":2,\"instr\":\"满5元可用\",\"minPrice\":5,\"name\":\"新人优惠券\",\"price\":10,\"startTime\":\"2024-04-16 00:00:00\",\"tag\":\"全场可用\"}]', '', 1, 1714657825, 1714657825, 5, 1714657825);
INSERT INTO `la_system_log_operate` VALUES (381, 1, 'POST', '优惠券编辑', '127.0.0.1', '/api/coupon/edit', 'com.mdd.admin.controller.shop.ShopCouponController.edit()', '[{\"endTime\":\"2024-04-18 00:00:00\",\"id\":2,\"instr\":\"满5元可用\",\"minPrice\":5,\"name\":\"新人优惠券\",\"price\":10,\"startTime\":\"2024-04-16 00:00:00\",\"tag\":\"全场可用\"}]', '', 1, 1714657881, 1714657881, 12, 1714657881);
INSERT INTO `la_system_log_operate` VALUES (382, 1, 'POST', '商品编辑', '127.0.0.1', '/api/goods/edit', 'com.mdd.admin.controller.shop.ShopGoodsController.edit()', '[{\"attrs\":[],\"categoryId\":3,\"descript\":\"由 M2 强势驱动，ProMotion自适应刷新屏幕，支持 Pencil （第二代)  \",\"detail\":\"<p><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/3VMHueoikoykgPKKNhHqyg.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/Z1jcG42Cy6B_144cJZJNmQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/6Tg9Em4bVedZaDX9DO7xJw.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/Ucz7qAZojv1hTDxFH2hopA.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/y7Uu2ThA7rHcUesMMaWuRg.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/xqryhLbOhH0TB-L9UuhycQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/></p>\",\"discPrice\":\"\",\"goodsName\":\"Apple iPad Pro 12.9英寸平板电脑 2022年款 256G WLAN版 M2芯片 Liquid视网膜XDR屏 MNXR3CH/A 深空灰色\",\"id\":8,\"image\":\"http://127.0.0.1:8082/api/uploads/image/20240415/2ec06d29-3a5c-4c48-8723-6450bac923cc.jpg\",\"isHot\":\"1\",\"isOnSale\":\"1\",\"price\":1,\"sales\":200,\"sort\":1,\"specName\":\"\",\"specType\":\"0\",\"stock\":50,\"verifyStatus\":\"1\"}]', '', 1, 1714706834, 1714706834, 19, 1714706835);
INSERT INTO `la_system_log_operate` VALUES (383, 1, 'POST', '商品编辑', '127.0.0.1', '/api/goods/edit', 'com.mdd.admin.controller.shop.ShopGoodsController.edit()', '[{\"attrs\":[],\"categoryId\":3,\"descript\":\"由 M2 强势驱动，ProMotion自适应刷新屏幕，支持 Pencil （第二代)  \",\"detail\":\"<p><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/3VMHueoikoykgPKKNhHqyg.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/Z1jcG42Cy6B_144cJZJNmQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/6Tg9Em4bVedZaDX9DO7xJw.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/Ucz7qAZojv1hTDxFH2hopA.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/y7Uu2ThA7rHcUesMMaWuRg.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/><img src=\\\"https://uimgproxy.suning.cn/uimg1/sop/commodity/xqryhLbOhH0TB-L9UuhycQ.jpg\\\" alt=\\\"\\\" data-href=\\\"\\\" style=\\\"\\\"/></p>\",\"discPrice\":\"\",\"goodsName\":\"Apple iPad Pro 12.9英寸平板电脑 2022年款 256G WLAN版 M2芯片 Liquid视网膜XDR屏 MNXR3CH/A 深空灰色\",\"id\":8,\"image\":\"http://127.0.0.1:8082/api/uploads/image/20240415/2ec06d29-3a5c-4c48-8723-6450bac923cc.jpg\",\"isHot\":\"1\",\"isOnSale\":\"1\",\"price\":7999,\"sales\":200,\"sort\":1,\"specName\":\"\",\"specType\":\"0\",\"stock\":50,\"verifyStatus\":\"1\"}]', '', 1, 1714707258, 1714707258, 7, 1714707258);
INSERT INTO `la_system_log_operate` VALUES (384, 1, 'POST', '用户地址删除', '127.0.0.1', '/api/address/del', 'com.mdd.admin.controller.shop.ShopAddressController.del()', '[{\"id\":4}]', '', 1, 1714707630, 1714707630, 10, 1714707630);
INSERT INTO `la_system_log_operate` VALUES (385, 1, 'GET', '角色列表', '127.0.0.1', '/api/system/role/list', 'com.mdd.admin.controller.system.SystemAuthRoleController.list()', 'pageNo=1&pageSize=15', '', 1, 1714707932, 1714707932, 32, 1714707932);
INSERT INTO `la_system_log_operate` VALUES (386, 1, 'GET', '用户删除', '127.0.0.1', '/api/user/delete', 'com.mdd.admin.controller.UserController.delete()', 'id=2', '', 1, 1714708145, 1714708145, 4, 1714708145);
INSERT INTO `la_system_log_operate` VALUES (387, 1, 'POST', '商品活动新增', '127.0.0.1', '/api/activity/add', 'com.mdd.admin.controller.shop.ShopGoodsActivityController.add()', '[{\"cprice\":5999,\"endFlag\":\"0\",\"endTime\":\"2024-05-03 16:00:00\",\"goodsId\":8,\"limitBuy\":1,\"name\":\"促销限购活动\",\"sort\":1,\"startTime\":\"2024-05-03 09:00:00\"}]', '', 1, 1714710109, 1714710109, 15, 1714710109);
INSERT INTO `la_system_log_operate` VALUES (388, 1, 'POST', '商品活动编辑', '127.0.0.1', '/api/activity/edit', 'com.mdd.admin.controller.shop.ShopGoodsActivityController.edit()', '[{\"cprice\":5499,\"endFlag\":\"0\",\"endTime\":\"2024-05-03 14:00:00\",\"goodsId\":10,\"id\":1,\"limitBuy\":2,\"name\":\"促销限购活动\",\"sort\":1,\"startTime\":\"2024-05-03 12:00:00\"}]', '', 1, 1714710777, 1714710777, 4, 1714710777);
INSERT INTO `la_system_log_operate` VALUES (389, 1, 'POST', '商品活动编辑', '127.0.0.1', '/api/activity/edit', 'com.mdd.admin.controller.shop.ShopGoodsActivityController.edit()', '[{\"cprice\":5999,\"endFlag\":\"0\",\"endTime\":\"2024-05-03 16:00:00\",\"goodsId\":8,\"id\":3,\"limitBuy\":1,\"name\":\"促销限购活动\",\"sort\":1,\"startTime\":\"2024-05-03 12:00:00\"}]', '', 1, 1714710790, 1714710790, 5, 1714710790);
INSERT INTO `la_system_log_operate` VALUES (390, 1, 'POST', '商品活动编辑', '127.0.0.1', '/api/activity/edit', 'com.mdd.admin.controller.shop.ShopGoodsActivityController.edit()', '[{\"cprice\":7499,\"endFlag\":\"0\",\"endTime\":\"2024-05-03 14:00:00\",\"goodsId\":8,\"id\":2,\"limitBuy\":1,\"name\":\"大甩卖\",\"sort\":0,\"startTime\":\"2024-05-03 12:00:00\"}]', '', 1, 1714710827, 1714710827, 5, 1714710827);
INSERT INTO `la_system_log_operate` VALUES (391, 1, 'POST', '商品活动编辑', '127.0.0.1', '/api/activity/edit', 'com.mdd.admin.controller.shop.ShopGoodsActivityController.edit()', '[{\"cprice\":5999,\"endFlag\":\"0\",\"endTime\":\"2024-05-16 16:00:00\",\"goodsId\":8,\"id\":3,\"limitBuy\":1,\"name\":\"促销限购活动\",\"sort\":1,\"startTime\":\"2024-05-15 11:00:00\"}]', '', 1, 1715745499, 1715745499, 4, 1715745499);
INSERT INTO `la_system_log_operate` VALUES (392, 1, 'POST', '商品活动编辑', '127.0.0.1', '/api/activity/edit', 'com.mdd.admin.controller.shop.ShopGoodsActivityController.edit()', '[{\"cprice\":5499,\"endFlag\":\"1\",\"endTime\":\"2024-05-15 11:00:00\",\"goodsId\":10,\"id\":1,\"limitBuy\":2,\"name\":\"促销限购活动\",\"sort\":1,\"startTime\":\"2024-05-15 09:00:00\"}]', '', 1, 1715745525, 1715745525, 4, 1715745525);
INSERT INTO `la_system_log_operate` VALUES (393, 1, 'POST', '评价编辑', '127.0.0.1', '/api/appraise/edit', 'com.mdd.admin.controller.shop.ShopAppraiseController.edit()', '[{\"id\":2,\"replay\":\"的法国队撒旦发射点\"}]', '', 1, 1715754986, 1715754986, 9, 1715754986);
INSERT INTO `la_system_log_operate` VALUES (394, 1, 'POST', '评价编辑', '127.0.0.1', '/api/appraise/edit', 'com.mdd.admin.controller.shop.ShopAppraiseController.edit()', '[{\"id\":2,\"replay\":\"的法国队撒旦发射点sdfsd \"}]', '', 1, 1715754991, 1715754991, 4, 1715754991);

-- ----------------------------
-- Table structure for la_user
-- ----------------------------
DROP TABLE IF EXISTS `la_user`;
CREATE TABLE `la_user`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `sn` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '编号',
  `avatar` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '头像',
  `real_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '真实姓名',
  `nickname` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '用户昵称',
  `username` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '用户账号',
  `password` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '用户密码',
  `mobile` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '用户电话',
  `money` decimal(10, 2) UNSIGNED NOT NULL DEFAULT 0.00 COMMENT '用户钱包',
  `salt` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '加密盐巴',
  `sex` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户性别: [1=男, 2=女]',
  `channel` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '注册渠道: [1=微信小程序, 2=微信公众号, 3=手机H5, 4=电脑PC, 5=苹果APP, 6=安卓APP]',
  `is_disable` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否禁用: [0=否, 1=是]',
  `is_delete` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否删除: [0=否, 1=是]',
  `is_new` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否是新注册用户: [1-是, 0-否]',
  `last_login_ip` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '最后登录IP',
  `last_login_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '最后登录时间',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `delete_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_user
-- ----------------------------
INSERT INTO `la_user` VALUES (1, 55801779, 'image/20240331/e028c8be-c9f1-4c68-95a2-703c59fe1c03.jpeg', '', 'Mi Manchi', 'u55801779', '', '', 1000000.00, '', 0, 1, 0, 0, 0, '192.168.0.105', 1715745371, 1711883569, 1711885124, 0);

-- ----------------------------
-- Table structure for la_user_auth
-- ----------------------------
DROP TABLE IF EXISTS `la_user_auth`;
CREATE TABLE `la_user_auth`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户ID',
  `openid` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT 'Openid',
  `unionid` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT 'Unionid',
  `terminal` tinyint UNSIGNED NOT NULL DEFAULT 1 COMMENT '客户端类型: [1=微信小程序, 2=微信公众号, 3=手机H5, 4=电脑PC, 5=苹果APP, 6=安卓APP]',
  `create_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `openid`(`openid` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户授权表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of la_user_auth
-- ----------------------------
INSERT INTO `la_user_auth` VALUES (1, 1, 'oXUtu55Sq09BmDDriqV0zb37hwKw', '0', 1, 1700631389, 1700631389);

SET FOREIGN_KEY_CHECKS = 1;
