/*
 Navicat Premium Data Transfer

 Source Server         : newwave
 Source Server Type    : MySQL
 Source Server Version : 100432
 Source Host           : localhost:3306
 Source Schema         : vorpcore_7fcc56

 Target Server Type    : MySQL
 Target Server Version : 100432
 File Encoding         : 65001

 Date: 10/09/2025 15:31:19
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for bank_users
-- ----------------------------
DROP TABLE IF EXISTS `bank_users`;
CREATE TABLE `bank_users`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `identifier` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `charidentifier` int NOT NULL,
  `money` double(22, 2) NULL DEFAULT 0.00,
  `gold` double(22, 2) NULL DEFAULT 0.00,
  `items` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `invspace` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `name`(`name` ASC) USING BTREE,
  INDEX `bankusers`(`identifier` ASC) USING BTREE,
  CONSTRAINT `bankusers` FOREIGN KEY (`identifier`) REFERENCES `users` (`identifier`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bank_users
-- ----------------------------

-- ----------------------------
-- Table structure for character_inventories
-- ----------------------------
DROP TABLE IF EXISTS `character_inventories`;
CREATE TABLE `character_inventories`  (
  `character_id` int NULL DEFAULT NULL,
  `inventory_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'default',
  `item_crafted_id` int NOT NULL,
  `item_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'item',
  `amount` int NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp,
  `degradation` int NULL DEFAULT NULL,
  `percentage` int NULL DEFAULT NULL,
  INDEX `character_inventory_idx`(`character_id` ASC, `inventory_type` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of character_inventories
-- ----------------------------
INSERT INTO `character_inventories` VALUES (1, 'default', 1, 'ammorevolvernormal', 1, '2025-07-22 14:53:42', NULL, NULL);
INSERT INTO `character_inventories` VALUES (1, 'default', 2, 'consumable_raspberrywater', 1, '2025-07-22 14:53:42', NULL, NULL);

-- ----------------------------
-- Table structure for characters
-- ----------------------------
DROP TABLE IF EXISTS `characters`;
CREATE TABLE `characters`  (
  `identifier` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '',
  `steamname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '',
  `charidentifier` int NOT NULL AUTO_INCREMENT,
  `group` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT 'user',
  `money` double(11, 2) NULL DEFAULT 0.00,
  `gold` double(11, 2) NULL DEFAULT 0.00,
  `rol` double(11, 2) NOT NULL DEFAULT 0.00,
  `xp` int NULL DEFAULT 0,
  `healthouter` int NULL DEFAULT 500,
  `healthinner` int NULL DEFAULT 100,
  `staminaouter` int NULL DEFAULT 100,
  `staminainner` int NULL DEFAULT 100,
  `hours` float NOT NULL DEFAULT 0,
  `LastLogin` date NULL DEFAULT NULL,
  `inventory` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
  `slots` decimal(20, 1) NOT NULL DEFAULT 35.0,
  `job` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT 'unemployed',
  `joblabel` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT 'Unemployed',
  `meta` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '{}',
  `firstname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT ' ',
  `lastname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT ' ',
  `character_desc` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `gender` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT ' ',
  `age` int NOT NULL DEFAULT 0,
  `nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT ' ',
  `skinPlayer` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
  `compPlayer` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
  `compTints` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
  `jobgrade` int NULL DEFAULT 0,
  `coords` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
  `status` varchar(140) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '{}',
  `isdead` tinyint(1) NULL DEFAULT 0,
  `skills` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
  `walk` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT 'noanim',
  `gunsmith` double(11, 2) NULL DEFAULT 0.00,
  `ammo` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
  `discordid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '0',
  `lastjoined` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
  UNIQUE INDEX `identifier_charidentifier`(`identifier` ASC, `charidentifier` ASC) USING BTREE,
  INDEX `charidentifier`(`charidentifier` ASC) USING BTREE,
  INDEX `identifier`(`identifier` ASC) USING BTREE,
  INDEX `compPlayer`(`compPlayer`(768) ASC) USING BTREE,
  INDEX `inventory`(`inventory`(768) ASC) USING BTREE,
  INDEX `coords`(`coords`(768) ASC) USING BTREE,
  INDEX `money`(`money` ASC) USING BTREE,
  INDEX `meta`(`meta` ASC) USING BTREE,
  INDEX `steamname`(`steamname` ASC) USING BTREE,
  CONSTRAINT `FK_characters_users` FOREIGN KEY (`identifier`) REFERENCES `users` (`identifier`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of characters
-- ----------------------------
INSERT INTO `characters` VALUES ('steam:11000010ba989c5', 'AlucardFagner', 1, 'user', 200.00, 0.00, 0.00, 0, 500, 100, 500, 100, 0, '2025-07-22', '{}', 35.0, 'unemployed', 'Unemployed', '{}', 'Alucard', 'Fagner', 'brabo de konoha', 'Male', 18, 'alucard', '{\"complex_visibility\":0,\"scars_tx_id\":0,\"foundation_visibility\":0,\"MouthCLLD\":0.0,\"MouthCRD\":0.0,\"LLiphH\":0.0,\"JawD\":0.0,\"EyeH\":0.0,\"lipsticks_palette_color_primary\":0,\"CheekBonesD\":0.0,\"LegsS\":0.0,\"NoseH\":0.0,\"eyeliner_palette_id\":0,\"hair_color_primary\":0,\"blush_palette_id\":0,\"foundation_opacity\":0,\"spots_visibility\":0,\"LegsType\":174153218,\"ULiphH\":0.0,\"NoseC\":0.0,\"EyeAng\":0.0,\"EarsW\":0.0,\"EyeBrowD\":0.0,\"NoseS\":0.0,\"ageing_tx_id\":0,\"complex_opacity\":0,\"paintedmasks_tx_id\":0,\"blush_visibility\":0,\"Hair\":2112480140,\"FaceD\":0.0,\"eyebrows_tx_id\":1,\"scars_visibility\":0,\"Eyes\":612262189,\"MouthCLD\":0.0,\"grime_visibility\":0,\"ChinD\":0.0,\"ChestS\":0.0,\"beardstabble_visibility\":0,\"foundation_palette_color_tertiary\":0,\"paintedmasks_palette_id\":0,\"HipsS\":0.0,\"NoseW\":0.0,\"grime_tx_id\":0,\"eyeliner_color_primary\":0,\"shadows_palette_color_tertiary\":0,\"ArmsS\":0.0,\"ShouldersT\":0.0,\"MouthCRW\":0.0,\"shadows_palette_color_secondary\":0,\"shadows_visibility\":0,\"Scale\":0.0,\"EyeBrowW\":0.0,\"moles_visibility\":0,\"spots_opacity\":0,\"EyeLidH\":0.0,\"eyeliner_tx_id\":0,\"lipsticks_palette_color_tertiary\":0,\"FaceW\":0.0,\"spots_tx_id\":0,\"ageing_visibility\":0,\"Body\":-162963160,\"paintedmasks_visibility\":0,\"lipsticks_visibility\":0,\"MouthCRH\":0.0,\"MouthCLH\":0.0,\"foundation_palette_id\":0,\"HeadSize\":0.0,\"NoseAng\":0.0,\"MouthD\":0.0,\"ShouldersS\":0.0,\"MouthY\":0.0,\"acne_visibility\":0,\"paintedmasks_palette_color_tertiary\":0,\"paintedmasks_palette_color_secondary\":0,\"beardstabble_tx_id\":0,\"foundation_palette_color_secondary\":0,\"foundation_palette_color_primary\":0,\"eyebrows_color\":1064202495,\"Torso\":0,\"lipsticks_tx_id\":0,\"ULiphD\":0.0,\"Waist\":0,\"blush_palette_color_primary\":0,\"hair_visibility\":0,\"EarsH\":0.0,\"NeckD\":0.0,\"CalvesS\":0.0,\"beardstabble_color_primary\":0,\"beardstabble_opacity\":0,\"scars_opacity\":0,\"blush_opacity\":0,\"hair_opacity\":0,\"blush_tx_id\":0,\"eyeliner_opacity\":0,\"lipsticks_palette_color_secondary\":0,\"acne_tx_id\":0,\"eyeliner_visibility\":0,\"shadows_palette_color_primary\":0,\"hair_tx_id\":0,\"paintedmasks_palette_color_primary\":0,\"EyeBrowH\":0.0,\"shadows_opacity\":0,\"shadows_palette_id\":0,\"MouthCRLD\":0.0,\"shadows_tx_id\":0,\"paintedmasks_opacity\":0,\"NoseDis\":0.0,\"grime_opacity\":0,\"moles_opacity\":0,\"MouthW\":0.0,\"moles_tx_id\":0,\"EyeLidL\":0.0,\"freckles_opacity\":0,\"EyeLidW\":0.0,\"ageing_opacity\":0,\"ChinW\":0.0,\"Beard\":0,\"freckles_visibility\":0,\"acne_opacity\":0,\"MouthX\":0.0,\"ULiphW\":0.0,\"lipsticks_opacity\":0,\"complex_tx_id\":0,\"disc_opacity\":0,\"EyeDis\":0.0,\"disc_visibility\":0,\"foundation_tx_id\":0,\"disc_tx_id\":0,\"eyebrows_visibility\":1,\"freckles_tx_id\":0,\"ChinH\":0.0,\"EyeD\":0.0,\"JawW\":0.0,\"JawH\":0.0,\"LLiphD\":0.0,\"LLiphW\":0.0,\"CheekBonesW\":0.0,\"CheekBonesH\":0.0,\"lipsticks_palette_id\":0,\"FaceS\":0.0,\"eyebrows_opacity\":1.0,\"MouthCLW\":0.0,\"EarsD\":0.0,\"NeckW\":0.0,\"BodyType\":-162963160,\"HeadType\":-2064391035,\"albedo\":317354806,\"ShouldersM\":0.0,\"sex\":\"mp_male\",\"EyeLidR\":0.0,\"EarsA\":0.0,\"WaistW\":0.0}', '{\"Suspender\":-1,\"Glove\":-1,\"EyeWear\":-1,\"Poncho\":-1,\"Gauntlets\":-1,\"Satchels\":-1,\"Teeth\":712446626,\"NeckWear\":-1,\"Cloak\":-1,\"Spurs\":-1,\"RingLh\":-1,\"Shirt\":-1665588256,\"Bracelet\":-1,\"Buckle\":-1,\"Bow\":-1,\"Gunbelt\":795591403,\"Badge\":-1,\"Pant\":1939930032,\"Vest\":-1,\"Mask\":-1,\"Loadouts\":-1,\"Accessories\":-1,\"Hat\":-1,\"Spats\":-1,\"Skirt\":-1,\"GunbeltAccs\":-1,\"Chap\":-1,\"Coat\":-1,\"Boots\":-218859683,\"CoatClosed\":-1,\"Armor\":-1,\"RingRh\":-1,\"Holster\":-1,\"Dress\":-1,\"Belt\":-1,\"NeckTies\":-1}', '{\"Boots\":{\"-218859683\":{\"tint2\":0,\"palette\":0,\"tint0\":0,\"tint1\":0}},\"Pant\":{\"1939930032\":{\"tint2\":0,\"palette\":0,\"tint0\":0,\"tint1\":0}},\"Shirt\":{\"-1665588256\":{\"tint2\":0,\"palette\":0,\"tint0\":0,\"tint1\":0}}}', 0, '{\"x\":1301.6966552734376,\"y\":-1009.7274780273438,\"z\":76.4930419921875,\"heading\":235.2755889892578}', '{\"Thirst\":896,\"Metabolism\":-120,\"Hunger\":948}', 0, '{\"Mining\":{\"NextLevel\":100,\"Level\":1,\"Exp\":0,\"MaxLevel\":5,\"Label\":\"Beginner\"},\"Fishing\":{\"NextLevel\":100,\"Level\":1,\"Exp\":0,\"MaxLevel\":5,\"Label\":\"Beginner\"},\"Hunting\":{\"NextLevel\":100,\"Level\":1,\"Exp\":0,\"MaxLevel\":5,\"Label\":\"Beginner\"},\"Crafting\":{\"NextLevel\":100,\"Level\":1,\"Exp\":0,\"MaxLevel\":5,\"Label\":\"Beginner\"}}', 'noanim', 0.00, '{}', '485599805070901248', '[]');

-- ----------------------------
-- Table structure for herbalists
-- ----------------------------
DROP TABLE IF EXISTS `herbalists`;
CREATE TABLE `herbalists`  (
  `identifier` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `charidentifier` int NOT NULL,
  `location` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  PRIMARY KEY (`identifier`) USING BTREE,
  UNIQUE INDEX `identifier_charidentifier`(`identifier` ASC, `charidentifier` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of herbalists
-- ----------------------------

-- ----------------------------
-- Table structure for horse_complements
-- ----------------------------
DROP TABLE IF EXISTS `horse_complements`;
CREATE TABLE `horse_complements`  (
  `identifier` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `charidentifier` int NOT NULL,
  `complements` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  UNIQUE INDEX `identifier`(`identifier` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of horse_complements
-- ----------------------------
INSERT INTO `horse_complements` VALUES ('1', 1, '[]');

-- ----------------------------
-- Table structure for housing
-- ----------------------------
DROP TABLE IF EXISTS `housing`;
CREATE TABLE `housing`  (
  `id` int NOT NULL,
  `name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `identifier` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `charidentifier` int NOT NULL,
  `key` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of housing
-- ----------------------------

-- ----------------------------
-- Table structure for item_group
-- ----------------------------
DROP TABLE IF EXISTS `item_group`;
CREATE TABLE `item_group`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `description` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT 'Description of Item Group',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of item_group
-- ----------------------------
INSERT INTO `item_group` VALUES (1, 'default');
INSERT INTO `item_group` VALUES (2, 'medical');
INSERT INTO `item_group` VALUES (3, 'foods');
INSERT INTO `item_group` VALUES (4, 'tools');
INSERT INTO `item_group` VALUES (5, 'weapons');
INSERT INTO `item_group` VALUES (6, 'ammo');
INSERT INTO `item_group` VALUES (7, 'documents');
INSERT INTO `item_group` VALUES (8, 'animals');
INSERT INTO `item_group` VALUES (9, 'valuables');
INSERT INTO `item_group` VALUES (10, 'horse');
INSERT INTO `item_group` VALUES (11, 'herbs');

-- ----------------------------
-- Table structure for items
-- ----------------------------
DROP TABLE IF EXISTS `items`;
CREATE TABLE `items`  (
  `item` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `label` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `limit` int NOT NULL DEFAULT 1,
  `can_remove` tinyint(1) NOT NULL DEFAULT 1,
  `type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `usable` tinyint(1) NULL DEFAULT NULL,
  `id` int NOT NULL AUTO_INCREMENT,
  `groupId` int UNSIGNED NOT NULL DEFAULT 1 COMMENT 'Item Group ID for Filtering',
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
  `desc` varchar(5550) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'nice item',
  `degradation` int NOT NULL DEFAULT 0 COMMENT 'if 0 Item do not degrade use a positive number (in minutes) to enable degradation min is 1',
  `weight` decimal(20, 2) NOT NULL DEFAULT 0.25,
  PRIMARY KEY (`item`) USING BTREE,
  UNIQUE INDEX `id`(`id` ASC) USING BTREE,
  INDEX `FK_items_item_group`(`groupId` ASC) USING BTREE,
  CONSTRAINT `FK_items_item_group` FOREIGN KEY (`groupId`) REFERENCES `item_group` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `metadata` CHECK (json_valid(`metadata`))
) ENGINE = InnoDB AUTO_INCREMENT = 998 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of items
-- ----------------------------
INSERT INTO `items` VALUES ('absinthe', 'Absinto', 10, 1, 'item_standard', 1, 733, 1, '{}', 'Um espírito com sabor de anis derivado de várias plantas, incluindo flores e folhas de Artemisia absinthium', 0, 0.25);
INSERT INTO `items` VALUES ('acid', 'Ácido', 10, 1, 'item_standard', 1, 1, 1, '{}', 'Uma substância corrosiva usada para vários propósitos.', 0, 0.25);
INSERT INTO `items` VALUES ('Agarita', 'Agarita', 10, 1, 'item_standard', 1, 2, 1, '{}', 'Uma planta florida encontrada na natureza, conhecida por suas propriedades medicinais.', 0, 0.25);
INSERT INTO `items` VALUES ('Agarita_Seed', 'Semente de Agarita', 10, 1, 'item_standard', 1, 3, 1, '{}', 'Uma semente que pode ser plantada para cultivar Agarita.', 0, 0.25);
INSERT INTO `items` VALUES ('Alaskan_Ginseng', 'Ginseng Alasca', 10, 1, 'item_standard', 1, 4, 1, '{}', 'Um tipo de ginseng nativo do Alasca, valorizado por suas propriedades curativas.', 0, 0.25);
INSERT INTO `items` VALUES ('Alaskan_Ginseng_Seed', 'Semente de Ginseng Alasca', 10, 1, 'item_standard', 1, 5, 1, '{}', 'Uma semente que pode ser plantada para cultivar Ginseng Alasca.', 0, 0.25);
INSERT INTO `items` VALUES ('alcohol', 'Álcool', 10, 1, 'item_standard', 1, 6, 1, '{}', 'Uma bebida intoxicante consumida para fins recreativos.', 0, 0.25);
INSERT INTO `items` VALUES ('aligatormeat', 'Carne de Jacaré', 20, 1, 'item_standard', 1, 7, 1, '{}', 'Carne crua obtida da caça de jacarés, adequada para cozinhar.', 0, 0.25);
INSERT INTO `items` VALUES ('aligators', 'Pele de Jacaré', 20, 1, 'item_standard', 1, 8, 1, '{}', 'A pele de um jacaré, comumente usada para artesanato e comércio.', 0, 0.25);
INSERT INTO `items` VALUES ('aligatorto', 'Dente de Jacaré', 20, 1, 'item_standard', 1, 9, 1, '{}', 'Um dente extraído de um jacaré, às vezes usado para fins decorativos.', 0, 0.25);
INSERT INTO `items` VALUES ('American_Ginseng', 'Ginseng Americano', 10, 1, 'item_standard', 1, 10, 1, '{}', 'Uma espécie de ginseng nativa da América do Norte, valorizada por suas propriedades medicinais.', 0, 0.25);
INSERT INTO `items` VALUES ('American_Ginseng_Seed', 'Semente de Ginseng Americano', 10, 1, 'item_standard', 1, 11, 1, '{}', 'Uma semente que pode ser plantada para cultivar Ginseng Americano.', 0, 0.25);
INSERT INTO `items` VALUES ('ammoarrowdynamite', 'Flecha Explosiva', 10, 1, 'item_standard', 1, 13, 1, '{}', 'Uma flecha explosiva projetada para causar dano significativo ao impacto.', 0, 0.25);
INSERT INTO `items` VALUES ('ammoarrowfire', 'Flecha Incendiária', 10, 1, 'item_standard', 1, 14, 1, '{}', 'Uma flecha equipada com ponta flamejante, capaz de incendiar alvos.', 0, 0.25);
INSERT INTO `items` VALUES ('ammoarrowimproved', 'Flecha Melhorada', 10, 1, 'item_standard', 1, 15, 1, '{}', 'Uma flecha aprimorada com maior precisão e dano.', 0, 0.25);
INSERT INTO `items` VALUES ('ammoarrownormal', 'Flecha Normal', 10, 1, 'item_standard', 1, 12, 1, '{}', 'Uma flecha padrão usada com arcos para caça e combate.', 0, 0.25);
INSERT INTO `items` VALUES ('ammoarrowpoison', 'Flecha Envenenada', 10, 1, 'item_standard', 1, 16, 1, '{}', 'Uma flecha revestida com substância venenosa, capaz de causar dano adicional ao longo do tempo.', 0, 0.25);
INSERT INTO `items` VALUES ('ammoarrowsmallgame', 'Flecha para Pequenos Animais', 10, 1, 'item_standard', 1, 17, 1, '{}', 'Uma flecha especializada para caçar pequenos animais sem danificar suas peles.', 0, 0.25);
INSERT INTO `items` VALUES ('ammobolahawk', 'Munição de Bola Hawk', 10, 1, 'item_standard', 1, 18, 1, '{}', 'Um projétil com pesos presos a cordas, usado para imobilizar alvos.', 0, 0.25);
INSERT INTO `items` VALUES ('ammobolainterwired', 'Munição de Bola Entrelaçada', 10, 1, 'item_standard', 1, 19, 1, '{}', 'Munição de bola reforçada com materiais entrelaçados, proporcionando maior durabilidade.', 0, 0.25);
INSERT INTO `items` VALUES ('ammobolaironspiked', 'Munição de Bola com Espinhos de Ferro', 10, 1, 'item_standard', 1, 20, 1, '{}', 'Munição de bola com espinhos de ferro, causando dano adicional a alvos imobilizados.', 0, 0.25);
INSERT INTO `items` VALUES ('ammobolla', 'Munição de Bola', 10, 1, 'item_standard', 1, 21, 1, '{}', 'Arma de arremesso com pesos usada para enredar e imobilizar alvos.', 0, 0.25);
INSERT INTO `items` VALUES ('ammodynamite', 'Dinamite', 10, 1, 'item_standard', 1, 22, 1, '{}', 'Dispositivo explosivo com pavio curto, capaz de causar grande dano.', 0, 0.25);
INSERT INTO `items` VALUES ('ammoelephant', 'Munição de Rifle de Elefante', 10, 1, 'item_standard', 1, 23, 1, '{}', 'Munição projetada para rifles poderosos, com alto poder de parada.', 0, 0.25);
INSERT INTO `items` VALUES ('ammoknives', 'Munição de Facas', 10, 1, 'item_standard', 1, 24, 1, '{}', 'Munição para facas de arremesso, usada como arma versátil e silenciosa.', 0, 0.25);
INSERT INTO `items` VALUES ('ammomolotov', 'Coquetel Molotov', 10, 1, 'item_standard', 1, 25, 1, '{}', 'Frasco de vidro com líquido inflamável, que explode em chamas ao impactar.', 0, 0.25);
INSERT INTO `items` VALUES ('ammopistolexplosive', 'Munição de Pistola Explosiva', 10, 1, 'item_standard', 1, 26, 1, '{}', 'Munição para pistola com propriedades explosivas, causando grande dano ao impacto.', 0, 0.25);
INSERT INTO `items` VALUES ('ammopistolexpress', 'Munição de Pistola Express', 10, 1, 'item_standard', 1, 27, 1, '{}', 'Munição de alta velocidade para pistolas, com maior alcance e dano.', 0, 0.25);
INSERT INTO `items` VALUES ('ammopistolnormal', 'Munição de Pistola Normal', 10, 1, 'item_standard', 1, 28, 1, '{}', 'Munição padrão para pistolas, usada em autodefesa e combate.', 0, 0.25);
INSERT INTO `items` VALUES ('ammopistolsplitpoint', 'Munição de Pistola Ponta Partida', 10, 1, 'item_standard', 1, 29, 1, '{}', 'Munição com ponta partida, projetada para causar mais dano e melhorar precisão.', 0, 0.25);
INSERT INTO `items` VALUES ('ammopistolvelocity', 'Munição de Pistola Veloz', 10, 1, 'item_standard', 1, 30, 1, '{}', 'Munição que aumenta a velocidade e precisão de tiros de pistola.', 0, 0.25);
INSERT INTO `items` VALUES ('ammopoisonbottle', 'Frasco de Veneno', 10, 1, 'item_standard', 1, 31, 1, '{}', 'Frasco de vidro com substância venenosa, usada para envenenar armas.', 0, 0.25);
INSERT INTO `items` VALUES ('ammorepeaterexplosive', 'Munição de Rifle Repetidor Explosiva', 10, 1, 'item_standard', 1, 32, 1, '{}', 'Munição explosiva para rifles repetidores, causando grande dano ao impacto.', 0, 0.25);
INSERT INTO `items` VALUES ('ammorepeaterexpress', 'Munição de Rifle Repetidor Express', 10, 1, 'item_standard', 1, 33, 1, '{}', 'Munição de alta velocidade para rifles repetidores, com maior alcance e dano.', 0, 0.25);
INSERT INTO `items` VALUES ('ammorepeaternormal', 'Munição de Rifle Repetidor Normal', 10, 1, 'item_standard', 1, 34, 1, '{}', 'Munição padrão para rifles repetidores, usada em autodefesa e combate.', 0, 0.25);
INSERT INTO `items` VALUES ('ammorepeatersplitpoint', 'Munição de Rifle Repetidor Ponta Partida', 10, 1, 'item_standard', 1, 35, 1, '{}', 'Munição com ponta partida para rifles repetidores, causando mais dano e melhorando precisão.', 0, 0.25);
INSERT INTO `items` VALUES ('ammorepeatervelocity', 'Munição de Rifle Repetidor Veloz', 10, 1, 'item_standard', 1, 36, 1, '{}', 'Munição que aumenta velocidade e precisão de tiros de rifles repetidores.', 0, 0.25);
INSERT INTO `items` VALUES ('ammorevolverexplosive', 'Munição de Revólver Explosiva', 10, 1, 'item_standard', 1, 37, 1, '{}', 'Munição explosiva para revólveres, causando grande dano ao impacto.', 0, 0.25);
INSERT INTO `items` VALUES ('ammorevolverexpress', 'Munição de Revólver Express', 10, 1, 'item_standard', 1, 38, 1, '{}', 'Munição de alta velocidade para revólveres, com maior alcance e dano.', 0, 0.25);
INSERT INTO `items` VALUES ('ammorevolvernormal', 'Munição de Revólver Normal', 10, 1, 'item_standard', 1, 39, 1, '{}', 'Munição padrão para revólveres, usada em autodefesa e combate.', 0, 0.25);
INSERT INTO `items` VALUES ('ammorevolversplitpoint', 'Munição de Revólver Ponta Partida', 10, 1, 'item_standard', 1, 40, 1, '{}', 'Munição com ponta partida para revólveres, causando mais dano e melhorando precisão.', 0, 0.25);
INSERT INTO `items` VALUES ('ammorevolvervelocity', 'Munição de Revólver Veloz', 10, 1, 'item_standard', 1, 41, 1, '{}', 'Munição que aumenta velocidade e precisão de tiros de revólveres.', 0, 0.25);
INSERT INTO `items` VALUES ('ammorifleexplosive', 'Munição de Rifle Explosiva', 10, 1, 'item_standard', 1, 42, 1, '{}', 'Munição explosiva para rifles, causando grande dano ao impacto.', 0, 0.25);
INSERT INTO `items` VALUES ('ammorifleexpress', 'Munição de Rifle Express', 10, 1, 'item_standard', 1, 43, 1, '{}', 'Munição de alta velocidade para rifles, com maior alcance e dano.', 0, 0.25);
INSERT INTO `items` VALUES ('ammoriflenormal', 'Munição de Rifle Normal', 10, 1, 'item_standard', 1, 44, 1, '{}', 'Munição padrão para rifles, usada em autodefesa e combate.', 0, 0.25);
INSERT INTO `items` VALUES ('ammoriflesplitpoint', 'Munição de Rifle Ponta Partida', 10, 1, 'item_standard', 1, 45, 1, '{}', 'Munição com ponta partida para rifles, causando mais dano e melhorando precisão.', 0, 0.25);
INSERT INTO `items` VALUES ('ammoriflevelocity', 'Munição de Rifle Veloz', 10, 1, 'item_standard', 1, 46, 1, '{}', 'Munição que aumenta velocidade e precisão de tiros de rifles.', 0, 0.25);
INSERT INTO `items` VALUES ('ammoshotgunexplosive', 'Munição de Espingarda Explosiva', 10, 1, 'item_standard', 1, 47, 1, '{}', 'Munição explosiva para espingardas, causando grande dano ao impacto.', 0, 0.25);
INSERT INTO `items` VALUES ('ammoshotgunincendiary', 'Munição de Espingarda Incendiária', 10, 1, 'item_standard', 1, 48, 1, '{}', 'Munição que incendeia alvos, fazendo-os pegar fogo.', 0, 0.25);
INSERT INTO `items` VALUES ('ammoshotgunnormal', 'Munição de Espingarda Normal', 10, 1, 'item_standard', 1, 49, 1, '{}', 'Munição padrão para espingardas, usada em autodefesa e combate.', 0, 0.25);
INSERT INTO `items` VALUES ('ammoshotgunslug', 'Munição de Espingarda Slug', 10, 1, 'item_standard', 1, 50, 1, '{}', 'Munição com projétil único, oferecendo maior precisão e alcance para espingardas.', 0, 0.25);
INSERT INTO `items` VALUES ('ammotomahawk', 'Munição de Tomahawk', 10, 1, 'item_standard', 1, 51, 1, '{}', 'Munição usada para armas de arremesso Tomahawk', 0, 0.25);
INSERT INTO `items` VALUES ('ammovarmint', 'Munição de Rifle para Pragas', 10, 1, 'item_standard', 1, 52, 1, '{}', 'Munição usada em rifles para controle de pragas', 0, 0.25);
INSERT INTO `items` VALUES ('ammovarminttranq', 'Munição de Rifle para Pragas Tranquilizante', 10, 1, 'item_standard', 1, 53, 1, '{}', 'Munição usada para tranquilizar animais com rifles para pragas', 0, 0.25);
INSERT INTO `items` VALUES ('ammovoldynamite', 'Dinamite Volátil', 10, 1, 'item_standard', 1, 54, 1, '{}', 'Munição usada para fabricar Dinamite Volátil', 0, 0.25);
INSERT INTO `items` VALUES ('ammovolmolotov', 'Coquetel Molotov Volátil', 10, 1, 'item_standard', 1, 55, 1, '{}', 'Munição usada para fabricar Coquetéis Molotov Voláteis', 0, 0.25);
INSERT INTO `items` VALUES ('animal_crawfish', 'Lagostim', 10, 1, 'item_standard', 1, 958, 1, '{}', 'Um pequeno crustáceo de água doce.', 0, 0.25);
INSERT INTO `items` VALUES ('antipoison', 'Antiveneno', 20, 1, 'item_standard', 1, 56, 1, '{}', 'Um medicamento usado para neutralizar os efeitos de veneno', 0, 0.25);
INSERT INTO `items` VALUES ('antipoison2', 'Antiveneno de Cobra', 20, 1, 'item_standard', 1, 57, 1, '{}', 'Um antídoto usado para repelir cobras', 0, 0.25);
INSERT INTO `items` VALUES ('apple', 'Maçã', 20, 1, 'item_standard', 1, 58, 1, '{}', 'Uma fruta suculenta e deliciosa', 0, 0.25);
INSERT INTO `items` VALUES ('applebarrel', 'Barril de Maçãs', 20, 1, 'item_standard', 1, 59, 1, '{}', 'Um barril cheio de maçãs frescas', 0, 0.25);
INSERT INTO `items` VALUES ('applebasket', 'Cesta de Maçãs', 20, 1, 'item_standard', 1, 60, 1, '{}', 'Uma cesta cheia de maçãs frescas', 0, 0.25);
INSERT INTO `items` VALUES ('appleCrumbMash', 'Mistura de Menta e Frutas', 10, 1, 'item_standard', 1, 61, 1, '{}', 'Uma mistura de menta e frutas usada para fabricar Moonshine', 0, 0.25);
INSERT INTO `items` VALUES ('appleCrumbMoonshine', 'Moonshine de Menta e Frutas', 10, 1, 'item_standard', 1, 62, 1, '{}', 'Uma bebida alcoólica forte feita de menta e frutas', 0, 0.25);
INSERT INTO `items` VALUES ('apple_barrel', 'Barril de Maçãs', 20, 1, 'item_standard', 1, 63, 1, '{}', 'Um barril cheio de maçãs frescas', 0, 0.25);
INSERT INTO `items` VALUES ('apple_basket', 'Cesta de Maçãs', 20, 1, 'item_standard', 1, 64, 1, '{}', 'Uma cesta cheia de maçãs frescas', 0, 0.25);
INSERT INTO `items` VALUES ('Apple_Seed', 'Semente de Maçã', 10, 1, 'item_standard', 1, 65, 1, '{}', 'Uma semente usada para cultivar macieiras', 0, 0.25);
INSERT INTO `items` VALUES ('armadilloc', 'Garras de Tatu', 20, 1, 'item_standard', 1, 66, 1, '{}', 'Garras afiadas obtidas de um tatu', 0, 0.25);
INSERT INTO `items` VALUES ('armadillos', 'Pele de Tatu', 20, 1, 'item_standard', 1, 67, 1, '{}', 'Uma pele obtida de um tatu', 0, 0.25);
INSERT INTO `items` VALUES ('asnakes', 'Pele de Cobra Copperhead', 20, 1, 'item_standard', 1, 68, 1, '{}', 'Uma pele valiosa de uma cobra Copperhead.', 0, 0.25);
INSERT INTO `items` VALUES ('a_c_fishbluegil_01_ms', 'Bluegil Médio', 10, 1, 'item_standard', 0, 69, 1, '{}', 'Um peixe Bluegil de tamanho médio.', 0, 0.25);
INSERT INTO `items` VALUES ('a_c_fishbluegil_01_sm', 'Bluegil Pequeno', 5, 1, 'item_standard', 0, 70, 1, '{}', 'Um peixe Bluegil pequeno.', 0, 0.25);
INSERT INTO `items` VALUES ('a_c_fishbullheadcat_01_ms', 'Bullhead Médio', 10, 1, 'item_standard', 0, 71, 1, '{}', 'Um peixe Bullhead de tamanho médio.', 0, 0.25);
INSERT INTO `items` VALUES ('a_c_fishbullheadcat_01_sm', 'Bullhead Pequeno', 5, 1, 'item_standard', 0, 72, 1, '{}', 'Um peixe Bullhead pequeno.', 0, 0.25);
INSERT INTO `items` VALUES ('a_c_fishchainpickerel_01_ms', 'Pickerel Médio', 10, 1, 'item_standard', 0, 73, 1, '{}', 'Um peixe Pickerel de tamanho médio.', 0, 0.25);
INSERT INTO `items` VALUES ('a_c_fishchainpickerel_01_sm', 'Pickerel Pequeno', 5, 1, 'item_standard', 0, 74, 1, '{}', 'Um peixe Pickerel pequeno.', 0, 0.25);
INSERT INTO `items` VALUES ('a_c_fishlargemouthbass_01_ms', 'Bass de Boca Larga', 10, 1, 'item_standard', 0, 75, 1, '{}', 'Um grande peixe Bass de Boca Larga.', 0, 0.25);
INSERT INTO `items` VALUES ('a_c_fishperch_01_ms', 'Percha Médio', 10, 1, 'item_standard', 0, 76, 1, '{}', 'Um peixe Percha de tamanho médio.', 0, 0.25);
INSERT INTO `items` VALUES ('a_c_fishperch_01_sm', 'Percha Pequeno', 5, 1, 'item_standard', 0, 77, 1, '{}', 'Um peixe Percha pequeno.', 0, 0.25);
INSERT INTO `items` VALUES ('a_c_fishrainbowtrout_01_ms', 'Truta Arco-Íris', 10, 1, 'item_standard', 0, 78, 1, '{}', 'Uma Truta Arco-Íris.', 0, 0.25);
INSERT INTO `items` VALUES ('a_c_fishredfinpickerel_01_ms', 'Pickerel de Barbatana Vermelha Médio', 10, 1, 'item_standard', 0, 79, 1, '{}', 'Um peixe Pickerel de Barbatana Vermelha de tamanho médio.', 0, 0.25);
INSERT INTO `items` VALUES ('a_c_fishredfinpickerel_01_sm', 'Pickerel de Barbatana Vermelha Pequeno', 5, 1, 'item_standard', 0, 80, 1, '{}', 'Um peixe Pickerel de Barbatana Vermelha pequeno.', 0, 0.25);
INSERT INTO `items` VALUES ('a_c_fishrockbass_01_ms', 'Rockbass Médio', 10, 1, 'item_standard', 0, 81, 1, '{}', 'Um peixe Rockbass de tamanho médio.', 0, 0.25);
INSERT INTO `items` VALUES ('a_c_fishrockbass_01_sm', 'Rockbass Pequeno', 5, 1, 'item_standard', 0, 82, 1, '{}', 'Um peixe Rockbass pequeno.', 0, 0.25);
INSERT INTO `items` VALUES ('a_c_fishsalmonsockeye_01_ms', 'Salmão Sockeye', 10, 1, 'item_standard', 0, 83, 1, '{}', 'Um Salmão Sockeye.', 0, 0.25);
INSERT INTO `items` VALUES ('a_c_fishsmallmouthbass_01_ms', 'Bass de Boca Pequena', 10, 1, 'item_standard', 0, 84, 1, '{}', 'Um peixe Bass pequeno e saboroso.', 0, 0.25);
INSERT INTO `items` VALUES ('bacon', 'Bacon', 10, 1, 'item_standard', 1, 734, 1, '{}', 'Bacon, o que mais você precisa saber?', 0, 0.25);
INSERT INTO `items` VALUES ('badgers', 'Pele de Texugo', 20, 1, 'item_standard', 1, 85, 1, '{}', 'Pele obtida de um texugo.', 0, 0.25);
INSERT INTO `items` VALUES ('bait', 'Isca', 20, 1, 'item_standard', 1, 86, 1, '{}', 'Usada como isca para atrair peixes durante a pesca.', 0, 0.25);
INSERT INTO `items` VALUES ('banana', 'Banana', 20, 1, 'item_standard', 1, 87, 1, '{}', 'Uma fruta tropical deliciosa e nutritiva.', 0, 0.25);
INSERT INTO `items` VALUES ('bandage', 'Bandagem', 20, 1, 'item_standard', 1, 88, 1, '{}', 'Um item médico usado para cobrir feridas.', 0, 0.25);
INSERT INTO `items` VALUES ('bandage_2', 'Bandagem', 20, 1, 'item_standard', 1, 89, 1, '{}', 'Um item médico usado para cobrir feridas.', 0, 0.25);
INSERT INTO `items` VALUES ('barrel', 'Barril', 5, 1, 'item_standard', 1, 90, 1, '{}', 'Um recipiente de madeira ou metal usado para armazenar ou transportar mercadorias.', 0, 0.25);
INSERT INTO `items` VALUES ('bat_c', 'Morcego', 20, 1, 'item_standard', 1, 91, 1, '{}', 'Um mamífero voador conhecido por seus hábitos noturnos.', 0, 0.25);
INSERT INTO `items` VALUES ('Bay_Bolete', 'Bay Bolete', 10, 1, 'item_standard', 1, 92, 1, '{}', 'Um cogumelo comestível com chapéu marrom e poros amarelos.', 0, 0.25);
INSERT INTO `items` VALUES ('Bay_Bolete_Seed', 'Semente de Bay Bolete', 10, 1, 'item_standard', 1, 93, 1, '{}', 'Uma semente que pode ser plantada para cultivar cogumelos Bay Bolete.', 0, 0.25);
INSERT INTO `items` VALUES ('bbears', 'Pele de Urso Negro', 20, 1, 'item_standard', 1, 94, 1, '{}', 'Pele obtida de um urso negro.', 0, 0.25);
INSERT INTO `items` VALUES ('bbirdb', 'Bico de Corvo-Marinho', 20, 1, 'item_standard', 1, 95, 1, '{}', 'Bico obtido de um corvo-marinho.', 0, 0.25);
INSERT INTO `items` VALUES ('bbirdf', 'Pena de Corvo-Marinho', 20, 1, 'item_standard', 1, 96, 1, '{}', 'Pena obtida de um corvo-marinho.', 0, 0.25);
INSERT INTO `items` VALUES ('bcandle', 'Vela em Garrafa', 20, 1, 'item_standard', 1, 97, 1, '{}', 'Uma vela feita dentro de uma garrafa de vidro.', 0, 0.25);
INSERT INTO `items` VALUES ('bearbench', 'Banco de Urso', 20, 1, 'item_standard', 1, 98, 1, '{}', 'Um banco feito com pele e ossos de urso.', 0, 0.25);
INSERT INTO `items` VALUES ('bearc', 'Garras de Urso', 20, 1, 'item_standard', 1, 99, 1, '{}', 'Garras afiadas obtidas de um urso.', 0, 0.25);
INSERT INTO `items` VALUES ('beart', 'Dente de Urso', 20, 1, 'item_standard', 1, 100, 1, '{}', 'Um dente obtido de um urso.', 0, 0.25);
INSERT INTO `items` VALUES ('beartrap', 'Armadilha para Ursos', 10, 1, 'item_standard', 1, 735, 1, '{}', 'Uma armadilha resistente usada para capturar animais ou impedir intrusos', 0, 0.25);
INSERT INTO `items` VALUES ('bear_bench', 'Banco de Urso', 20, 1, 'item_standard', 1, 101, 1, '{}', 'Um banco feito com pele e ossos de urso.', 0, 0.25);
INSERT INTO `items` VALUES ('beavertail', 'Cauda de Castor', 20, 1, 'item_standard', 1, 102, 1, '{}', 'Uma cauda plana e escamosa obtida de um castor.', 0, 0.25);
INSERT INTO `items` VALUES ('beawers', 'Pele de Castor', 20, 1, 'item_standard', 1, 103, 1, '{}', 'Uma pele obtida de um castor.', 0, 0.25);
INSERT INTO `items` VALUES ('beef', 'Carne Bovina', 20, 1, 'item_standard', 1, 104, 1, '{}', 'Carne bovina fresca e macia.', 0, 0.25);
INSERT INTO `items` VALUES ('beefjerky', 'Carne Seca', 20, 1, 'item_standard', 1, 105, 1, '{}', 'Carne bovina desidratada e temperada.', 0, 0.25);
INSERT INTO `items` VALUES ('beer', 'Cerveja', 10, 1, 'item_standard', 1, 106, 1, '{}', 'Uma bebida alcoólica fermentada a partir de grãos.', 0, 0.25);
INSERT INTO `items` VALUES ('beerbox', 'Caixa de Cerveja', 20, 1, 'item_standard', 1, 107, 1, '{}', 'Um recipiente com várias garrafas de cerveja.', 0, 0.25);
INSERT INTO `items` VALUES ('bigchest', 'Baú Grande', 1, 1, 'item_standard', 1, 108, 1, '{}', 'Um baú grande para armazenar itens.', 0, 0.25);
INSERT INTO `items` VALUES ('biggame', 'Carne de Caça Grande', 20, 1, 'item_standard', 1, 109, 1, '{}', 'Carne obtida de um animal de caça de grande porte.', 0, 0.25);
INSERT INTO `items` VALUES ('Big_Leather', 'Couro Grande', 10, 1, 'item_standard', 1, 110, 1, '{}', 'Um grande pedaço de couro.', 0, 0.25);
INSERT INTO `items` VALUES ('bird', 'Carne de Ave', 20, 1, 'item_standard', 1, 111, 1, '{}', 'Carne obtida de uma ave.', 0, 0.25);
INSERT INTO `items` VALUES ('biscuitbox', 'Caixa de Biscoitos', 10, 1, 'item_standard', 1, 736, 1, '{}', 'Uma caixa com biscoitos variados.', 0, 0.25);
INSERT INTO `items` VALUES ('bisonhorn', 'Chifre de Bisonte', 20, 1, 'item_standard', 1, 112, 1, '{}', 'Um chifre obtido de um bisonte.', 0, 0.25);
INSERT INTO `items` VALUES ('bisons', 'Pele de Bisonte', 20, 1, 'item_standard', 1, 113, 1, '{}', 'Uma pele obtida de um bisonte.', 0, 0.25);
INSERT INTO `items` VALUES ('Bitter_Weed', 'Erva Amarga', 10, 1, 'item_standard', 1, 114, 1, '{}', 'Um tipo de erva com sabor amargo.', 0, 0.25);
INSERT INTO `items` VALUES ('Bitter_Weed_Seed', 'Semente de Erva Amarga', 10, 1, 'item_standard', 1, 115, 1, '{}', 'Uma semente que pode ser plantada para cultivar erva amarga.', 0, 0.25);
INSERT INTO `items` VALUES ('blackberryale', 'Cerveja de Amora Preta', 10, 1, 'item_standard', 1, 116, 1, '{}', 'Uma cerveja feita de amoras pretas.', 0, 0.25);
INSERT INTO `items` VALUES ('Black_Berry', 'Amora Preta', 10, 1, 'item_standard', 1, 117, 1, '{}', 'Uma pequena fruta doce de cor preta.', 0, 0.25);
INSERT INTO `items` VALUES ('Black_Berry_Seed', 'Semente de Amora Preta', 10, 1, 'item_standard', 1, 118, 1, '{}', 'Uma semente que pode ser plantada para cultivar amoras pretas.', 0, 0.25);
INSERT INTO `items` VALUES ('Black_Currant', 'Groselha Preta', 10, 1, 'item_standard', 1, 119, 1, '{}', 'Uma pequena baga roxa escura com sabor ácido.', 0, 0.25);
INSERT INTO `items` VALUES ('Black_Currant_Seed', 'Semente de Groselha Preta', 10, 1, 'item_standard', 1, 120, 1, '{}', 'Uma semente que pode ser plantada para cultivar groselhas pretas.', 0, 0.25);
INSERT INTO `items` VALUES ('blanketbox', 'Baú de Cobertores', 20, 1, 'item_standard', 1, 121, 1, '{}', 'Um baú usado para guardar cobertores.', 0, 0.25);
INSERT INTO `items` VALUES ('blanket_box', 'Baú de Cobertores', 20, 1, 'item_standard', 1, 122, 1, '{}', 'Um baú usado para guardar cobertores.', 0, 0.25);
INSERT INTO `items` VALUES ('Blood_Flower', 'Flor de Sangue', 10, 1, 'item_standard', 1, 123, 1, '{}', 'Um tipo de flor com pétalas vermelhas.', 0, 0.25);
INSERT INTO `items` VALUES ('Blood_Flower_Seed', 'Semente de Flor de Sangue', 10, 1, 'item_standard', 1, 124, 1, '{}', 'Uma semente que pode ser plantada para cultivar flores de sangue.', 0, 0.25);
INSERT INTO `items` VALUES ('blueberry', 'Mirtilo', 10, 1, 'item_standard', 1, 125, 1, '{}', 'Uma pequena fruta doce de cor azulada.', 0, 0.25);
INSERT INTO `items` VALUES ('bluejay_c', 'Gaio-Azul', 20, 1, 'item_standard', 1, 126, 1, '{}', 'Uma ave colorida conhecida como gaio-azul.', 0, 0.25);
INSERT INTO `items` VALUES ('bmdresser', 'Cômoda com Espelho Marrom', 20, 1, 'item_standard', 1, 127, 1, '{}', 'Uma cômoda com um espelho marrom.', 0, 0.25);
INSERT INTO `items` VALUES ('boarmusk', 'Presas de Javali', 20, 1, 'item_standard', 1, 128, 1, '{}', 'Grandes presas obtidas de um javali.', 0, 0.25);
INSERT INTO `items` VALUES ('boars', 'Pele de Javali', 20, 1, 'item_standard', 1, 129, 1, '{}', 'Uma pele obtida de um javali.', 0, 0.25);
INSERT INTO `items` VALUES ('boaskin', 'Pele de Jiboia', 20, 1, 'item_standard', 1, 130, 1, '{}', 'Pele de cobra obtida de uma jiboia.', 0, 0.25);
INSERT INTO `items` VALUES ('boiledegg', 'Ovo Cozido', 10, 1, 'item_standard', 1, 131, 1, '{}', 'Um ovo cozido em água fervente.', 0, 0.25);
INSERT INTO `items` VALUES ('bolts', 'Parafusos', 10, 1, 'item_standard', 1, 737, 1, '{}', 'Parafusos de metal frequentemente usados em construções.', 0, 0.25);
INSERT INTO `items` VALUES ('boobyb', 'Bico de Atobá', 20, 1, 'item_standard', 1, 132, 1, '{}', 'Um bico obtido de um atobá (ave marinha).', 0, 0.25);
INSERT INTO `items` VALUES ('boobyf', 'Pena de Atobá', 20, 1, 'item_standard', 1, 133, 1, '{}', 'Uma pena obtida de um atobá (ave marinha).', 0, 0.25);
INSERT INTO `items` VALUES ('book', 'Livro', 5, 1, 'item_standard', 1, 134, 1, '{}', 'Uma obra escrita ou impressa composta por páginas.', 0, 0.25);
INSERT INTO `items` VALUES ('bountylicns', 'Licença de Caçador de Recompensas', 10, 1, 'item_standard', 1, 135, 1, '{}', 'Uma licença que permite atuar como caçador de recompensas.', 0, 0.25);
INSERT INTO `items` VALUES ('bouquet', 'Buquê', 1, 1, 'item_standard', 1, 136, 1, '{}', 'Um arranjo de flores organizado de forma artística.', 0, 0.25);
INSERT INTO `items` VALUES ('bparrotb', 'Bico de Papagaio', 20, 1, 'item_standard', 1, 137, 1, '{}', 'Um bico obtido de um papagaio.', 0, 0.25);
INSERT INTO `items` VALUES ('bparrotf', 'Pena de Papagaio', 20, 1, 'item_standard', 1, 138, 1, '{}', 'Uma pena obtida de um papagaio.', 0, 0.25);
INSERT INTO `items` VALUES ('brokenpearlnecklace', 'Colar de Pérolas Quebrado', 10, 1, 'item_standard', 1, 738, 1, '{}', 'Um colar de pérolas quebrado.', 0, 0.25);
INSERT INTO `items` VALUES ('buckantler', 'Galhadas de Cervo', 20, 1, 'item_standard', 1, 139, 1, '{}', 'Galhadas obtidas de um cervo.', 0, 0.25);
INSERT INTO `items` VALUES ('bucks', 'Pele de Cervo', 20, 1, 'item_standard', 1, 140, 1, '{}', 'Uma pele obtida de um cervo.', 0, 0.25);
INSERT INTO `items` VALUES ('bullhorn', 'Chifre de Touro', 20, 1, 'item_standard', 1, 141, 1, '{}', 'Um chifre obtido de um touro.', 0, 0.25);
INSERT INTO `items` VALUES ('bulls', 'Pele de Touro', 20, 1, 'item_standard', 1, 142, 1, '{}', 'Uma pele obtida de um touro.', 0, 0.25);
INSERT INTO `items` VALUES ('Bulrush', 'Junco', 10, 1, 'item_standard', 1, 143, 1, '{}', 'Um tipo de planta alta de áreas úmidas.', 0, 0.25);
INSERT INTO `items` VALUES ('Bulrush_Seed', 'Semente de Junco', 10, 1, 'item_standard', 1, 144, 1, '{}', 'Uma semente que pode ser plantada para cultivar juncos.', 0, 0.25);
INSERT INTO `items` VALUES ('bunkbed', 'Beliche', 20, 1, 'item_standard', 1, 145, 1, '{}', 'Uma cama com dois andares, projetada para múltiplos ocupantes.', 0, 0.25);
INSERT INTO `items` VALUES ('Burdock_Root', 'Raiz de Bardana', 10, 1, 'item_standard', 1, 146, 1, '{}', 'A raiz de uma planta de bardana, frequentemente usada para fins medicinais.', 0, 0.25);
INSERT INTO `items` VALUES ('Burdock_Root_Seed', 'Semente de Bardana', 10, 1, 'item_standard', 1, 147, 1, '{}', 'Uma semente que pode ser plantada para cultivar bardana.', 0, 0.25);
INSERT INTO `items` VALUES ('butchertable1', 'Mesa de Açougue Pequena', 20, 1, 'item_standard', 1, 148, 1, '{}', 'Uma mesa pequena usada para abater animais.', 0, 0.25);
INSERT INTO `items` VALUES ('butchertable2', 'Mesa de Açougue Média', 20, 1, 'item_standard', 1, 149, 1, '{}', 'Uma mesa de tamanho médio usada para abater animais.', 0, 0.25);
INSERT INTO `items` VALUES ('butchertable3', 'Mesa de Açougue Grande', 20, 1, 'item_standard', 1, 150, 1, '{}', 'Uma mesa grande usada para abater animais.', 0, 0.25);
INSERT INTO `items` VALUES ('bwdresser', 'Cômoda de Madeira Marrom', 20, 1, 'item_standard', 1, 151, 1, '{}', 'Uma cômoda feita de madeira marrom.', 0, 0.25);
INSERT INTO `items` VALUES ('camera', 'Câmera', 1, 1, 'item_standard', 1, 152, 1, '{}', 'Um dispositivo usado para capturar fotografias.', 0, 0.25);
INSERT INTO `items` VALUES ('campfire', 'Fogueira', 5, 1, 'item_standard', 1, 153, 1, '{}', 'Uma fogueira usada para cozinhar e aquecer durante acampamentos.', 0, 0.25);
INSERT INTO `items` VALUES ('candlea', 'Vela', 20, 1, 'item_standard', 1, 154, 1, '{}', 'Uma vela de cera que fornece luz.', 0, 0.25);
INSERT INTO `items` VALUES ('cane', 'Bengala', 1, 1, 'item_standard', 1, 155, 1, '{}', 'Uma bengala para apoio e estabilidade ao caminhar.', 0, 0.25);
INSERT INTO `items` VALUES ('cardinal_c', 'Cardeal', 20, 1, 'item_standard', 1, 156, 1, '{}', 'Um pássaro pequeno e colorido, conhecido por sua crista distintiva.', 0, 0.25);
INSERT INTO `items` VALUES ('Cardinal_Flower', 'Flor Cardeal', 10, 1, 'item_standard', 1, 157, 1, '{}', 'Uma flor vermelha vibrante, frequentemente encontrada perto de água.', 0, 0.25);
INSERT INTO `items` VALUES ('Cardinal_Flower_Seed', 'Semente de Flor Cardeal', 10, 1, 'item_standard', 1, 158, 1, '{}', 'Uma semente que pode ser plantada para cultivar Flores Cardeais.', 0, 0.25);
INSERT INTO `items` VALUES ('carrots', 'Cenoura', 10, 1, 'item_standard', 1, 159, 1, '{}', 'Um vegetal de raiz laranja comumente usado na culinária.', 0, 0.25);
INSERT INTO `items` VALUES ('cedarwaxwing_c', 'Bico-de-cera', 20, 1, 'item_standard', 1, 160, 1, '{}', 'Um pássaro de médio porte com uma crista distintiva e pontas vermelhas nas asas.', 0, 0.25);
INSERT INTO `items` VALUES ('Chanterelles', 'Cantarelos', 10, 1, 'item_standard', 1, 161, 1, '{}', 'Um tipo de cogumelo comestível com aroma frutado.', 0, 0.25);
INSERT INTO `items` VALUES ('Chanterelles_Seed', 'Semente de Cantarelos', 10, 1, 'item_standard', 1, 162, 1, '{}', 'Uma semente que pode ser plantada para cultivar cogumelos Cantarelos.', 0, 0.25);
INSERT INTO `items` VALUES ('char', 'Char', 10, 1, 'item_standard', 0, 163, 1, '{}', 'Um tipo de peixe comum em lagos e rios frios e profundos.', 0, 0.25);
INSERT INTO `items` VALUES ('cheesecake', 'Cheesecake', 10, 1, 'item_standard', 1, 739, 1, '{}', 'Um delicioso cheesecake.', 0, 0.25);
INSERT INTO `items` VALUES ('chestc', 'Baú C', 20, 1, 'item_standard', 1, 164, 1, '{}', 'Um recipiente de armazenamento usado para guardar itens com segurança.', 0, 0.25);
INSERT INTO `items` VALUES ('chewingtobacco', 'Tabaco de Mascar', 20, 1, 'item_standard', 1, 165, 1, '{}', 'Uma forma de tabaco que é mastigada em vez de fumada.', 0, 0.25);
INSERT INTO `items` VALUES ('chickenf', 'Pena de Galinha', 20, 1, 'item_standard', 1, 166, 1, '{}', 'Uma pena obtida de uma galinha.', 0, 0.25);
INSERT INTO `items` VALUES ('chickenheart', 'Coração de Galinha', 20, 1, 'item_standard', 1, 167, 1, '{}', 'O órgão interno de uma galinha.', 0, 0.25);
INSERT INTO `items` VALUES ('chipmunk_c', 'Tâmias', 20, 1, 'item_standard', 1, 168, 1, '{}', 'Um pequeno roedor listrado conhecido por seus hábitos de escavação.', 0, 0.25);
INSERT INTO `items` VALUES ('chococake', 'Bolo de Chocolate', 10, 1, 'item_standard', 1, 740, 1, '{}', 'Um delicioso bolo de chocolate.', 0, 0.25);
INSERT INTO `items` VALUES ('Choc_Daisy', 'Margarida de Chocolate', 10, 1, 'item_standard', 1, 169, 1, '{}', 'Uma bela margarida de chocolate.', 0, 0.25);
INSERT INTO `items` VALUES ('Choc_Daisy_Seed', 'Semente de Margarida de Chocolate', 10, 1, 'item_standard', 1, 170, 1, '{}', 'Uma semente para cultivar margaridas de chocolate.', 0, 0.25);
INSERT INTO `items` VALUES ('cigar', 'Charuto', 20, 1, 'item_standard', 1, 171, 1, '{}', 'Um charuto fino para relaxar.', 0, 0.25);
INSERT INTO `items` VALUES ('cigarette', 'Cigarro', 20, 1, 'item_standard', 1, 172, 1, '{}', 'Um cigarro para uma rápida tragada.', 0, 0.25);
INSERT INTO `items` VALUES ('cigarettefilter', 'Filtro de Cigarro', 20, 1, 'item_standard', 1, 173, 1, '{}', 'Um filtro para cigarros.', 0, 0.25);
INSERT INTO `items` VALUES ('cinematicket', 'Ingresso', 2, 1, 'item_standard', 0, 174, 1, '{}', 'Um ingresso para um filme ou evento.', 0, 0.25);
INSERT INTO `items` VALUES ('clay', 'Argila', 20, 1, 'item_standard', 1, 175, 1, '{}', 'Um bloco de argila para artesanato.', 0, 0.25);
INSERT INTO `items` VALUES ('cleanser', 'Limpeza', 5, 1, 'item_standard', 1, 176, 1, '{}', 'Um produto de limpeza para vários usos.', 0, 0.25);
INSERT INTO `items` VALUES ('cloth', 'Tecido', 10, 1, 'item_standard', 1, 741, 1, '{}', 'Tecido simples com muitos usos.', 0, 0.25);
INSERT INTO `items` VALUES ('clothbench', 'Banco de Tecido', 20, 1, 'item_standard', 1, 177, 1, '{}', 'Um banco feito de material de tecido.', 0, 0.25);
INSERT INTO `items` VALUES ('clothesline', 'Varal de Roupas', 20, 1, 'item_standard', 1, 178, 1, '{}', 'Um varal para pendurar roupas.', 0, 0.25);
INSERT INTO `items` VALUES ('clothes_line', 'Varal de Roupas', 20, 1, 'item_standard', 1, 179, 1, '{}', 'Um varal para pendurar roupas.', 0, 0.25);
INSERT INTO `items` VALUES ('cloth_bench', 'Banco de Tecido', 20, 1, 'item_standard', 1, 180, 1, '{}', 'Um banco feito de material de tecido.', 0, 0.25);
INSERT INTO `items` VALUES ('coal', 'Carvão', 20, 1, 'item_standard', 1, 181, 1, '{}', 'Um pedaço de carvão para combustível.', 0, 0.25);
INSERT INTO `items` VALUES ('cockc', 'Garras de Galo', 20, 1, 'item_standard', 1, 182, 1, '{}', 'Garras de um galo.', 0, 0.25);
INSERT INTO `items` VALUES ('cockf', 'Pena de Galo', 20, 1, 'item_standard', 1, 183, 1, '{}', 'Penas de um galo.', 0, 0.25);
INSERT INTO `items` VALUES ('cocoa', 'Cacau', 20, 1, 'item_standard', 1, 184, 1, '{}', 'Grãos de cacau para fazer chocolate.', 0, 0.25);
INSERT INTO `items` VALUES ('cocoaseeds', 'Sementes de Cacau', 10, 1, 'item_standard', 1, 185, 1, '{}', 'Sementes para cultivar pés de cacau.', 0, 0.25);
INSERT INTO `items` VALUES ('coffeebeans', 'Grãos de Café', 10, 1, 'item_standard', 1, 742, 1, '{}', 'Grãos de café para fazer aquela bela bebida.', 0, 0.25);
INSERT INTO `items` VALUES ('coffeefilter', 'Filtro de Café', 10, 1, 'item_standard', 1, 743, 1, '{}', 'Um simples filtro de café.', 0, 0.25);
INSERT INTO `items` VALUES ('coffindecor', 'Decoração de Caixão', 20, 1, 'item_standard', 1, 186, 1, '{}', 'Decorações para um caixão.', 0, 0.25);
INSERT INTO `items` VALUES ('collector_fossil_bivalve', 'Fóssil de Bivalve', 10, 1, 'item_standard', 1, 744, 1, '{}', 'Um molusco fossilizado comum, bastante desgastado.', 0, 0.25);
INSERT INTO `items` VALUES ('collector_fossil_brachiopod', 'Fóssil de Braquiópode', 10, 1, 'item_standard', 1, 745, 1, '{}', 'Um fóssil comum de braquiópode com algumas lascas e arranhões.', 0, 0.25);
INSERT INTO `items` VALUES ('collector_fossil_brow_horn', 'Fóssil de Chifre Frontal', 10, 1, 'item_standard', 1, 746, 1, '{}', 'Um raro fóssil de chifre frontal, acredita-se pertencer a um Triceratops.', 0, 0.25);
INSERT INTO `items` VALUES ('collector_fossil_cephalopod', 'Fóssil de Cefalópode', 10, 1, 'item_standard', 1, 747, 1, '{}', 'Um fóssil comum de cefalópode. Levemente danificado e frágil.', 0, 0.25);
INSERT INTO `items` VALUES ('collector_fossil_coral', 'Fóssil de Coral Agatizado', 10, 1, 'item_standard', 1, 748, 1, '{}', 'Um pedaço comum de coral agatizado, desgastado pelo tempo, mas ainda impressionante.', 0, 0.25);
INSERT INTO `items` VALUES ('collector_fossil_neo', 'Fóssil de Neospirifer', 10, 1, 'item_standard', 1, 749, 1, '{}', 'Um fóssil comum de Neospirifer, com milhões de anos. Em boas condições.', 0, 0.25);
INSERT INTO `items` VALUES ('collector_fossil_pet_wood', 'Fóssil de Madeira Petrificada Comum', 10, 1, 'item_standard', 1, 750, 1, '{}', 'Um pedaço comum de madeira transformada em pedra ao longo dos anos.', 0, 0.25);
INSERT INTO `items` VALUES ('collector_fossil_pet_wood_rainbow', 'Fóssil de Madeira Petrificada Arco-Íris', 10, 1, 'item_standard', 1, 751, 1, '{}', 'Um pedaço incomum de madeira petrificada com cristais multicoloridos.', 0, 0.25);
INSERT INTO `items` VALUES ('collector_fossil_pet_wood_yellow_cat', 'Fóssil de Madeira Petrificada Gato Amarelo', 10, 1, 'item_standard', 1, 752, 1, '{}', 'Um pedaço incomum de madeira petrificada com cores vermelhas e amarelas brilhantes.', 0, 0.25);
INSERT INTO `items` VALUES ('collector_fossil_sea_lily', 'Fóssil de Lírio-do-Mar', 10, 1, 'item_standard', 1, 753, 1, '{}', 'Um fóssil incomum de crinoide, um animal marinho com milhões de anos.', 0, 0.25);
INSERT INTO `items` VALUES ('collector_fossil_sea_scorpion', 'Fóssil de Escorpião-do-Mar', 10, 1, 'item_standard', 1, 754, 1, '{}', 'Um fóssil incomum de euriptérido em boas condições.', 0, 0.25);
INSERT INTO `items` VALUES ('collector_fossil_stone', 'Fóssil de Pedra Petoskey', 10, 1, 'item_standard', 1, 755, 1, '{}', 'Uma rocha comum feita de coral fossilizado. Não polida.', 0, 0.25);
INSERT INTO `items` VALUES ('collector_fossil_tail_spike', 'Fóssil de Espinho Caudal', 10, 1, 'item_standard', 1, 756, 1, '{}', 'Um raro fóssil de espinho caudal, pensado pertencer a um Estegossauro.', 0, 0.25);
INSERT INTO `items` VALUES ('collector_fossil_toe_claw', 'Fóssil de Garra em Foice', 10, 1, 'item_standard', 1, 757, 1, '{}', 'Uma rara garra fossilizada. Ainda afiada, pertencia a um gênero de Dromaeosauridae.', 0, 0.25);
INSERT INTO `items` VALUES ('collector_fossil_tooth_mega', 'Fóssil de Dente Superior', 10, 1, 'item_standard', 1, 758, 1, '{}', 'Um raro fóssil de dente de um Megalodon.', 0, 0.25);
INSERT INTO `items` VALUES ('collector_fossil_tooth_serrated', 'Fóssil de Dente Serrilhado', 10, 1, 'item_standard', 1, 759, 1, '{}', 'Um dente fossilizado raro e irregular, pertencente a um Alossauro.', 0, 0.25);
INSERT INTO `items` VALUES ('collector_fossil_tooth_trex', 'Fóssil de Dente Frontal', 10, 1, 'item_standard', 1, 760, 1, '{}', 'Um raro fóssil de dente frontal, talvez pertencente ao recentemente descoberto Manospondylus Gigas. Altamente valorizado.', 0, 0.25);
INSERT INTO `items` VALUES ('collector_fossil_trilobite_crypto', 'Fóssil de Trilobita Cryptolithus', 10, 1, 'item_standard', 1, 761, 1, '{}', 'Um pequeno fóssil incomum de trilobita. Em boas condições.', 0, 0.25);
INSERT INTO `items` VALUES ('collector_fossil_trilobite_iso', 'Fóssil de Trilobita Isotelus', 10, 1, 'item_standard', 1, 762, 1, '{}', 'Um fóssil incomum de um trilobita enorme. Totalmente intacto.', 0, 0.25);
INSERT INTO `items` VALUES ('collector_fossil_tully_monster', 'Fóssil de Monstro de Tully', 10, 1, 'item_standard', 1, 763, 1, '{}', 'Um fóssil incomum de Tullimonstrum, bem preservado.', 0, 0.25);
INSERT INTO `items` VALUES ('condenser', 'Condensador', 5, 1, 'item_standard', 1, 187, 1, '{}', 'Um dispositivo usado para condensar substâncias.', 0, 0.25);
INSERT INTO `items` VALUES ('condorb', 'Bico de Condor', 20, 1, 'item_standard', 1, 188, 1, '{}', 'Um bico de um condor.', 0, 0.25);
INSERT INTO `items` VALUES ('condorf', 'Pena de Condor', 20, 1, 'item_standard', 1, 189, 1, '{}', 'Uma bela pena de um condor.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_blueberrypie', 'Torta de Mirtilo', 10, 1, 'item_standard', 1, 764, 1, '{}', 'Uma deliciosa torta feita com mirtilos.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_bluegil', 'Bluegil Seco', 10, 1, 'item_standard', 1, 190, 1, '{}', 'Um peixe Bluegil seco.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_breakfast', 'Café da Manhã', 5, 1, 'item_standard', 1, 191, 1, '{}', 'Uma refeição matinal reforçada.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_caramel', 'Caramelo', 5, 1, 'item_standard', 1, 192, 1, '{}', 'Caramelo doce e pegajoso.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_chickenpie', 'Torta de Frango', 10, 1, 'item_standard', 1, 765, 1, '{}', 'Uma deliciosa torta feita com frango.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_chocolate', 'Barra de Chocolate', 10, 1, 'item_standard', 1, 193, 1, '{}', 'Uma deliciosa barra de chocolate.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_chocolatecake', 'Bolo de Chocolate', 10, 1, 'item_standard', 1, 766, 1, '{}', 'Um bolo de chocolate saboroso.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_chocolatecoffee', 'Café com Chocolate', 10, 1, 'item_standard', 1, 767, 1, '{}', 'Uma bebida de café com sabor de chocolate.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_coffee', 'Café', 5, 1, 'item_standard', 1, 194, 1, '{}', 'Uma xícara de café quente.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_coffeecake', 'Bolo de Café', 10, 1, 'item_standard', 1, 768, 1, '{}', 'Um delicioso bolo de café.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_crumbcake', 'Bolo Farofa', 10, 1, 'item_standard', 1, 769, 1, '{}', 'Um delicioso bolo com farofa crocante.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_cupcake', 'Cupcake', 10, 1, 'item_standard', 1, 770, 1, '{}', 'Um delicioso cupcake.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_donut', 'Rosquinha', 10, 1, 'item_standard', 1, 771, 1, '{}', 'Uma rosquinha saborosa.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_fruitsalad', 'Salada de Frutas', 5, 1, 'item_standard', 1, 195, 1, '{}', 'Uma salada de frutas refrescante.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_game', 'Carne de Caça Seca', 10, 1, 'item_standard', 1, 196, 1, '{}', 'Carne de caça seca e temperada.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_grapejelly', 'Geléia de Uva', 10, 1, 'item_standard', 1, 772, 1, '{}', 'Geléia com sabor de uva.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_haycube', 'Bloco de Feno', 10, 1, 'item_standard', 1, 197, 1, '{}', 'Um bloco compacto de feno.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_herb_chanterelles', 'Cantarelos', 10, 1, 'item_standard', 1, 198, 1, '{}', 'Um maço de cogumelos Cantarelos.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_herb_evergreen_huckleberry', 'Mirtilo Silvestre', 10, 1, 'item_standard', 1, 199, 1, '{}', 'Mirtilos silvestres suculentos.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_herb_oregano', 'Orégano', 10, 1, 'item_standard', 1, 200, 1, '{}', 'Folhas de orégano aromáticas.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_herb_vanilla_flower', 'Flor de Baunilha', 10, 1, 'item_standard', 1, 201, 1, '{}', 'Uma delicada flor de baunilha.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_herb_wintergreen_berry', 'Fruta de Wintergreen', 10, 1, 'item_standard', 1, 202, 1, '{}', 'Frutos ácidos e refrescantes de Wintergreen.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_horsepeppermints', 'Bastão de Hortelã', 10, 1, 'item_standard', 1, 773, 1, '{}', 'Bastão de doce com sabor de hortelã.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_kidneybeans_can', 'Feijão Vermelho', 5, 1, 'item_standard', 1, 203, 1, '{}', 'Feijão vermelho enlatado.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_lemoncake', 'Bolo de Limão', 10, 1, 'item_standard', 1, 774, 1, '{}', 'Um delicioso bolo de limão.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_lemondrops', 'Bala de Limão', 10, 1, 'item_standard', 1, 775, 1, '{}', 'Bala com sabor de limão.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_lock_breaker', 'Arrombador', 10, 1, 'item_standard', 1, 204, 1, '{}', 'Uma ferramenta para arrombar fechaduras.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_meat_greavy', 'Ensopado de Carne', 12, 1, 'item_standard', 1, 205, 1, '{}', 'Um ensopado de carne encorpado.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_medicine', 'Remédio', 10, 1, 'item_standard', 1, 206, 1, '{}', 'Tratamento medicinal.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_peach', 'Pêssego', 5, 1, 'item_standard', 1, 207, 1, '{}', 'Pêssego suculento e maduro.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_peachcobbler', 'Crumble de Pêssego', 10, 1, 'item_standard', 1, 776, 1, '{}', 'Um crumble de pêssego saboroso.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_peachjelly', 'Geléia de Pêssego', 10, 1, 'item_standard', 1, 777, 1, '{}', 'Geléia com sabor de pêssego.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_pear', 'Pera', 10, 1, 'item_standard', 1, 208, 1, '{}', 'Uma pera doce e suculenta.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_peppermint', 'Hortelã', 10, 1, 'item_standard', 1, 778, 1, '{}', 'Bala com sabor de hortelã.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_poundcake', 'Bolo Pound', 10, 1, 'item_standard', 1, 779, 1, '{}', 'Um delicioso bolo pound.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_pretzel', 'Pretzel', 10, 1, 'item_standard', 1, 780, 1, '{}', 'Um pretzel saboroso com sal.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_raspberryjelly', 'Geléia de Framboesa', 10, 1, 'item_standard', 1, 781, 1, '{}', 'Geléia com sabor de framboesa.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_raspberrywater', 'Água com Frutas', 10, 1, 'item_standard', 1, 209, 1, '{}', 'Água refrescante infundida com frutas.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_salmon', 'Salmão Seco', 10, 1, 'item_standard', 1, 210, 1, '{}', 'Salmão seco e preservado.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_salmon_can', 'Lata de Salmão', 10, 1, 'item_standard', 1, 211, 1, '{}', 'Salmão enlatado.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_spongecake', 'Bolo de Esponja', 10, 1, 'item_standard', 1, 782, 1, '{}', 'Um bolo macio e delicioso.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_steakpie', 'Torta de Bife', 10, 1, 'item_standard', 1, 783, 1, '{}', 'Uma deliciosa torta feita com carne bovina.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_trout', 'Truta Cozida', 10, 1, 'item_standard', 1, 212, 1, '{}', 'Uma truta cozida e temperada.', 0, 0.25);
INSERT INTO `items` VALUES ('consumable_veggies', 'Legumes Comestíveis', 5, 1, 'item_standard', 1, 213, 1, '{}', 'Uma mistura de vários legumes comestíveis.', 0, 0.25);
INSERT INTO `items` VALUES ('cookedbluegil', 'Bluegil Cozido com Legumes', 5, 1, 'item_standard', 1, 214, 1, '{}', 'Um peixe Bluegil cozido servido com legumes.', 0, 0.25);
INSERT INTO `items` VALUES ('copper', 'Cobre', 30, 1, 'item_standard', 1, 215, 1, '{}', 'Um pedaço de cobre.', 0, 0.25);
INSERT INTO `items` VALUES ('cordbow', 'Corda para Arco', 10, 1, 'item_standard', 1, 784, 1, '{}', 'Corda usada para fazer arcos.', 0, 0.25);
INSERT INTO `items` VALUES ('corn', 'Milho', 10, 1, 'item_standard', 1, 216, 1, '{}', 'Milho fresco e suculento.', 0, 0.25);
INSERT INTO `items` VALUES ('cornseed', 'Semente de Milho', 10, 1, 'item_standard', 1, 217, 1, '{}', 'Sementes para cultivar milho.', 0, 0.25);
INSERT INTO `items` VALUES ('cougarf', 'Dente de Onça', 20, 1, 'item_standard', 1, 218, 1, '{}', 'Um dente afiado de uma onça.', 0, 0.25);
INSERT INTO `items` VALUES ('cougars', 'Pele de Onça', 20, 1, 'item_standard', 1, 219, 1, '{}', 'A pele grossa e durável de uma onça.', 0, 0.25);
INSERT INTO `items` VALUES ('cougartaxi', 'Taxidermia de Onça', 20, 1, 'item_standard', 1, 220, 1, '{}', 'Um animal empalhado de uma onça.', 0, 0.25);
INSERT INTO `items` VALUES ('cougar_taxidermy', 'Taxidermia de Onça', 20, 1, 'item_standard', 1, 221, 1, '{}', 'Um animal empalhado de uma onça.', 0, 0.25);
INSERT INTO `items` VALUES ('cowh', 'Chifre de Vaca', 20, 1, 'item_standard', 1, 222, 1, '{}', 'Um chifre longo e curvado de uma vaca.', 0, 0.25);
INSERT INTO `items` VALUES ('cows', 'Pele de Vaca', 20, 1, 'item_standard', 1, 223, 1, '{}', 'A pele macia e peluda de uma vaca.', 0, 0.25);
INSERT INTO `items` VALUES ('coyotef', 'Dente de Coiote', 20, 1, 'item_standard', 1, 224, 1, '{}', 'Um dente afiado de um coiote.', 0, 0.25);
INSERT INTO `items` VALUES ('coyotepelt', 'Pele de Coiote', 20, 1, 'item_standard', 1, 225, 1, '{}', 'A pele de um coiote.', 0, 0.25);
INSERT INTO `items` VALUES ('coyotes', 'Pele de Coiote', 20, 1, 'item_standard', 1, 226, 1, '{}', 'A pele resistente e desgastada de um coiote.', 0, 0.25);
INSERT INTO `items` VALUES ('coyotetaxi', 'Taxidermia de Coiote', 20, 1, 'item_standard', 1, 227, 1, '{}', 'Um animal empalhado de um coiote.', 0, 0.25);
INSERT INTO `items` VALUES ('coyote_pelt', 'Pele de Coiote', 20, 1, 'item_standard', 1, 228, 1, '{}', 'A pele de um coiote.', 0, 0.25);
INSERT INTO `items` VALUES ('coyote_taxidermy', 'Taxidermia de Coiote', 20, 1, 'item_standard', 1, 229, 1, '{}', 'Um animal empalhado de um coiote.', 0, 0.25);
INSERT INTO `items` VALUES ('crabbutter', 'Manteiga de Caranguejo', 10, 1, 'item_standard', 1, 785, 1, '{}', 'Manteiga feita de caranguejo. Deliciosa em torradas.', 0, 0.25);
INSERT INTO `items` VALUES ('crablegs', 'Pernas de Caranguejo', 10, 1, 'item_standard', 1, 786, 1, '{}', 'Pernas de um caranguejo.', 0, 0.25);
INSERT INTO `items` VALUES ('crab_c', 'Caranguejo', 20, 1, 'item_standard', 1, 230, 1, '{}', 'Um caranguejo com casca dura.', 0, 0.25);
INSERT INTO `items` VALUES ('craftingfire', 'Fogo de Artesanato', 20, 1, 'item_standard', 1, 231, 1, '{}', 'Fogo usado para artesanato.', 0, 0.25);
INSERT INTO `items` VALUES ('crafting_fire', 'Fogo de Artesanato', 20, 1, 'item_standard', 1, 232, 1, '{}', 'Fogo usado para artesanato.', 0, 0.25);
INSERT INTO `items` VALUES ('crawfish_c', 'Lagostim', 20, 1, 'item_standard', 1, 233, 1, '{}', 'Um pequeno crustáceo de água doce.', 0, 0.25);
INSERT INTO `items` VALUES ('Creeking_Thyme', 'Tomilho Rasteiro', 10, 1, 'item_standard', 1, 234, 1, '{}', 'Uma erva aromática com pequenas flores roxas.', 0, 0.25);
INSERT INTO `items` VALUES ('Creeking_Thyme_Seed', 'Semente de Tomilho Rasteiro', 10, 1, 'item_standard', 1, 235, 1, '{}', 'Sementes para cultivar tomilho rasteiro.', 0, 0.25);
INSERT INTO `items` VALUES ('Creekplum', 'Ameixa de Ribeira', 10, 1, 'item_standard', 1, 236, 1, '{}', 'Uma pequena e suculenta ameixa de ribeira.', 0, 0.25);
INSERT INTO `items` VALUES ('Creekplum_Seed', 'Semente de Ameixa de Ribeira', 10, 1, 'item_standard', 1, 237, 1, '{}', 'Sementes para cultivar ameixas de ribeira.', 0, 0.25);
INSERT INTO `items` VALUES ('Crows_Garlic', 'Alho de Corvo', 10, 1, 'item_standard', 1, 238, 1, '{}', 'Um alho pungente com bulbos negros.', 0, 0.25);
INSERT INTO `items` VALUES ('Crows_Garlic_Seed', 'Semente de Alho de Corvo', 10, 1, 'item_standard', 1, 239, 1, '{}', 'Sementes para cultivar alho de corvo.', 0, 0.25);
INSERT INTO `items` VALUES ('crow_c', 'Corvo', 20, 1, 'item_standard', 1, 240, 1, '{}', 'Uma ave de penas negras com bico afiado.', 0, 0.25);
INSERT INTO `items` VALUES ('darub', 'Bico de Grou', 20, 1, 'item_standard', 1, 241, 1, '{}', 'Um bico longo e esguio de um grou.', 0, 0.25);
INSERT INTO `items` VALUES ('daruf', 'Pena de Grou', 20, 1, 'item_standard', 1, 242, 1, '{}', 'Uma bela pena de um grou.', 0, 0.25);
INSERT INTO `items` VALUES ('dbcandle', 'Vela Dupla', 20, 1, 'item_standard', 1, 243, 1, '{}', 'Uma vela de dois pavios.', 0, 0.25);
INSERT INTO `items` VALUES ('decortent1', 'Conjunto de Barraca Decorativa 1', 20, 1, 'item_standard', 1, 244, 1, '{}', 'Um conjunto de barraca decorativa com padrões únicos.', 0, 0.25);
INSERT INTO `items` VALUES ('decortent2', 'Conjunto de Barraca Decorativa 2', 20, 1, 'item_standard', 1, 245, 1, '{}', 'Um conjunto de barraca decorativa com padrões únicos.', 0, 0.25);
INSERT INTO `items` VALUES ('decortent3', 'Conjunto de Barraca Decorativa 3', 20, 1, 'item_standard', 1, 246, 1, '{}', 'Um conjunto de barraca decorativa com padrões únicos.', 0, 0.25);
INSERT INTO `items` VALUES ('deerheart', 'Coração de Veado', 20, 1, 'item_standard', 1, 247, 1, '{}', 'O coração de um veado.', 0, 0.25);
INSERT INTO `items` VALUES ('deerpelt', 'Pele de Veado', 20, 1, 'item_standard', 1, 248, 1, '{}', 'A pele macia e quente de um veado.', 0, 0.25);
INSERT INTO `items` VALUES ('deerskin', 'Couro de Veado', 20, 1, 'item_standard', 1, 249, 1, '{}', 'O couro de um veado.', 0, 0.25);
INSERT INTO `items` VALUES ('deertaxi', 'Taxidermia de Veado', 20, 1, 'item_standard', 1, 250, 1, '{}', 'Um veado empalhado.', 0, 0.25);
INSERT INTO `items` VALUES ('deer_pelt', 'Pele de Veado', 20, 1, 'item_standard', 1, 251, 1, '{}', 'A pele macia e quente de um veado.', 0, 0.25);
INSERT INTO `items` VALUES ('deer_taxidermy', 'Taxidermia de Veado', 20, 1, 'item_standard', 1, 252, 1, '{}', 'Um veado empalhado.', 0, 0.25);
INSERT INTO `items` VALUES ('Desert_Sage', 'Sálvia do Deserto', 10, 1, 'item_standard', 1, 253, 1, '{}', 'Um maço de Sálvia do Deserto usado para artesanato e fins medicinais.', 0, 0.25);
INSERT INTO `items` VALUES ('Desert_Sage_Seed', 'Semente de Sálvia do Deserto', 10, 1, 'item_standard', 1, 254, 1, '{}', 'Semente que pode ser plantada para cultivar Sálvia do Deserto.', 0, 0.25);
INSERT INTO `items` VALUES ('diamond', 'Diamante', 20, 1, 'item_standard', 1, 255, 1, '{}', 'Uma gema preciosa conhecida por seu brilho e valor.', 0, 0.25);
INSERT INTO `items` VALUES ('dleguans', 'Pele de Iguana do Deserto', 20, 1, 'item_standard', 1, 256, 1, '{}', 'A pele de uma Iguana do Deserto, usada para artesanato.', 0, 0.25);
INSERT INTO `items` VALUES ('dreamcatcher', 'Peneira de Sonhos', 20, 1, 'item_standard', 1, 257, 1, '{}', 'Um objeto tradicional indígena que filtra pesadelos e permite apenas bons sonhos.', 0, 0.25);
INSERT INTO `items` VALUES ('Drink_For_Dog', 'Água para Cães', 10, 1, 'item_standard', 1, 258, 1, '{}', 'Uma bebida refrescante feita especialmente para pets.', 0, 0.25);
INSERT INTO `items` VALUES ('duckfat', 'Gordura de Pato', 20, 1, 'item_standard', 1, 259, 1, '{}', 'Gordura renderizada de pato, usada na culinária.', 0, 0.25);
INSERT INTO `items` VALUES ('Duck_Egg', 'Ovo de Pato', 10, 1, 'item_standard', 1, 260, 1, '{}', 'Ovo de pato usado em preparações culinárias.', 0, 0.25);
INSERT INTO `items` VALUES ('dynamite', 'Dinamite de Tubo', 30, 1, 'item_standard', 1, 261, 1, '{}', 'Dispositivo explosivo em formato tubular, usado em mineração e demolições.', 0, 0.25);
INSERT INTO `items` VALUES ('eaglef', 'Pena de Águia', 20, 1, 'item_standard', 1, 262, 1, '{}', 'Pena obtida de uma águia, usada para decoração.', 0, 0.25);
INSERT INTO `items` VALUES ('eaglet', 'Garras de Águia', 20, 1, 'item_standard', 1, 263, 1, '{}', 'Garras afiadas de águia, usadas como troféu.', 0, 0.25);
INSERT INTO `items` VALUES ('egg', 'Ovo', 20, 1, 'item_standard', 1, 264, 1, '{}', 'Ovo contendo embrião e nutrientes para desenvolvimento.', 0, 0.25);
INSERT INTO `items` VALUES ('eggs', 'Ovos', 50, 1, 'item_standard', 1, 265, 1, '{}', 'Ovos de diversos animais, usados na culinária.', 0, 0.25);
INSERT INTO `items` VALUES ('egretb', 'Bico de Garça-Branca', 20, 1, 'item_standard', 1, 266, 1, '{}', 'Bico de uma Garça-Branca, usado em artesanato.', 0, 0.25);
INSERT INTO `items` VALUES ('egretf', 'Pena de Garça-Branca', 20, 1, 'item_standard', 1, 267, 1, '{}', 'Pena obtida de uma Garça-Branca, usada para decoração.', 0, 0.25);
INSERT INTO `items` VALUES ('elkantler', 'Galhada de Alce', 20, 1, 'item_standard', 1, 268, 1, '{}', 'Grandes chifres ramificados de um alce macho.', 0, 0.25);
INSERT INTO `items` VALUES ('elks', 'Pele de Alce', 20, 1, 'item_standard', 1, 269, 1, '{}', 'Pele de alta qualidade obtida de um alce.', 0, 0.25);
INSERT INTO `items` VALUES ('emerald', 'Esmeralda', 20, 1, 'item_standard', 1, 270, 1, '{}', 'Gema verde preciosa de aparência brilhante.', 0, 0.25);
INSERT INTO `items` VALUES ('empty_bottle', 'Garrafa Vazia', 20, 1, 'item_standard', 1, 271, 1, '{}', 'Garrafa vazia que pode ser reutilizada.', 0, 0.25);
INSERT INTO `items` VALUES ('English_Mace', 'Macericão', 10, 1, 'item_standard', 1, 272, 1, '{}', 'Especiaria usada na culinária e medicina herbal.', 0, 0.25);
INSERT INTO `items` VALUES ('English_Mace_Seed', 'Semente de Macericão', 10, 1, 'item_standard', 1, 273, 1, '{}', 'Sementes para cultivar Macericão.', 0, 0.25);
INSERT INTO `items` VALUES ('Evergreen_Huckleberry', 'Mirtilo Silvestre', 10, 1, 'item_standard', 1, 274, 1, '{}', 'Pequena baga roxa de sabor doce e ácido.', 0, 0.25);
INSERT INTO `items` VALUES ('Evergreen_Huckleberry_Seed', 'Semente de Mirtilo Silvestre', 10, 1, 'item_standard', 1, 275, 1, '{}', 'Sementes para cultivar arbustos de Mirtilo Silvestre.', 0, 0.25);
INSERT INTO `items` VALUES ('fan', 'Leque', 5, 1, 'item_standard', 1, 276, 1, '{}', 'Objeto portátil com lâminas para criar brisa.', 0, 0.25);
INSERT INTO `items` VALUES ('fancydouble', 'Arma Dupla Elegante', 20, 1, 'item_standard', 1, 277, 1, '{}', 'Arma de cano duplo estilosa e bem trabalhada.', 0, 0.25);
INSERT INTO `items` VALUES ('Fat', 'Gordura Animal', 10, 1, 'item_standard', 1, 278, 1, '{}', 'Gordura renderizada de animais, usada na culinária.', 0, 0.25);
INSERT INTO `items` VALUES ('Feather', 'Pena', 20, 1, 'item_standard', 1, 279, 1, '{}', 'Pena leve e delicada, usada para decoração.', 0, 0.25);
INSERT INTO `items` VALUES ('Feed_For_Dog', 'Ração para Cães', 10, 1, 'item_standard', 1, 280, 1, '{}', 'Alimento nutritivo formulado para cães.', 0, 0.25);
INSERT INTO `items` VALUES ('fertilizer', 'Fertilizante', 10, 1, 'item_standard', 1, 281, 1, '{}', 'Substância que enriquece o solo para plantio.', 0, 0.25);
INSERT INTO `items` VALUES ('fertilizerbless', 'Fertilizante Abençoado', 10, 1, 'item_standard', 1, 282, 1, '{}', 'Fertilizante sagrado que aumenta a colheita.', 0, 0.25);
INSERT INTO `items` VALUES ('fertilizeregg', 'Fertilizante com Ovos', 10, 1, 'item_standard', 1, 283, 1, '{}', 'Fertilizante enriquecido com nutrientes de ovos.', 0, 0.25);
INSERT INTO `items` VALUES ('fertilizerpro', 'Fertilizante com Vegetais', 10, 1, 'item_standard', 1, 284, 1, '{}', 'Fertilizante com matéria orgânica de vegetais frescos.', 0, 0.25);
INSERT INTO `items` VALUES ('fertilizerpulpsap', 'Fertilizante com Polpa/Seiva', 10, 1, 'item_standard', 1, 285, 1, '{}', 'Fertilizante enriquecido com polpa ou seiva natural.', 0, 0.25);
INSERT INTO `items` VALUES ('fertilizersn', 'Fertilizante com Cobra', 10, 1, 'item_standard', 1, 286, 1, '{}', 'Fertilizante com nutrientes extraídos de cobras.', 0, 0.25);
INSERT INTO `items` VALUES ('fertilizersq', 'Fertilizante com Esquilo', 10, 1, 'item_standard', 1, 287, 1, '{}', 'Fertilizante enriquecido com nutrientes derivados de esquilos, fornecendo elementos essenciais para plantas.', 0, 0.25);
INSERT INTO `items` VALUES ('fertilizersw', 'Fertilizante com Madeira Macia', 10, 1, 'item_standard', 1, 288, 1, '{}', 'Fertilizante misturado com partículas de madeira macia, enriquecendo o solo com matéria orgânica.', 0, 0.25);
INSERT INTO `items` VALUES ('fertilizersyn', 'Fertilizante Profano', 10, 1, 'item_standard', 1, 289, 1, '{}', 'Fertilizante proibido feito com ingredientes místicos, conhecido por acelerar o crescimento de plantas.', 0, 0.25);
INSERT INTO `items` VALUES ('fertilizerwoj', 'Fertilizante com Wojape', 10, 1, 'item_standard', 1, 290, 1, '{}', 'Fertilizante com essência de Wojape, erva rara que estimula o crescimento vegetal.', 0, 0.25);
INSERT INTO `items` VALUES ('fibers', 'Fibras', 20, 1, 'item_standard', 0, 291, 1, '{}', 'Fios finos extraídos de plantas ou animais, usados em artesanato.', 0, 0.25);
INSERT INTO `items` VALUES ('fish', 'Peixe', 50, 1, 'item_standard', 1, 292, 1, '{}', 'Criatura aquática com escamas, capturada para alimentação.', 0, 0.25);
INSERT INTO `items` VALUES ('fishbait', 'Isca para Peixe', 10, 1, 'item_standard', 1, 293, 1, '{}', 'Substância usada para atrair peixes durante a pesca.', 0, 0.25);
INSERT INTO `items` VALUES ('fishchips', 'Peixe com Fritas', 10, 1, 'item_standard', 1, 294, 1, '{}', 'Prato clássico de filé de peixe frito com batatas.', 0, 0.25);
INSERT INTO `items` VALUES ('fishmeat', 'Carne de Peixe Grande', 20, 1, 'item_standard', 1, 295, 1, '{}', 'Carne de peixes de grande porte, de textura macia.', 0, 0.25);
INSERT INTO `items` VALUES ('flag', 'Bandeira de Acampamento', 10, 1, 'item_standard', 1, 296, 1, '{}', 'Bandeira colorida para marcar acampamentos.', 0, 0.25);
INSERT INTO `items` VALUES ('flour', 'Farinha', 10, 1, 'item_standard', 1, 787, 1, '{}', 'Trigo moído para culinária.', 0, 0.25);
INSERT INTO `items` VALUES ('floursack', 'Saco de Farinha', 10, 1, 'item_standard', 1, 788, 1, '{}', 'Saco contendo farinha.', 0, 0.25);
INSERT INTO `items` VALUES ('flowerboxes', 'Vasos de Flores', 20, 1, 'item_standard', 1, 297, 1, '{}', 'Recipientes para exibir flores decorativas.', 0, 0.25);
INSERT INTO `items` VALUES ('foodbarrel', 'Barril de Comida', 20, 1, 'item_standard', 1, 298, 1, '{}', 'Barril resistente para armazenar alimentos.', 0, 0.25);
INSERT INTO `items` VALUES ('food_barrel', 'Barril de Comida', 20, 1, 'item_standard', 1, 299, 1, '{}', 'Barril grande para transporte de mantimentos.', 0, 0.25);
INSERT INTO `items` VALUES ('foxskin', 'Pele de Raposa', 20, 1, 'item_standard', 1, 300, 1, '{}', 'Pele obtida de uma raposa.', 0, 0.25);
INSERT INTO `items` VALUES ('foxt', 'Dente de Raposa', 20, 1, 'item_standard', 1, 301, 1, '{}', 'Dente extraído de uma raposa.', 0, 0.25);
INSERT INTO `items` VALUES ('friedtater', 'Batata Frita', 10, 1, 'item_standard', 1, 302, 1, '{}', 'Batatas cortadas e fritas crocantes.', 0, 0.25);
INSERT INTO `items` VALUES ('frogbull2_c', 'Sapo Touro Venenoso', 20, 1, 'item_standard', 1, 303, 1, '{}', 'Variante tóxica do sapo touro.', 0, 0.25);
INSERT INTO `items` VALUES ('frogbull_c', 'Sapo Touro', 20, 1, 'item_standard', 1, 304, 1, '{}', 'Criatura encontrada próximo a corpos de água.', 0, 0.25);
INSERT INTO `items` VALUES ('fsnakes', 'Pele de Cascavel', 20, 1, 'item_standard', 1, 305, 1, '{}', 'Pele de uma cascavel-de-cauda-negra.', 0, 0.25);
INSERT INTO `items` VALUES ('game', 'Carne de Caça', 20, 1, 'item_standard', 1, 306, 1, '{}', 'Carne fresca obtida da caça.', 0, 0.25);
INSERT INTO `items` VALUES ('Gamey_Meat', 'Carne de Caça Aromática', 10, 1, 'item_standard', 1, 307, 1, '{}', 'Carne com sabor característico de animais selvagens.', 0, 0.25);
INSERT INTO `items` VALUES ('Gator_Egg_3', 'Ovo de Jacaré Estágio 3', 10, 1, 'item_standard', 1, 308, 1, '{}', 'Terceira fase de desenvolvimento do ovo de jacaré.', 0, 0.25);
INSERT INTO `items` VALUES ('Gator_Egg_4', 'Ovo de Jacaré Estágio 4', 10, 1, 'item_standard', 1, 309, 1, '{}', 'Quarta fase de desenvolvimento do ovo de jacaré.', 0, 0.25);
INSERT INTO `items` VALUES ('Gator_Egg_5', 'Ovo de Jacaré Estágio Final', 10, 1, 'item_standard', 1, 310, 1, '{}', 'Estágio final de desenvolvimento do ovo de jacaré.', 0, 0.25);
INSERT INTO `items` VALUES ('gbarrelx', 'Cano de Arma', 20, 1, 'item_standard', 1, 311, 1, '{}', 'Componente para fabricação de armas de fogo.', 0, 0.25);
INSERT INTO `items` VALUES ('gbears', 'Pele de Urso Cinzento', 20, 1, 'item_standard', 1, 312, 1, '{}', 'Pele obtida de um urso cinzento.', 0, 0.25);
INSERT INTO `items` VALUES ('ginsengtea', 'Chá de Ginseng', 10, 1, 'item_standard', 1, 313, 1, '{}', 'Chá calmante feito com raízes de ginseng.', 0, 0.25);
INSERT INTO `items` VALUES ('glassbottle', 'Garrafa de Vidro', 15, 1, 'item_standard', 1, 314, 1, '{}', 'Recipiente de vidro transparente.', 0, 0.25);
INSERT INTO `items` VALUES ('glasseye', 'Olho de Vidro', 10, 1, 'item_standard', 1, 789, 1, '{}', 'Olho artificial de vidro. Provavelmente perdido em uma briga.', 0, 0.25);
INSERT INTO `items` VALUES ('gleguans', 'Pele de Iguana Verde', 20, 1, 'item_standard', 1, 315, 1, '{}', 'Pele obtida de uma iguana verde.', 0, 0.25);
INSERT INTO `items` VALUES ('goathead', 'Cabeça de Bode', 20, 1, 'item_standard', 1, 316, 1, '{}', 'Cabeça decepada de um bode.', 0, 0.25);
INSERT INTO `items` VALUES ('goats', 'Pele de Bode', 20, 1, 'item_standard', 1, 317, 1, '{}', 'Pele obtida de um bode.', 0, 0.25);
INSERT INTO `items` VALUES ('goldbar', 'Barra de Ouro', 5, 1, 'item_standard', 1, 318, 1, '{}', 'Barra feita de ouro puro.', 0, 0.25);
INSERT INTO `items` VALUES ('Golden_Currant', 'Groselha Dourada', 10, 1, 'item_standard', 1, 319, 1, '{}', 'Variedade de groselha de cor dourada.', 0, 0.25);
INSERT INTO `items` VALUES ('Golden_Currant_Seed', 'Semente de Groselha Dourada', 10, 1, 'item_standard', 1, 320, 1, '{}', 'Semente para cultivar groselhas douradas.', 0, 0.25);
INSERT INTO `items` VALUES ('goldfish', 'Peixe Dourado', 10, 1, 'item_standard', 0, 321, 1, '{}', 'Peixe ornamental de cor dourada.', 0, 0.25);
INSERT INTO `items` VALUES ('goldpan', 'Bateia', 10, 1, 'item_standard', 1, 322, 1, '{}', 'Recipiente raso para garimpar ouro.', 0, 0.25);
INSERT INTO `items` VALUES ('goldring', 'Anel de Ouro', 10, 1, 'item_standard', 1, 323, 1, '{}', 'Anel fabricado em ouro maciço.', 0, 0.25);
INSERT INTO `items` VALUES ('gold_nugget', 'Pepita de Ouro', 30, 1, 'item_standard', 0, 324, 1, '{}', 'Pequena porção de ouro puro.', 0, 0.25);
INSERT INTO `items` VALUES ('gold_panning_license', 'Licença para Garimpo', 10, 1, 'item_standard', 1, 790, 1, '{}', 'Licença oficial para extração de ouro.', 0, 0.25);
INSERT INTO `items` VALUES ('gooseb', 'Bico de Ganso', 20, 1, 'item_standard', 1, 325, 1, '{}', 'Bico obtido de um ganso.', 0, 0.25);
INSERT INTO `items` VALUES ('goosef', 'Pena de Ganso', 20, 1, 'item_standard', 1, 326, 1, '{}', 'Pena obtida de um ganso.', 0, 0.25);
INSERT INTO `items` VALUES ('Goose_Egg_4', 'Ovo de Ganso', 10, 1, 'item_standard', 1, 327, 1, '{}', 'Ovo produzido por um ganso.', 0, 0.25);
INSERT INTO `items` VALUES ('grainmill', 'Moinho de Grãos', 10, 1, 'item_standard', 1, 791, 1, '{}', 'Moinho manual para triturar grãos.', 0, 0.25);
INSERT INTO `items` VALUES ('grapes', 'Uvas', 10, 1, 'item_standard', 1, 792, 1, '{}', 'Fruta saborosa que cresce em cachos. Usada na produção de vinho.', 0, 0.25);
INSERT INTO `items` VALUES ('grinder', 'Triturador', 10, 1, 'item_standard', 1, 793, 1, '{}', 'Usado para moer ervas e plantas.', 0, 0.25);
INSERT INTO `items` VALUES ('guitar', 'Violão Clássico', 1, 1, 'item_standard', 1, 328, 1, '{}', 'Violão tradicional de seis cordas.', 0, 0.25);
INSERT INTO `items` VALUES ('gun_barrel', 'Cano de Arma', 20, 1, 'item_standard', 1, 329, 1, '{}', 'Componente cilíndrico para armas de fogo.', 0, 0.25);
INSERT INTO `items` VALUES ('gypsywagon', 'Conjunto de Carroça Cigana', 20, 1, 'item_standard', 1, 330, 1, '{}', 'Itens relacionados a uma carroça cigana.', 0, 0.25);
INSERT INTO `items` VALUES ('hairpomade', 'Pomada para Cabelo', 5, 1, 'item_standard', 1, 331, 1, '{}', 'Um produto de cuidado usado para modelar o cabelo.', 0, 0.25);
INSERT INTO `items` VALUES ('handcuffkey', 'Chave de Algemas', 1, 1, 'item_standard', 1, 959, 1, '{}', 'Uma chave usada para destrancar algemas.', 0, 0.25);
INSERT INTO `items` VALUES ('handcuffs', 'Algemas', 10, 1, 'item_standard', 1, 332, 1, '{}', 'Restrições de metal usadas para prender alguém.', 0, 0.25);
INSERT INTO `items` VALUES ('handmixer', 'Batedeira Manual', 10, 1, 'item_standard', 1, 794, 1, '{}', 'Um dispositivo manual para misturar ingredientes.', 0, 0.25);
INSERT INTO `items` VALUES ('handsaw', 'Serrote', 10, 1, 'item_standard', 1, 795, 1, '{}', 'Um serrote usado para cortar madeira.', 0, 0.25);
INSERT INTO `items` VALUES ('hatchet', 'Machadinha', 1, 1, 'item_standard', 1, 333, 1, '{}', 'Um pequeno machado com cabo curto.', 0, 0.25);
INSERT INTO `items` VALUES ('hawkf', 'Pena de Falcão', 20, 1, 'item_standard', 1, 334, 1, '{}', 'Uma pena obtida de um falcão.', 0, 0.25);
INSERT INTO `items` VALUES ('hawkt', 'Garras de Falcão', 20, 1, 'item_standard', 1, 335, 1, '{}', 'As garras afiadas de um falcão.', 0, 0.25);
INSERT INTO `items` VALUES ('Health_For_Dog', 'Bandagem para Pet', 10, 1, 'item_standard', 1, 336, 1, '{}', 'Bandagens para tratar ferimentos em animais de estimação.', 0, 0.25);
INSERT INTO `items` VALUES ('hemp', 'Cânhamo', 10, 1, 'item_standard', 1, 337, 1, '{}', 'Uma planta comumente usada por suas fibras.', 0, 0.25);
INSERT INTO `items` VALUES ('hemp_cig', 'Cigarro de Cânhamo', 1, 1, 'item_standard', 1, 338, 1, '{}', 'Um cigarro feito de folhas de cânhamo.', 0, 0.25);
INSERT INTO `items` VALUES ('hemp_seed', 'Semente de Cânhamo', 20, 1, 'item_standard', 1, 339, 1, '{}', 'Uma semente que pode ser plantada para cultivar cânhamo.', 0, 0.25);
INSERT INTO `items` VALUES ('herbal_medicine', 'Medicina Herbal', 20, 1, 'item_standard', 1, 340, 1, '{}', 'Remédio feito de ingredientes naturais de ervas.', 0, 0.25);
INSERT INTO `items` VALUES ('herbal_tonic', 'Tônico Herbal', 20, 1, 'item_standard', 1, 341, 1, '{}', 'Um tônico feito de extratos de ervas.', 0, 0.25);
INSERT INTO `items` VALUES ('herbmed', 'Remédio Herbal', 10, 1, 'item_standard', 1, 342, 1, '{}', 'Remédio feito de várias ervas.', 0, 0.25);
INSERT INTO `items` VALUES ('heroin', 'Heroína', 5, 1, 'item_standard', 1, 343, 1, '{}', 'Uma droga altamente viciante e ilegal.', 0, 0.25);
INSERT INTO `items` VALUES ('herptile', 'Carne de Réptil', 20, 1, 'item_standard', 1, 344, 1, '{}', 'Carne obtida de répteis e anfíbios.', 0, 0.25);
INSERT INTO `items` VALUES ('hitchingpost', 'Poste de Amarrar', 20, 1, 'item_standard', 1, 345, 1, '{}', 'Um poste usado para amarrar cavalos.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_1', 'Chave de Casa', 1, 1, 'item_standard', 1, 961, 1, '{}', 'Uma chave de casa padrão.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_101', 'Chave de Casa', 1, 1, 'item_standard', 1, 964, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_102', 'Chave de Casa', 1, 1, 'item_standard', 1, 965, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_103', 'Chave de Casa', 1, 1, 'item_standard', 1, 966, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_104', 'Chave de Casa', 1, 1, 'item_standard', 1, 967, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_105', 'Chave de Casa', 1, 1, 'item_standard', 1, 968, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_106', 'Chave de Casa', 1, 1, 'item_standard', 1, 969, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_107', 'Chave de Casa', 1, 1, 'item_standard', 1, 970, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_108', 'Chave de Casa', 1, 1, 'item_standard', 1, 971, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_109', 'Chave de Casa', 1, 1, 'item_standard', 1, 972, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_110', 'Chave de Casa', 1, 1, 'item_standard', 1, 973, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_111', 'Chave de Casa', 1, 1, 'item_standard', 1, 974, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_112', 'Chave de Casa', 1, 1, 'item_standard', 1, 975, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_113', 'Chave de Casa', 1, 1, 'item_standard', 1, 976, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_114', 'Chave de Casa', 1, 1, 'item_standard', 1, 977, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_115', 'Chave de Casa', 1, 1, 'item_standard', 1, 978, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_116', 'Chave de Casa', 1, 1, 'item_standard', 1, 979, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_117', 'Chave de Casa', 1, 1, 'item_standard', 1, 980, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_118', 'Chave de Casa', 1, 1, 'item_standard', 1, 981, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_119', 'Chave de Casa', 1, 1, 'item_standard', 1, 982, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_120', 'Chave de Casa', 1, 1, 'item_standard', 1, 983, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_121', 'Chave de Casa', 1, 1, 'item_standard', 1, 984, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_122', 'Chave de Casa', 1, 1, 'item_standard', 1, 985, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_123', 'Chave de Casa', 1, 1, 'item_standard', 1, 986, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_124', 'Chave de Casa', 1, 1, 'item_standard', 1, 987, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_125', 'Chave de Casa', 1, 1, 'item_standard', 1, 988, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_126', 'Chave de Casa', 1, 1, 'item_standard', 1, 989, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_127', 'Chave de Casa', 1, 1, 'item_standard', 1, 990, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_128', 'Chave de Casa', 1, 1, 'item_standard', 1, 991, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_129', 'Chave de Casa', 1, 1, 'item_standard', 1, 992, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_130', 'Chave de Casa', 1, 1, 'item_standard', 1, 993, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_131', 'Chave de Casa', 1, 1, 'item_standard', 1, 994, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_132', 'Chave de Casa', 1, 1, 'item_standard', 1, 995, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_133', 'Chave de Casa', 1, 1, 'item_standard', 1, 996, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_134', 'Chave de Casa', 1, 1, 'item_standard', 1, 997, 1, '{}', 'Uma chave de casa especializada.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_2', 'Chave de Casa', 1, 1, 'item_standard', 1, 962, 1, '{}', 'Uma chave de casa padrão.', 0, 0.25);
INSERT INTO `items` VALUES ('hk_3', 'Chave de Casa', 1, 1, 'item_standard', 1, 963, 1, '{}', 'Uma chave de casa padrão.', 0, 0.25);
INSERT INTO `items` VALUES ('hoe', 'Enxada', 10, 1, 'item_standard', 1, 346, 1, '{}', 'Uma ferramenta de jardinagem com lâmina fina de metal.', 0, 0.25);
INSERT INTO `items` VALUES ('honey', 'Mel', 10, 1, 'item_standard', 1, 347, 1, '{}', 'Uma substância doce e pegajosa produzida por abelhas.', 0, 0.25);
INSERT INTO `items` VALUES ('hop', 'Lúpulo', 10, 1, 'item_standard', 1, 348, 1, '{}', 'Uma planta usada na fabricação de cerveja.', 0, 0.25);
INSERT INTO `items` VALUES ('hop_seed', 'Semente de Lúpulo', 10, 1, 'item_standard', 1, 349, 1, '{}', 'Uma semente que pode ser plantada para cultivar lúpulo.', 0, 0.25);
INSERT INTO `items` VALUES ('horsebrush', 'Escova para Cavalo', 5, 1, 'item_standard', 1, 350, 1, '{}', 'Uma escova usada para cuidar de cavalos.', 0, 0.25);
INSERT INTO `items` VALUES ('horsehitches', 'Conjunto de Amarras para Cavalo', 20, 1, 'item_standard', 1, 351, 1, '{}', 'Um conjunto de itens usados para amarrar cavalos.', 0, 0.25);
INSERT INTO `items` VALUES ('horsemeal', 'Ração para Cavalo', 10, 1, 'item_standard', 1, 352, 1, '{}', 'Alimento fornecido aos cavalos para sustento.', 0, 0.25);
INSERT INTO `items` VALUES ('Hummingbird_Sage', 'Sálvia Beija-flor', 10, 1, 'item_standard', 1, 353, 1, '{}', 'Um tipo de sálvia apreciada por beija-flores.', 0, 0.25);
INSERT INTO `items` VALUES ('Hummingbird_Sage_Seed', 'Semente de Sálvia Beija-flor', 10, 1, 'item_standard', 1, 354, 1, '{}', 'Uma semente que pode ser plantada para cultivar sálvia beija-flor.', 0, 0.25);
INSERT INTO `items` VALUES ('hwood', 'Madeira Dura', 20, 1, 'item_standard', 0, 355, 1, '{}', 'Madeira resistente e forte usada em várias aplicações.', 0, 0.25);
INSERT INTO `items` VALUES ('iguanabits', 'Pedaços de Iguana', 10, 1, 'item_standard', 1, 796, 1, '{}', 'Pedaços de iguana cozidos e saborosos.', 0, 0.25);
INSERT INTO `items` VALUES ('Indian_Tobbaco', 'Tabaco Indígena', 20, 1, 'item_standard', 1, 356, 1, '{}', 'Um tipo de tabaco usado por nativos americanos.', 0, 0.25);
INSERT INTO `items` VALUES ('Indian_Tobbaco_Seed', 'Semente de Tabaco Indígena', 10, 1, 'item_standard', 1, 357, 1, '{}', 'Uma semente que pode ser plantada para cultivar tabaco indígena.', 0, 0.25);
INSERT INTO `items` VALUES ('ink', 'Tinta', 10, 1, 'item_standard', 1, 797, 1, '{}', 'Um pequeno frasco de tinta.', 0, 0.25);
INSERT INTO `items` VALUES ('iron', 'Ferro', 30, 1, 'item_standard', 0, 358, 1, '{}', 'Um metal forte e durável.', 0, 0.25);
INSERT INTO `items` VALUES ('ironbar', 'Barra de Ferro', 30, 1, 'item_standard', 1, 359, 1, '{}', 'Uma barra sólida feita de ferro, conhecida por sua resistência.', 0, 0.25);
INSERT INTO `items` VALUES ('ironextract', 'Extrato de Ferro', 1, 1, 'item_standard', 0, 360, 1, '{}', 'Uma forma concentrada de ferro extraída de fontes naturais.', 0, 0.25);
INSERT INTO `items` VALUES ('ironhammer', 'Martelo de Ferro', 5, 1, 'item_standard', 1, 361, 1, '{}', 'Um martelo com cabeça de ferro, usado em construções e artesanato.', 0, 0.25);
INSERT INTO `items` VALUES ('kbirdb', 'Bico de Garça Azul-Grande', 20, 1, 'item_standard', 1, 362, 1, '{}', 'O bico de uma Garça Azul-Grande, conhecido por seu formato longo e esguio.', 0, 0.25);
INSERT INTO `items` VALUES ('kbirdf', 'Pena de Garça Azul-Grande', 20, 1, 'item_standard', 1, 363, 1, '{}', 'Uma pena obtida de uma Garça Azul-Grande, valorizada por sua beleza e maciez.', 0, 0.25);
INSERT INTO `items` VALUES ('kitchencounter', 'Balcão de Cozinha', 20, 1, 'item_standard', 1, 364, 1, '{}', 'Uma superfície resistente normalmente encontrada em cozinhas, fornecendo espaço para preparação de alimentos e outras tarefas.', 0, 0.25);
INSERT INTO `items` VALUES ('kit_bandana', 'Bandana', 2, 1, 'item_standard', 1, 365, 1, '{}', 'Um pedaço de pano versátil e estiloso que pode ser usado no pescoço ou na cabeça para diversos fins. Adiciona um toque de moda a qualquer roupa.', 0, 0.25);
INSERT INTO `items` VALUES ('lamppost1', 'Conjunto de Poste de Luz 1', 20, 1, 'item_standard', 1, 366, 1, '{}', 'Um conjunto de Poste de Luz 1', 0, 0.25);
INSERT INTO `items` VALUES ('lamppost2', 'Conjunto de Poste de Luz 2', 20, 1, 'item_standard', 1, 367, 1, '{}', 'Um conjunto de Poste de Luz 2', 0, 0.25);
INSERT INTO `items` VALUES ('lanterna', 'Lanterna', 20, 1, 'item_standard', 1, 368, 1, '{}', 'Uma lanterna', 0, 0.25);
INSERT INTO `items` VALUES ('leather', 'Couro', 50, 1, 'item_standard', 1, 369, 1, '{}', 'Material de couro', 0, 0.25);
INSERT INTO `items` VALUES ('leatherchair', 'Cadeira de Couro', 20, 1, 'item_standard', 1, 370, 1, '{}', 'Uma cadeira de couro', 0, 0.25);
INSERT INTO `items` VALUES ('leather_chair', 'Cadeira de Couro', 20, 1, 'item_standard', 1, 371, 1, '{}', 'Uma cadeira de couro', 0, 0.25);
INSERT INTO `items` VALUES ('legalbook', 'Livro Jurídico', 1, 1, 'item_standard', 1, 372, 1, '{}', 'Um livro jurídico', 0, 0.25);
INSERT INTO `items` VALUES ('legaligators', 'Pele de Jacaré Lendário', 20, 1, 'item_standard', 1, 373, 1, '{}', 'Uma pele lendária de jacaré', 0, 0.25);
INSERT INTO `items` VALUES ('legaligators1', 'Pele de Jacaré Teca Lendário', 20, 1, 'item_standard', 1, 374, 1, '{}', 'Uma pele lendária de Jacaré Teca', 0, 0.25);
INSERT INTO `items` VALUES ('legaligators2', 'Pele de Jacaré do Sol Lendário', 20, 1, 'item_standard', 1, 375, 1, '{}', 'Uma pele lendária de Jacaré do Sol', 0, 0.25);
INSERT INTO `items` VALUES ('legaligators3', 'Pele de Jacaré Listrado Lendário', 20, 1, 'item_standard', 1, 376, 1, '{}', 'Uma pele lendária de Jacaré Listrado', 0, 0.25);
INSERT INTO `items` VALUES ('legalpaper', 'Papel Jurídico', 4, 1, 'item_standard', 1, 377, 1, '{}', 'Papel jurídico', 0, 0.25);
INSERT INTO `items` VALUES ('legbears1', 'Pele de Urso Mortal Lendário', 20, 1, 'item_standard', 1, 378, 1, '{}', 'Uma pele lendária de Urso Mortal', 0, 0.25);
INSERT INTO `items` VALUES ('legbears2', 'Pele de Urso Owiza Lendário', 20, 1, 'item_standard', 1, 379, 1, '{}', 'Uma pele lendária de Urso Owiza', 0, 0.25);
INSERT INTO `items` VALUES ('legbears3', 'Pele de Urso Espírito Ridgeback Lendário', 20, 1, 'item_standard', 1, 380, 1, '{}', 'Uma pele lendária de Urso Espírito Ridgeback', 0, 0.25);
INSERT INTO `items` VALUES ('legbears4', 'Pele de Urso Espírito Dourado Lendário', 20, 1, 'item_standard', 1, 381, 1, '{}', 'Uma pele lendária de Urso Espírito Dourado', 0, 0.25);
INSERT INTO `items` VALUES ('legbeavers1', 'Pele de Castor Cinza Lendário', 20, 1, 'item_standard', 1, 382, 1, '{}', 'Uma pele lendária de Castor Cinza', 0, 0.25);
INSERT INTO `items` VALUES ('legbeavers2', 'Pele de Castor Branco Lendário', 20, 1, 'item_standard', 1, 383, 1, '{}', 'Uma pele lendária de Castor Branco', 0, 0.25);
INSERT INTO `items` VALUES ('legbeavers3', 'Pele de Castor Preto Lendário', 20, 1, 'item_standard', 1, 384, 1, '{}', 'Uma pele lendária de Castor Preto', 0, 0.25);
INSERT INTO `items` VALUES ('legbeawers', 'Pele de Castor Lendário', 20, 1, 'item_standard', 1, 385, 1, '{}', 'Uma pele lendária de Castor', 0, 0.25);
INSERT INTO `items` VALUES ('legbisonhorn', 'Chifres de Bisonte Lendário', 20, 1, 'item_standard', 1, 386, 1, '{}', 'Um par de chifres majestosos de um bisonte lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legbisons', 'Pele de Bisonte Lendário', 20, 1, 'item_standard', 1, 387, 1, '{}', 'Uma pele rara e valiosa de um bisonte lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legbisons1', 'Pele de Bisonte Tatanka Lendário', 20, 1, 'item_standard', 1, 388, 1, '{}', 'Uma pele requintada de um Bisonte Tatanka Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legbisons2', 'Pele de Bisonte Winyan Lendário', 20, 1, 'item_standard', 1, 389, 1, '{}', 'Uma bela pele de um Bisonte Winyan Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legbisons3', 'Pele de Bisonte Payata Lendário', 20, 1, 'item_standard', 1, 390, 1, '{}', 'Uma pele valiosa de um Bisonte Payata Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legbisonstak', 'Pele de Bisonte Takanta Lendário', 20, 1, 'item_standard', 1, 391, 1, '{}', 'Uma pele excepcional de um Bisonte Takanta Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legboars', 'Pele de Javali Lendário', 20, 1, 'item_standard', 1, 392, 1, '{}', 'Uma pele rara e cobiçada de um javali lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legboars1', 'Pele de Javali Cogi Lendário', 20, 1, 'item_standard', 1, 393, 1, '{}', 'Uma pele magnífica de um Javali Cogi Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legboars2', 'Pele de Javali Wakpa Lendário', 20, 1, 'item_standard', 1, 394, 1, '{}', 'Uma pele formidável de um Javali Wakpa Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legboars3', 'Pele de Javali Icahi Lendário', 20, 1, 'item_standard', 1, 395, 1, '{}', 'Uma pele rara de um Javali Icahi Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legboars4', 'Pele de Javali Selvagem Lendário', 20, 1, 'item_standard', 1, 396, 1, '{}', 'Uma pele indomada de um Javali Selvagem Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legbucks', 'Pele de Veado Lendário', 20, 1, 'item_standard', 1, 397, 1, '{}', 'Uma pele valiosa de um veado lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legbucks1', 'Pele de Veado Lendário', 20, 1, 'item_standard', 1, 398, 1, '{}', 'Uma pele esplêndida de um veado lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legbucks2', 'Pele de Veado Mudrunner Lendário', 20, 1, 'item_standard', 1, 399, 1, '{}', 'Uma pele distinta de um Veado Mudrunner Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legbucks3', 'Pele de Veado da Neve Lendário', 20, 1, 'item_standard', 1, 400, 1, '{}', 'Uma pele pristina de um Veado da Neve Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legbucks4', 'Pele de Veado das Sombras Lendário', 20, 1, 'item_standard', 1, 401, 1, '{}', 'Uma pele misteriosa de um Veado das Sombras Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legcougars', 'Pele de Onça Lendária', 20, 1, 'item_standard', 1, 402, 1, '{}', 'Uma pele rara e valiosa de uma onça lendária', 0, 0.25);
INSERT INTO `items` VALUES ('legcougars1', 'Pele de Onça Iguga Lendária', 20, 1, 'item_standard', 1, 403, 1, '{}', 'Uma pele marcante de uma Onça Iguga Lendária', 0, 0.25);
INSERT INTO `items` VALUES ('legcougars2', 'Pele de Onça Maza Lendária', 20, 1, 'item_standard', 1, 404, 1, '{}', 'Uma pele excepcional de uma Onça Maza Lendária', 0, 0.25);
INSERT INTO `items` VALUES ('legcougars3', 'Pele de Onça Sapa Lendária', 20, 1, 'item_standard', 1, 405, 1, '{}', 'Uma pele majestosa de uma Onça Sapa Lendária', 0, 0.25);
INSERT INTO `items` VALUES ('legcougars4', 'Pele de Onça Preta Lendária', 20, 1, 'item_standard', 1, 406, 1, '{}', 'Uma pele rara de uma Onça Preta Lendária', 0, 0.25);
INSERT INTO `items` VALUES ('legcoyotes', 'Pele de Coiote Lendário', 20, 1, 'item_standard', 1, 407, 1, '{}', 'Uma pele valiosa de um coiote lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legcoyotes1', 'Pele de Coiote Red Streak Lendário', 20, 1, 'item_standard', 1, 408, 1, '{}', 'Uma pele vibrante de um Coiote Red Streak Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legcoyotes2', 'Pele de Coiote Midnight Paw Lendário', 20, 1, 'item_standard', 1, 409, 1, '{}', 'Uma pele escura e misteriosa de um Coiote Midnight Paw Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legcoyotes3', 'Pele de Coiote Milk Lendário', 20, 1, 'item_standard', 1, 410, 1, '{}', 'Uma pele rara de um Coiote Milk Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legelkantler', 'Galhadas de Alce Lendário', 20, 1, 'item_standard', 1, 411, 1, '{}', 'Um magnífico par de galhadas de um alce lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legelks', 'Pele de Alce Lendário', 20, 1, 'item_standard', 1, 412, 1, '{}', 'Uma pele impressionante de um alce lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legelks1', 'Pele de Alce Katata Lendário', 20, 1, 'item_standard', 1, 413, 1, '{}', 'Uma pele excepcional de um Alce Katata Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legelks2', 'Pele de Alce Ozula Lendário', 20, 1, 'item_standard', 1, 414, 1, '{}', 'Uma pele rara de um Alce Ozula Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legelks3', 'Pele de Alce Inahme Lendário', 20, 1, 'item_standard', 1, 415, 1, '{}', 'Uma pele requintada de um Alce Inahme Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legendbuckantler', 'Galhadas de Veado Lendário', 20, 1, 'item_standard', 1, 416, 1, '{}', 'Um par de galhadas majestosas de um veado lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legendsnakes', 'Pele de Jiboia Lendária', 20, 1, 'item_standard', 1, 417, 1, '{}', 'Uma pele rara e valiosa de uma jiboia lendária', 0, 0.25);
INSERT INTO `items` VALUES ('legfoxs2', 'Pele de Raposa Mármore Lendária', 20, 1, 'item_standard', 1, 418, 1, '{}', 'Uma bela pele de uma Raposa Mármore Lendária', 0, 0.25);
INSERT INTO `items` VALUES ('legfoxs3', 'Pele de Raposa Cruzada Lendária', 20, 1, 'item_standard', 1, 419, 1, '{}', 'Uma pele requintada de uma Raposa Cruzada Lendária', 0, 0.25);
INSERT INTO `items` VALUES ('legfoxskin', 'Pele de Raposa Lendária', 20, 1, 'item_standard', 1, 420, 1, '{}', 'Uma pele valiosa e versátil de uma raposa lendária', 0, 0.25);
INSERT INTO `items` VALUES ('leggbears', 'Pele de Urso Lendário', 20, 1, 'item_standard', 1, 421, 1, '{}', 'Uma pele formidável e cobiçada de um urso lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legmooseantler', 'Galhadas de Alce Lendário', 20, 1, 'item_standard', 1, 422, 1, '{}', 'Um conjunto maciço de galhadas de um alce lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legmooses', 'Pele de Alce Lendário', 20, 1, 'item_standard', 1, 423, 1, '{}', 'Uma pele majestosa de um alce lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legmooses1', 'Pele de Alce Floco de Neve Lendário', 20, 1, 'item_standard', 1, 424, 1, '{}', 'Uma pele pristina de um Alce Floco de Neve Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legmooses2', 'Pele de Alce Cavaleiro Lendário', 20, 1, 'item_standard', 1, 425, 1, '{}', 'Uma pele impressionante de um Alce Cavaleiro Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legmooses3', 'Pele de Alce Rudy Lendário', 20, 1, 'item_standard', 1, 426, 1, '{}', 'Uma pele distinta de um Alce Rudy Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legpanthers1', 'Pele de Pantera Nightwalker Lendária', 20, 1, 'item_standard', 1, 427, 1, '{}', 'Uma pele escura e furtiva de uma Pantera Nightwalker Lendária', 0, 0.25);
INSERT INTO `items` VALUES ('legpanthers2', 'Pele de Pantera Fantasma Lendária', 20, 1, 'item_standard', 1, 428, 1, '{}', 'Uma pele etérea de uma Pantera Fantasma Lendária', 0, 0.25);
INSERT INTO `items` VALUES ('legpanthers3', 'Pele de Pantera Iwakta Lendária', 20, 1, 'item_standard', 1, 429, 1, '{}', 'Uma pele rara e valiosa de uma Pantera Iwakta Lendária', 0, 0.25);
INSERT INTO `items` VALUES ('legprongs', 'Pele de Antílope Lendário', 20, 1, 'item_standard', 1, 430, 1, '{}', 'Uma pele elegante e cobiçada de um antílope lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legramhorn', 'Chifres de Carneiro Lendário', 20, 1, 'item_standard', 1, 431, 1, '{}', 'Chifres impressionantes de um carneiro lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legrams', 'Pele de Carneiro Lendário', 20, 1, 'item_standard', 1, 432, 1, '{}', 'Uma pele distinta de um carneiro lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legrams1', 'Pele de Carneiro Gabbro Horn Lendário', 20, 1, 'item_standard', 1, 433, 1, '{}', 'Uma pele rara e valiosa de um Carneiro Gabbro Horn Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legrams2', 'Pele de Carneiro Chalk Horn Lendário', 20, 1, 'item_standard', 1, 434, 1, '{}', 'Uma pele excepcional de um Carneiro Chalk Horn Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legrams3', 'Pele de Carneiro Rutile Horn Lendário', 20, 1, 'item_standard', 1, 435, 1, '{}', 'Uma pele requintada de um Carneiro Rutile Horn Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legrams4', 'Pele de Carneiro GreatHorn Lendário', 20, 1, 'item_standard', 1, 436, 1, '{}', 'Uma pele impressionante de um Carneiro GreatHorn Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legwolfpelt', 'Pele de Lobo Lendário', 20, 1, 'item_standard', 1, 437, 1, '{}', 'Uma pele valiosa e cobiçada de um lobo lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legwolfs1', 'Pele de Lobo Esmeralda Lendário', 20, 1, 'item_standard', 1, 438, 1, '{}', 'Uma pele vibrante de um Lobo Esmeralda Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('legwolfs2', 'Pele de Lobo Ônix Lendário', 20, 1, 'item_standard', 1, 439, 1, '{}', 'item legal', 0, 0.25);
INSERT INTO `items` VALUES ('legwolfs3', 'Pele de Lobo Pedra da Lua Lendário', 20, 1, 'item_standard', 1, 440, 1, '{}', 'Uma pele magnífica de um Lobo Pedra da Lua Lendário', 0, 0.25);
INSERT INTO `items` VALUES ('lizardl', 'Pé de Lagarto', 20, 1, 'item_standard', 1, 441, 1, '{}', 'Um pé de lagarto preservado', 0, 0.25);
INSERT INTO `items` VALUES ('lizards', 'Pele de Lagarto', 20, 1, 'item_standard', 1, 442, 1, '{}', 'Uma pele única e escamosa de um lagarto', 0, 0.25);
INSERT INTO `items` VALUES ('lockpick', 'Ganzua', 5, 1, 'item_standard', 1, 443, 1, '{}', 'Uma ferramenta útil usada para arrombar fechaduras', 0, 0.25);
INSERT INTO `items` VALUES ('lockpickmold', 'Molde de Ganzua', 5, 1, 'item_standard', 1, 444, 1, '{}', 'Um molde usado para fabricar ganzuas', 0, 0.25);
INSERT INTO `items` VALUES ('logbechs', 'Banco de Tronco 2', 20, 1, 'item_standard', 1, 445, 1, '{}', 'Um banco de tronco robusto e rústico', 0, 0.25);
INSERT INTO `items` VALUES ('logbench', 'Banco de Tronco 1', 20, 1, 'item_standard', 1, 446, 1, '{}', 'Um banco de tronco simples e natural', 0, 0.25);
INSERT INTO `items` VALUES ('log_bencha', 'Banco de Tronco 1', 20, 1, 'item_standard', 1, 447, 1, '{}', 'Um banco de tronco confortável para áreas externas', 0, 0.25);
INSERT INTO `items` VALUES ('log_benchb', 'Banco de Tronco 2', 20, 1, 'item_standard', 1, 448, 1, '{}', 'Um banco de tronco espaçoso para encontros ao ar livre', 0, 0.25);
INSERT INTO `items` VALUES ('loonb', 'Bico de Mergulhão-comum', 20, 1, 'item_standard', 1, 449, 1, '{}', 'O bico de um mergulhão-comum', 0, 0.25);
INSERT INTO `items` VALUES ('loonf', 'Pena de Mergulhão-comum', 20, 1, 'item_standard', 1, 450, 1, '{}', 'Uma bela pena de um mergulhão-comum', 0, 0.25);
INSERT INTO `items` VALUES ('loungechair', 'Cadeira de Descanso', 20, 1, 'item_standard', 1, 451, 1, '{}', 'Uma cadeira de descanso confortável e estilosa', 0, 0.25);
INSERT INTO `items` VALUES ('loungechair2', 'Cadeira de Descanso 2', 20, 1, 'item_standard', 1, 452, 1, '{}', 'Uma cadeira de descanso moderna e luxuosa', 0, 0.25);
INSERT INTO `items` VALUES ('lumberaxe', 'Machado de Madeira', 1, 1, 'item_standard', 1, 453, 1, '{}', 'Um machado resistente projetado para cortar madeira', 0, 0.25);
INSERT INTO `items` VALUES ('mackerel', 'Cavala', 10, 1, 'item_standard', 0, 454, 1, '{}', 'Um peixe pequeno e prateado chamado cavala', 0, 0.25);
INSERT INTO `items` VALUES ('marriagebook', 'Livro de Casamento', 1, 1, 'item_standard', 1, 455, 1, '{}', 'Um livro contendo diretrizes e rituais para casamento', 0, 0.25);
INSERT INTO `items` VALUES ('marriagecertification', 'Certidão de Casamento', 2, 1, 'item_standard', 1, 456, 1, '{}', 'Um documento legal certificando um casamento', 0, 0.25);
INSERT INTO `items` VALUES ('mashalaskan', 'Mosto de Gin do Alasca', 20, 1, 'item_standard', 1, 457, 1, '{}', 'Uma mistura de ingredientes usada na produção de gin do Alasca', 0, 0.25);
INSERT INTO `items` VALUES ('mashamerican', 'Mosto de Gin do Alasca', 20, 1, 'item_standard', 1, 458, 1, '{}', 'Uma mistura de ingredientes usada na produção de gin do Alasca', 0, 0.25);
INSERT INTO `items` VALUES ('mashapple', 'Mosto de Maçã', 20, 1, 'item_standard', 1, 459, 1, '{}', 'Uma mistura amassada de maçãs usada em várias receitas', 0, 0.25);
INSERT INTO `items` VALUES ('mashblackberry', 'Mosto de Amora', 20, 1, 'item_standard', 1, 460, 1, '{}', 'Uma mistura amassada de amoras usada em culinária e bebidas', 0, 0.25);
INSERT INTO `items` VALUES ('mashblackberry90p', 'Mosto de Amora 90p', 20, 1, 'item_standard', 1, 461, 1, '{}', 'Um mosto de amora concentrado usado para criar bebidas de alta qualidade', 0, 0.25);
INSERT INTO `items` VALUES ('mashpeach', 'Mosto de Pêssego', 20, 1, 'item_standard', 1, 462, 1, '{}', 'Uma mistura amassada de pêssegos usada em preparações culinárias', 0, 0.25);
INSERT INTO `items` VALUES ('mashplum', 'Mosto de Ameixa', 20, 1, 'item_standard', 1, 463, 1, '{}', 'Uma mistura amassada de ameixas usada em culinária e destilação', 0, 0.25);
INSERT INTO `items` VALUES ('mashraspberry', 'Mosto de Framboesa', 20, 1, 'item_standard', 1, 464, 1, '{}', 'Uma mistura amassada de framboesas usada para fins culinários', 0, 0.25);
INSERT INTO `items` VALUES ('mashraspberry90p', 'Mosto de Framboesa 90p', 20, 1, 'item_standard', 1, 465, 1, '{}', 'Um mosto de framboesa concentrado usado para criar bebidas potentes', 0, 0.25);
INSERT INTO `items` VALUES ('mashstrong', 'Mosto Forte', 20, 1, 'item_standard', 1, 466, 1, '{}', 'Um mosto poderoso e altamente concentrado para receitas avançadas', 0, 0.25);
INSERT INTO `items` VALUES ('meat', 'Carne', 20, 1, 'item_standard', 1, 467, 1, '{}', 'Carne fresca e crua de vários animais', 0, 0.25);
INSERT INTO `items` VALUES ('metal_gear', 'Engrenagem de Metal', 10, 1, 'item_standard', 1, 798, 1, '{}', 'Uma engrenagem de metal usada em muitas máquinas.', 0, 0.25);
INSERT INTO `items` VALUES ('mexitillas', 'Mexitillas', 10, 1, 'item_standard', 1, 799, 1, '{}', 'Uma lata de feijões mexicanos mistos.', 0, 0.25);
INSERT INTO `items` VALUES ('mexitillastaco', 'Taco', 10, 1, 'item_standard', 1, 800, 1, '{}', 'Um delicioso taco.', 0, 0.25);
INSERT INTO `items` VALUES ('milk', 'Leite', 50, 1, 'item_standard', 1, 468, 1, '{}', 'Um produto lácteo nutritivo e cremoso', 0, 0.25);
INSERT INTO `items` VALUES ('Milk_Weed', 'Erva-de-Leite', 10, 1, 'item_standard', 1, 469, 1, '{}', 'Uma planta com seiva leitosa usada para fins medicinais', 0, 0.25);
INSERT INTO `items` VALUES ('Milk_Weed_Seed', 'Semente de Erva-de-Leite', 10, 1, 'item_standard', 1, 470, 1, '{}', 'Sementes da planta erva-de-leite para cultivo', 0, 0.25);
INSERT INTO `items` VALUES ('money_coin', 'Moeda', 10, 1, 'item_standard', 1, 801, 1, '{}', 'Uma moeda de metal simples', 0, 0.25);
INSERT INTO `items` VALUES ('money_coinpurse', 'Bolsa de Moedas', 10, 1, 'item_standard', 1, 802, 1, '{}', 'Uma pequena bolsa de moedas.', 0, 0.25);
INSERT INTO `items` VALUES ('moonshine', 'Moonshine', 10, 1, 'item_standard', 1, 471, 1, '{}', 'Uma bebida alcoólica destilada ilegalmente e potente', 0, 0.25);
INSERT INTO `items` VALUES ('mooseantler', 'Galhadas de Alce', 20, 1, 'item_standard', 1, 472, 1, '{}', 'Galhadas impressionantes perdidas por um alce', 0, 0.25);
INSERT INTO `items` VALUES ('mooses', 'Pele de Alce', 20, 1, 'item_standard', 1, 473, 1, '{}', 'Uma pelagem grande e espessa de um alce', 0, 0.25);
INSERT INTO `items` VALUES ('morpcert', 'Receita de Morfina', 10, 1, 'item_standard', 1, 474, 1, '{}', 'Uma receita médica para medicação de morfina', 0, 0.25);
INSERT INTO `items` VALUES ('morphine', 'Morfina', 10, 1, 'item_standard', 1, 475, 1, '{}', 'Um potente analgésico e medicamento narcótico', 0, 0.25);
INSERT INTO `items` VALUES ('mountainmen', 'Conjunto de Acampamento de Montanha', 20, 1, 'item_standard', 1, 476, 1, '{}', 'Um conjunto de equipamentos e suprimentos para acampamento na montanha', 0, 0.25);
INSERT INTO `items` VALUES ('mp001_p_mp_still02x', 'Brennerei', 1, 1, 'item_standard', 1, 477, 1, '{}', 'Um grande alambique usado para destilar bebidas alcoólicas', 0, 0.25);
INSERT INTO `items` VALUES ('muskrats', 'Pele de Rato-almiscarado', 20, 1, 'item_standard', 1, 478, 1, '{}', 'A pele do rato-almiscarado, comumente usada para artesanato', 0, 0.25);
INSERT INTO `items` VALUES ('Mutton', 'Carneiro', 20, 1, 'item_standard', 1, 479, 1, '{}', 'Carne de ovelha madura usada na culinária', 0, 0.25);
INSERT INTO `items` VALUES ('nails', 'Pregos', 40, 1, 'item_standard', 1, 480, 1, '{}', 'Pequenos fixadores de metal usados para unir materiais', 0, 0.25);
INSERT INTO `items` VALUES ('nativebasket1', 'Cesto Nativo 1', 20, 1, 'item_standard', 1, 481, 1, '{}', 'Um cesto tradicional nativo para carregar itens', 0, 0.25);
INSERT INTO `items` VALUES ('nativebasket2', 'Cesto Nativo 2', 20, 1, 'item_standard', 1, 482, 1, '{}', 'Uma segunda variação de cesto tradicional nativo', 0, 0.25);
INSERT INTO `items` VALUES ('nativedecor', 'Conjunto de Decoração Nativa', 20, 1, 'item_standard', 1, 483, 1, '{}', 'Um conjunto de itens decorativos nativos para exibição', 0, 0.25);
INSERT INTO `items` VALUES ('nativepot', 'Pote Nativo', 20, 1, 'item_standard', 1, 484, 1, '{}', 'Um pote nativo tradicional para cozinhar e armazenar', 0, 0.25);
INSERT INTO `items` VALUES ('nativeskull', 'Decoração Nativa 1', 20, 1, 'item_standard', 1, 485, 1, '{}', 'Um crânio nativo decorativo para fins ornamentais', 0, 0.25);
INSERT INTO `items` VALUES ('naturalwagon', 'Conjunto de Carroça Naturalista', 20, 1, 'item_standard', 1, 486, 1, '{}', 'Uma carroça equipada para naturalistas e exploradores', 0, 0.25);
INSERT INTO `items` VALUES ('newspaper', 'Jornal', 20, 1, 'item_standard', 1, 487, 1, '{}', 'Uma publicação impressa contendo notícias e artigos', 0, 0.25);
INSERT INTO `items` VALUES ('nightstand', 'Criado-mudo', 20, 1, 'item_standard', 1, 488, 1, '{}', 'Uma pequena mesa de cabeceira para itens pessoais', 0, 0.25);
INSERT INTO `items` VALUES ('nitrite', 'Nitrito', 20, 1, 'item_standard', 1, 489, 1, '{}', 'Um composto químico usado em vários processos industriais', 0, 0.25);
INSERT INTO `items` VALUES ('nitroglyserolia', 'Nitroglicerina', 30, 1, 'item_standard', 1, 490, 1, '{}', 'Um líquido altamente explosivo usado em explosivos', 0, 0.25);
INSERT INTO `items` VALUES ('normaltable', 'Mesa', 20, 1, 'item_standard', 1, 491, 1, '{}', 'Uma mesa padrão para refeições ou trabalho', 0, 0.25);
INSERT INTO `items` VALUES ('notebook', 'Caderno', 5, 1, 'item_standard', 1, 492, 1, '{}', 'Um pequeno caderno com páginas em branco para escrever ou desenhar', 0, 0.25);
INSERT INTO `items` VALUES ('obed', 'Cama Velha', 20, 1, 'item_standard', 1, 493, 1, '{}', 'Uma cama velha que já viu dias melhores.', 0, 0.25);
INSERT INTO `items` VALUES ('Oleander_Sage', 'Sálvia Oleandro', 10, 1, 'item_standard', 1, 494, 1, '{}', 'Uma erva conhecida por suas propriedades medicinais.', 0, 0.25);
INSERT INTO `items` VALUES ('Oleander_Sage_Seed', 'Semente de Sálvia Oleandro', 10, 1, 'item_standard', 1, 495, 1, '{}', 'Uma semente que pode ser plantada para cultivar Sálvia Oleandro.', 0, 0.25);
INSERT INTO `items` VALUES ('opossumc', 'Garras de Gambá', 20, 1, 'item_standard', 1, 496, 1, '{}', 'Garras afiadas de um gambá.', 0, 0.25);
INSERT INTO `items` VALUES ('opossums', 'Pele de Gambá', 20, 1, 'item_standard', 1, 497, 1, '{}', 'A pele e pelagem de um gambá.', 0, 0.25);
INSERT INTO `items` VALUES ('orden_presidente', 'Ordem do Presidente', 10, 1, 'item_standard', 0, 498, 1, '{}', 'Uma ordem prestigiosa concedida pelo Presidente.', 0, 0.25);
INSERT INTO `items` VALUES ('Oregano', 'Orégano', 10, 1, 'item_standard', 1, 499, 1, '{}', 'Uma erva aromática comumente usada na culinária.', 0, 0.25);
INSERT INTO `items` VALUES ('Oregano_Seed', 'Semente de Orégano', 10, 1, 'item_standard', 1, 500, 1, '{}', 'Uma semente que pode ser plantada para cultivar orégano.', 0, 0.25);
INSERT INTO `items` VALUES ('oriole2_c', 'Oriole-de-capuz', 20, 1, 'item_standard', 1, 501, 1, '{}', 'Penas coloridas de um Oriole-de-capuz.', 0, 0.25);
INSERT INTO `items` VALUES ('oriole_c', 'Oriole', 20, 1, 'item_standard', 1, 502, 1, '{}', 'Penas vibrantes de um pássaro Oriole.', 0, 0.25);
INSERT INTO `items` VALUES ('owlf', 'Pena de Coruja', 20, 1, 'item_standard', 1, 503, 1, '{}', 'Penas perdidas por uma coruja.', 0, 0.25);
INSERT INTO `items` VALUES ('owlt', 'Garras de Coruja', 20, 1, 'item_standard', 1, 504, 1, '{}', 'Garras afiadas de uma coruja.', 0, 0.25);
INSERT INTO `items` VALUES ('oxhorn', 'Chifre de Touro Angus', 20, 1, 'item_standard', 1, 505, 1, '{}', 'Um chifre resistente de um Touro Angus.', 0, 0.25);
INSERT INTO `items` VALUES ('oxs', 'Pele de Touro Angus', 20, 1, 'item_standard', 1, 506, 1, '{}', 'A pelagem espessa e pele de um Touro Angus.', 0, 0.25);
INSERT INTO `items` VALUES ('panthere', 'Olhos de Pantera', 20, 1, 'item_standard', 1, 507, 1, '{}', 'Olhos intensos e cativantes de uma pantera.', 0, 0.25);
INSERT INTO `items` VALUES ('panthers', 'Pele de Pantera', 20, 1, 'item_standard', 1, 508, 1, '{}', 'A pele lisa e flexível de uma pantera.', 0, 0.25);
INSERT INTO `items` VALUES ('paper', 'Papel', 20, 1, 'item_standard', 1, 509, 1, '{}', 'Folhas de papel para escrever ou desenhar.', 0, 0.25);
INSERT INTO `items` VALUES ('parasol', 'Guarda-sol', 1, 1, 'item_standard', 1, 510, 1, '{}', 'Um guarda-sol estiloso e funcional para proteger do sol.', 0, 0.25);
INSERT INTO `items` VALUES ('Parasol_Mushroom', 'Cogumelo Guarda-sol', 10, 1, 'item_standard', 1, 511, 1, '{}', 'Um cogumelo com chapéu largo em forma de guarda-sol.', 0, 0.25);
INSERT INTO `items` VALUES ('Parasol_Mushroom_Seed', 'Semente de Cogumelo Guarda-sol', 10, 1, 'item_standard', 1, 512, 1, '{}', 'Uma semente que pode ser plantada para cultivar cogumelos guarda-sol.', 0, 0.25);
INSERT INTO `items` VALUES ('peachseeds', 'Sementes de Pêssego', 10, 1, 'item_standard', 1, 513, 1, '{}', 'Sementes que podem ser plantadas para cultivar pessegueiros.', 0, 0.25);
INSERT INTO `items` VALUES ('pearl', 'Pérola', 10, 1, 'item_standard', 1, 803, 1, '{}', 'Um objeto duro e brilhante produzido dentro do tecido mole de um molusco.', 0, 0.25);
INSERT INTO `items` VALUES ('peasantb', 'Bico de Faisão', 20, 1, 'item_standard', 1, 514, 1, '{}', 'O bico de um pássaro faisão.', 0, 0.25);
INSERT INTO `items` VALUES ('peasantf', 'Pena de Faisão', 20, 1, 'item_standard', 1, 515, 1, '{}', 'Uma pena de um pássaro faisão.', 0, 0.25);
INSERT INTO `items` VALUES ('pecaris', 'Pele de Queixada', 20, 1, 'item_standard', 1, 516, 1, '{}', 'A pele de um queixada, um mamífero semelhante a porco.', 0, 0.25);
INSERT INTO `items` VALUES ('pelicanb', 'Bico de Pelicano', 20, 1, 'item_standard', 1, 517, 1, '{}', 'O bico de um pelicano.', 0, 0.25);
INSERT INTO `items` VALUES ('pelicanf', 'Pena de Pelicano', 20, 1, 'item_standard', 1, 518, 1, '{}', 'Uma pena de um pelicano.', 0, 0.25);
INSERT INTO `items` VALUES ('pen', 'Caneta', 2, 1, 'item_standard', 0, 519, 1, '{}', 'Um instrumento de escrita usado para aplicar tinta.', 0, 0.25);
INSERT INTO `items` VALUES ('pheasant_taxidermy', 'Taxidermia de Faisão', 20, 1, 'item_standard', 1, 520, 1, '{}', 'Um faisão empalhado para exibição.', 0, 0.25);
INSERT INTO `items` VALUES ('phestaxi', 'Taxidermia de Faisão', 20, 1, 'item_standard', 1, 521, 1, '{}', 'Um faisão empalhado para exibição.', 0, 0.25);
INSERT INTO `items` VALUES ('pickaxe', 'Picareta', 1, 1, 'item_standard', 0, 522, 1, '{}', 'Uma ferramenta com ponta e cabo, usada para quebrar pedras e mineração.', 0, 0.25);
INSERT INTO `items` VALUES ('pigeon_c', 'Pombo', 20, 1, 'item_standard', 1, 523, 1, '{}', 'Um pássaro pombo.', 0, 0.25);
INSERT INTO `items` VALUES ('pigs', 'Pele de Porco', 20, 1, 'item_standard', 1, 524, 1, '{}', 'A pele e pelagem de um porco.', 0, 0.25);
INSERT INTO `items` VALUES ('pipe', 'Cachimbo', 5, 1, 'item_standard', 1, 525, 1, '{}', 'Um dispositivo tubular usado para fumar tabaco ou outras substâncias.', 0, 0.25);
INSERT INTO `items` VALUES ('pipecopper', 'Cano de Cobre', 5, 1, 'item_standard', 1, 526, 1, '{}', 'Um cano feito de cobre.', 0, 0.25);
INSERT INTO `items` VALUES ('planttrimmer', 'Aparador de Plantas', 10, 1, 'item_standard', 1, 804, 1, '{}', 'Aparadores de plantas para manter as ervas sob controle.', 0, 0.25);
INSERT INTO `items` VALUES ('pocket_watch', 'Relógio de Bolso', 5, 1, 'item_standard', 1, 527, 1, '{}', 'Um pequeno relógio projetado para ser carregado no bolso.', 0, 0.25);
INSERT INTO `items` VALUES ('pokerset', 'Conjunto de Mesa de Pôquer', 20, 1, 'item_standard', 1, 528, 1, '{}', 'Um conjunto completo para jogar pôquer, incluindo mesa e cartas.', 0, 0.25);
INSERT INTO `items` VALUES ('pork', 'Carne de Porco', 20, 1, 'item_standard', 1, 529, 1, '{}', 'A carne de porco, comumente usada para cozinhar e comer.', 0, 0.25);
INSERT INTO `items` VALUES ('porkfat', 'Gordura de Porco', 20, 1, 'item_standard', 1, 530, 1, '{}', 'A gordura obtida de um porco, usada na culinária e para fazer banha.', 0, 0.25);
INSERT INTO `items` VALUES ('pot', 'Panela de Destilaria', 1, 1, 'item_standard', 1, 531, 1, '{}', 'Uma panela grande usada no processo de destilação de álcool.', 0, 0.25);
INSERT INTO `items` VALUES ('pota', 'Panela de Casa', 20, 1, 'item_standard', 1, 532, 1, '{}', 'Uma panela normalmente usada para cozinhar e ferver ingredientes.', 0, 0.25);
INSERT INTO `items` VALUES ('potato', 'Batata', 20, 1, 'item_standard', 1, 533, 1, '{}', 'Um tubérculo comestível usado comumente na culinária.', 0, 0.25);
INSERT INTO `items` VALUES ('potatoseed', 'Semente de Batata', 10, 1, 'item_standard', 1, 534, 1, '{}', 'Uma semente que pode ser plantada para cultivar batatas.', 0, 0.25);
INSERT INTO `items` VALUES ('potion', 'Poção', 5, 1, 'item_standard', 1, 960, 1, '{}', 'Uma poção com propriedades mágicas de cura.', 0, 0.25);
INSERT INTO `items` VALUES ('prairib', 'Bico de Galinha-das-Pradarias', 20, 1, 'item_standard', 1, 535, 1, '{}', 'O bico de uma galinha-das-pradarias, espécie encontrada em campos.', 0, 0.25);
INSERT INTO `items` VALUES ('Prairie_Poppy', 'Papoula das Pradarias', 10, 1, 'item_standard', 1, 536, 1, '{}', 'Um tipo de flor papoula nativa das pradarias.', 0, 0.25);
INSERT INTO `items` VALUES ('Prairie_Poppy_Seed', 'Semente de Papoula das Pradarias', 10, 1, 'item_standard', 1, 537, 1, '{}', 'Uma semente que pode ser plantada para cultivar papoulas das pradarias.', 0, 0.25);
INSERT INTO `items` VALUES ('prairif', 'Pena de Galinha-das-Pradarias', 20, 1, 'item_standard', 1, 538, 1, '{}', 'Uma pena de galinha-das-pradarias, usada em artesanato e decoração.', 0, 0.25);
INSERT INTO `items` VALUES ('pronghornh', 'Chifre de Antílope', 20, 1, 'item_standard', 1, 539, 1, '{}', 'O chifre de um antílope, mamífero nativo da América do Norte.', 0, 0.25);
INSERT INTO `items` VALUES ('prongs', 'Pele de Antílope', 20, 1, 'item_standard', 1, 540, 1, '{}', 'A pele de um antílope, conhecida por sua pelagem macia e durável.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_arrowhead_agate', 'Ponta de Flecha de Ágata', 10, 1, 'item_standard', 1, 805, 1, '{}', 'Uma ponta de flecha rara feita de ágata colorida e afiada.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_arrowhead_bone', 'Ponta de Flecha de Osso', 10, 1, 'item_standard', 1, 806, 1, '{}', 'Uma ponta de flecha serrilhada feita de osso animal.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_arrowhead_chipped', 'Ponta de Flecha Lascada', 10, 1, 'item_standard', 1, 807, 1, '{}', 'Uma ponta de flecha feita às pressas de sílex talhado.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_arrowhead_crude', 'Ponta de Flecha Bruta', 10, 1, 'item_standard', 1, 808, 1, '{}', 'Uma ponta de flecha de sílex feita de forma grosseira, cega pelo tempo.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_arrowhead_feldspar', 'Ponta de Flecha de Feldspato', 10, 1, 'item_standard', 1, 809, 1, '{}', 'Uma ponta de flecha misteriosa feita de algum tipo de feldspato.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_arrowhead_granite', 'Ponta de Flecha de Sílex', 10, 1, 'item_standard', 1, 810, 1, '{}', 'Uma ponta de flecha resistente feita de sílex.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_arrowhead_obsidian', 'Ponta de Flecha de Obsidiana', 10, 1, 'item_standard', 1, 811, 1, '{}', 'Uma valiosa ponta de flecha de obsidiana lisa e brilhante.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_arrowhead_quartz', 'Ponta de Flecha de Quartzo', 10, 1, 'item_standard', 1, 812, 1, '{}', 'Uma ponta de flecha de quartzo lapidado, em bom estado.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_arrowhead_raw', 'Ponta de Flecha Bruta', 10, 1, 'item_standard', 1, 813, 1, '{}', 'Uma ponta de flecha grosseiramente talhada de pedra clara.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_arrowhead_rough', 'Ponta de Flecha Rústica', 10, 1, 'item_standard', 1, 814, 1, '{}', 'Uma ponta de flecha de pedra, bastante desgastada pelo tempo.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_arrowhead_slate', 'Ponta de Flecha de Ardósia', 10, 1, 'item_standard', 1, 815, 1, '{}', 'Uma ponta de flecha de ardósia cuidadosamente feita e bem preservada.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_arrowhead_splintered', 'Ponta de Flecha Estilhaçada', 10, 1, 'item_standard', 1, 816, 1, '{}', 'Uma ponta de flecha parcialmente danificada, feita de sílex.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_asteroid_chunk', 'Meteorito', 10, 1, 'item_standard', 1, 817, 1, '{}', 'Uma rocha que caiu do espaço.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_bracelet_gold', 'Pulseira de Ouro', 10, 1, 'item_standard', 1, 818, 1, '{}', 'Uma pulseira de ouro.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_bracelet_platinum', 'Pulseira de Platina', 10, 1, 'item_standard', 1, 819, 1, '{}', 'Uma pulseira de platina.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_bracelet_silver', 'Pulseira de Prata', 10, 1, 'item_standard', 1, 820, 1, '{}', 'Uma pulseira de prata.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_bra_shield', 'Escudo de Bronze', 10, 1, 'item_standard', 1, 821, 1, '{}', 'Um antigo escudo de bronze. Provavelmente valioso.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_buckle_gold', 'Fivela de Ouro', 10, 1, 'item_standard', 1, 822, 1, '{}', 'Uma fivela de cinto de ouro.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_buckle_platinum', 'Fivela de Platina', 10, 1, 'item_standard', 1, 823, 1, '{}', 'Uma fivela de cinto de platina.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_buckle_silver', 'Fivela de Prata', 10, 1, 'item_standard', 1, 824, 1, '{}', 'Uma fivela de cinto de prata.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_calderon_cross', 'Cruz de Madeira', 10, 1, 'item_standard', 1, 825, 1, '{}', 'Uma cruz de madeira simples. Usada por padres e clérigos.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_capitale', 'Capitale', 10, 1, 'item_standard', 1, 826, 1, '{}', 'Capitale. muito valioso.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_coin_1700_ny_tkn', 'Token de Nova York de 1700', 10, 1, 'item_standard', 1, 827, 1, '{}', 'Um raro token de Nova York de 1700.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_coin_1787_cent_tkn', 'Token de Um Centavo de 1787', 10, 1, 'item_standard', 1, 828, 1, '{}', 'Um raro token de um centavo de 1787.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_coin_1789_pny', 'Penny de 1789', 10, 1, 'item_standard', 1, 829, 1, '{}', 'Um raro penny de 1789.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_coin_1792_lib_qtr', 'Quarter Liberty de 1792', 10, 1, 'item_standard', 1, 830, 1, '{}', 'Um raro quarter Liberty de 1792.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_coin_1792_nickel', 'Níquel de 1792', 10, 1, 'item_standard', 1, 831, 1, '{}', 'Um raro níquel de 1792.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_coin_1792_qtr', 'Quarter de 1792', 10, 1, 'item_standard', 1, 832, 1, '{}', 'Um raro quarter de 1792.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_coin_1794_slv_dlr', 'Dólar de Prata de 1794', 10, 1, 'item_standard', 1, 833, 1, '{}', 'Um raro dólar de prata de 1794.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_coin_1795_hlf_eag', 'Meia Águia de 1795', 10, 1, 'item_standard', 1, 834, 1, '{}', 'Uma rara meia águia de 1795.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_coin_1796_hlf_pny', 'Meio Penny de 1796', 10, 1, 'item_standard', 1, 835, 1, '{}', 'Um raro meio penny de 1796.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_coin_1797_gld_eag', 'Águia de Ouro de 1797', 10, 1, 'item_standard', 1, 836, 1, '{}', 'Uma rara águia de ouro de 1797.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_coin_1798_slv_dlr', 'Dólar de Prata de 1798', 10, 1, 'item_standard', 1, 837, 1, '{}', 'Um raro dólar de prata de 1798.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_coin_1800_five_dlr', 'Cinco Dólares de 1800', 10, 1, 'item_standard', 1, 838, 1, '{}', 'Uma rara moeda de cinco dólares de 1800.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_coin_1800_gld_dlr', 'Dólar de Ouro de 1800', 10, 1, 'item_standard', 1, 839, 1, '{}', 'Um raro dólar de ouro de 1800.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_coin_1800_gld_qtr', 'Quarter de Ouro de 1800', 10, 1, 'item_standard', 1, 840, 1, '{}', 'Um raro quarter de ouro de 1800.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_coin_1800_hlf_dime', 'Meio Dime de 1800', 10, 1, 'item_standard', 1, 841, 1, '{}', 'Um raro meio dime de 1800.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_db_finger_bone', 'Osso', 10, 1, 'item_standard', 1, 842, 1, '{}', 'Um pequeno osso, possivelmente de um dedo.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_diamond_ring', 'Anel de Diamante', 10, 1, 'item_standard', 1, 843, 1, '{}', 'Um belo anel de diamante.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_disco_ammolite', 'Ammolita', 10, 1, 'item_standard', 1, 844, 1, '{}', 'Concha fossilizada de um amonita.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_disco_ancient_eagle', 'Águia Antiga', 10, 1, 'item_standard', 1, 845, 1, '{}', 'Uma estátua antiga de águia.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_disco_ancient_necklace', 'Colar Antigo', 10, 1, 'item_standard', 1, 846, 1, '{}', 'Um colar antigo.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_disco_fertility_statue', 'Estátua da Fertilidade', 10, 1, 'item_standard', 1, 847, 1, '{}', 'Uma estátua que aparentemente possui o poder de conceder fertilidade.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_disco_fluorite', 'Fluorita', 10, 1, 'item_standard', 1, 848, 1, '{}', 'A forma mineral do fluoreto de cálcio.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_disco_shrunken_head', 'Cabeça Encolhida', 10, 1, 'item_standard', 1, 849, 1, '{}', 'Uma cabeça encolhida, possivelmente usada em vodu.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_disco_urn', 'Urna', 10, 1, 'item_standard', 1, 850, 1, '{}', 'Uma urna simples, geralmente usada para guardar coisas.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_disco_viking_comb', 'Pente Viking', 10, 1, 'item_standard', 1, 851, 1, '{}', 'Um antigo pente viking.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_dog_tag', 'Placa de Identificação', 10, 1, 'item_standard', 1, 852, 1, '{}', 'Uma placa de identificação. Possivelmente de um soldado.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_earring_gold', 'Brinco de Ouro', 10, 1, 'item_standard', 1, 853, 1, '{}', 'Um brinco de ouro.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_earring_pearl', 'Brinco de Pérola', 10, 1, 'item_standard', 1, 854, 1, '{}', 'Um brinco de ouro com pérola.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_earring_platinum', 'Brinco de Platina', 10, 1, 'item_standard', 1, 855, 1, '{}', 'Um belo brinco de platina com pérola.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_earring_silver', 'Brinco de Prata', 10, 1, 'item_standard', 1, 856, 1, '{}', 'Um brinco de prata.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_generic_key', 'Chave', 10, 1, 'item_standard', 1, 857, 1, '{}', 'Uma chave simples.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_hrlm_brush_boar', 'Escova de Cerdas de Javali', 10, 1, 'item_standard', 1, 858, 1, '{}', 'Uma escova de cerdas de javali lindamente feita.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_hrlm_brush_ebony', 'Escova de Ébano', 10, 1, 'item_standard', 1, 859, 1, '{}', 'Uma escova delicada e finamente trabalhada de ébano.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_hrlm_brush_goathair', 'Escova de Pelo de Cabra', 10, 1, 'item_standard', 1, 860, 1, '{}', 'Uma escova artesanal de pelo de cabra.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_hrlm_brush_horsehair', 'Escova de Pelo de Cavalo', 10, 1, 'item_standard', 1, 861, 1, '{}', 'Uma escova de pelo de cavalo finamente feita.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_hrlm_brush_rosewood', 'Escova de Jacarandá', 10, 1, 'item_standard', 1, 862, 1, '{}', 'Uma escova entalhada à mão de jacarandá.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_hrlm_brush_rosewood_ng', 'Escova de Jacarandá da Nova Guiné', 10, 1, 'item_standard', 1, 863, 1, '{}', 'Uma exótica escova de jacarandá da Nova Guiné.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_hrlm_comb_boxwood', 'Pente de Buxo', 10, 1, 'item_standard', 1, 864, 1, '{}', 'Um pente de buxo finamente feito.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_hrlm_comb_cherrywood', 'Pente de Cerejeira', 10, 1, 'item_standard', 1, 865, 1, '{}', 'Um pente de cerejeira requintado.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_hrlm_comb_ivory', 'Pente de Marfim', 10, 1, 'item_standard', 1, 866, 1, '{}', 'Um pente de marfim delicado.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_hrlm_comb_tortoiseshell', 'Pente de Casco de Tartaruga', 10, 1, 'item_standard', 1, 867, 1, '{}', 'Um belo pente de casco de tartaruga.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_hrlm_hairpin_ebony', 'Grampo de Ébano', 10, 1, 'item_standard', 1, 868, 1, '{}', 'Um grampo de ébano requintado.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_hrlm_hairpin_ivory', 'Grampo de Marfim', 10, 1, 'item_standard', 1, 869, 1, '{}', 'Um grampo de marfim delicado.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_hrlm_hairpin_jade', 'Grampo de Jade', 10, 1, 'item_standard', 1, 870, 1, '{}', 'Um grampo de jade exótico.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_hrlm_hairpin_metal', 'Grampo de Metal', 10, 1, 'item_standard', 1, 871, 1, '{}', 'Um belo grampo de metal.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_hrlm_hairpin_wooden', 'Grampo de Madeira', 10, 1, 'item_standard', 1, 872, 1, '{}', 'Um grampo de madeira entalhado à mão.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jail_keys', 'Chaves da Cadeia', 10, 1, 'item_standard', 1, 541, 1, '{}', 'Um conjunto de chaves usadas para abrir celas e portões de cadeia.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_amethyst_necklace', 'Colar de Ametista Richelieu', 10, 1, 'item_standard', 1, 873, 1, '{}', 'Um delicado colar com ametista roxa e pérola de prata.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_blck_pearl_necklace', 'Colar de Pérola Negra Tuamotu', 10, 1, 'item_standard', 1, 874, 1, '{}', 'Um colar de seda com magníficas pérolas negras do Taiti.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_box', 'Caixa de Joias', 10, 1, 'item_standard', 1, 875, 1, '{}', 'Uma pequena caixa de joias.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_carved_bracelet', 'Pulseira Entalhada Elliston', 10, 1, 'item_standard', 1, 876, 1, '{}', 'Uma pulseira de ouro maciço com entalhes elegantes.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_coral_dngl_earring', 'Brincos de Coral Emmeline', 10, 1, 'item_standard', 1, 877, 1, '{}', 'Brincos de gancho de coral rosa polido em ouro.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_coral_ring', 'Anel de Coral Harland', 10, 1, 'item_standard', 1, 878, 1, '{}', 'Um delicado anel de ouro com grande coral angel skin.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_dmnd_bngle_bracelet', 'Pulseira Abelló de Rubi', 10, 1, 'item_standard', 1, 879, 1, '{}', 'Uma pulseira de ouro articulada com rubis cravejados.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_dmnd_pendt_earring', 'Brincos de Diamante Orquídea', 10, 1, 'item_standard', 1, 880, 1, '{}', 'Brincos com agrupamentos de diamantes lapidados em padrão floral.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_elk_tooth_earring', 'Brincos de Dente de Alce em Prata', 10, 1, 'item_standard', 1, 881, 1, '{}', 'Um par marcante de dentes de alce montados em prata.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_emerald_earring', 'Brincos de Esmeralda Duquesa', 10, 1, 'item_standard', 1, 882, 1, '{}', 'Um famoso conjunto de esmeraldas ovais transformadas em brincos.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_emerald_ring', 'Anel de Esmeralda Bosque', 10, 1, 'item_standard', 1, 883, 1, '{}', 'Uma aliança de ouro com uma esmeralda colombiana exuberante.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_french_dmnd_ring', 'Anel de Diamante Beaulieux', 10, 1, 'item_standard', 1, 884, 1, '{}', 'Vários diamantes antigos cravados em anel de prata francês.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_gld_bngle_bracelet', 'Bracelete de Ouro Rosa Ojeda', 10, 1, 'item_standard', 1, 885, 1, '{}', 'Bracelete grande de ouro rosa com detalhes em camafeu.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_gld_cross_necklace', 'Colar Cruz Ainsworth', 10, 1, 'item_standard', 1, 886, 1, '{}', 'Colar de corrente de ouro maciço com cruz gravada.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_gld_pearl_necklace', 'Colar de Pérola Rou', 10, 1, 'item_standard', 1, 887, 1, '{}', 'Colar de ouro rosa com uma pérola do Oriente.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_gld_pendt_necklace', 'Colar de Ouro Branco Gosselin', 10, 1, 'item_standard', 1, 888, 1, '{}', 'Colar estilo lavalier de ouro branco com pequenos diamantes.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_grnet_bracelet', 'Bracelete de Granada Hajnal', 10, 1, 'item_standard', 1, 889, 1, '{}', 'Bracelete boêmio de prata com várias granadas.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_grnet_post_earring', 'Brincos de Granada Harford', 10, 1, 'item_standard', 1, 890, 1, '{}', 'Brincos de granada com pinos e detalhes em prata.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_moon_ring', 'Anel de Pedra da Lua Peregrino', 10, 1, 'item_standard', 1, 891, 1, '{}', 'Aliança grossa de ouro com pedra da lua cravada.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_mthr_pearl_necklace', 'Colar de Pérola Pellé', 10, 1, 'item_standard', 1, 892, 1, '{}', 'Colar com pingente de madrepérola estiloso.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_onyx_ring', 'Anel de Ônix Aubrey', 10, 1, 'item_standard', 1, 893, 1, '{}', 'Anel raro de ouro branco com diamante e ônix polido.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_pearl_bracelet', 'Bracelete de Pérola Durant', 10, 1, 'item_standard', 1, 894, 1, '{}', 'Bracelete de elos com pérolas naturais e filigrana de ouro.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_pearl_earring', 'Brincos de Pérola Josephine', 10, 1, 'item_standard', 1, 895, 1, '{}', 'Brincos de pérola com ganchos de ouro.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_pearl_ring', 'Anel de Pérola Bonnard', 10, 1, 'item_standard', 1, 896, 1, '{}', 'Pérola valiosa em aliança de ouro branco.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_pers_turq_ring', 'Anel de Turquesa Thorburn', 10, 1, 'item_standard', 1, 897, 1, '{}', 'Anel delicado de ouro rosa com contas de turquesa.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_porcelain_necklace', 'Colar de Ametista Braxton', 10, 1, 'item_standard', 1, 898, 1, '{}', 'Colar com miniatura de porcelana pintada à mão.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_qn_dmnd_earring', 'Brincos de Diamante Royal Victoria', 10, 1, 'item_standard', 1, 899, 1, '{}', 'Diamantes em cluster floral em ouro branco.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_rudy_dngl_earring', 'Brincos de Rubi Beauchêne', 10, 1, 'item_standard', 1, 900, 1, '{}', 'Brincos de gancho dourado com rubis vivos.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_slvr_pearl_necklace', 'Colar de Pérola Prateado', 10, 1, 'item_standard', 1, 901, 1, '{}', 'Colar de prata fina com pérolas.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_sphr_bngle_bracelet', 'Bracelete de Safira Greco', 10, 1, 'item_standard', 1, 902, 1, '{}', 'Bracelete delicado de ouro com três safiras.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_sphr_bracelet', 'Bracelete de Safira Helena', 10, 1, 'item_standard', 1, 903, 1, '{}', 'Bracelete de prata fina com safiras.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_topaz_necklace', 'Colar de Topázio Dane', 10, 1, 'item_standard', 1, 904, 1, '{}', 'Colar de platina com gota de topázio.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_topaz_ring', 'Anel de Topázio Banais', 10, 1, 'item_standard', 1, 905, 1, '{}', 'Aliança de prata com topázio lapidado.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_turquoise_bracelet', 'Bracelete de Turquesa Infanta', 10, 1, 'item_standard', 1, 906, 1, '{}', 'Bracelete de prata maciça com grande turquesa.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_turquoise_ring', 'Anel de Turquesa Magnate', 10, 1, 'item_standard', 1, 907, 1, '{}', 'Anel de ouro com turquesa oval da Pérsia.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_turq_stud_earring', 'Brincos de Turquesa Calumet', 10, 1, 'item_standard', 1, 908, 1, '{}', 'Brincos de ouro com turquesas cravadas.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_whtgld_dmnd_ring', 'Anel de Diamante Sackville', 10, 1, 'item_standard', 1, 909, 1, '{}', 'Diamantes em cluster floral em ouro branco.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_wht_dmnd_earring', 'Brincos de Diamante Endicott', 10, 1, 'item_standard', 1, 910, 1, '{}', 'Brincos pendentes com diamantes antigos.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_jewelry_ylwgld_dmnd_ring', 'Anel de Diamante Yates', 10, 1, 'item_standard', 1, 911, 1, '{}', 'Aliança de ouro com diamante lapidação almofada.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_ring_platinum', 'Anel de Platina', 10, 1, 'item_standard', 1, 912, 1, '{}', 'Anel de platina finamente trabalhado.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_ro_flower_acunas_star', 'Orquídea Estrela de Acunas', 10, 1, 'item_standard', 1, 913, 1, '{}', 'A Orquídea Estrela de Acunas é identificada pelos caules ramificados, folhas alternadas e pétalas creme. Encontrada em áreas pantanosas.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_ro_flower_cigar', 'Orquídea Charuto', 10, 1, 'item_standard', 1, 914, 1, '{}', 'A Orquídea Charuto produz até quinhentas flores amarelas com marcas roxas e marrons.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_ro_flower_clamshell', 'Orquídea Concha', 10, 1, 'item_standard', 1, 915, 1, '{}', 'A Orquídea Concha tem pétalas roxas profundas e brancas com listras amarelas e folhas finas.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_ro_flower_dragons', 'Orquídea Boca de Dragão', 10, 1, 'item_standard', 1, 916, 1, '{}', 'Orquídeas Boca de Dragão são reconhecidas por suas flores roxas que lembram um dragão.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_ro_flower_ghost', 'Orquídea Fantasma', 10, 1, 'item_standard', 1, 917, 1, '{}', 'A Orquídea Fantasma tem flores brancas ou rosa pálido e cresce em áreas sombreadas, aparecendo apenas a flor acima do solo.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_ro_flower_lady_of_night', 'Orquídea Dama da Noite', 10, 1, 'item_standard', 1, 918, 1, '{}', 'A Orquídea Dama da Noite tem fragrância cítrica à noite, flores brancas em forma de coração e folhas longas.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_ro_flower_lady_slipper', 'Orquídea Sapatinho', 10, 1, 'item_standard', 1, 919, 1, '{}', 'A Orquídea Sapatinho tem flor roxa bulbosa e folhas salpicadas. Cresce em florestas e pradarias.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_ro_flower_moccasin', 'Orquídea Mocassim', 10, 1, 'item_standard', 1, 920, 1, '{}', 'A Orquídea Mocassim tem pétala amarela em forma de bolsa, sépalas vermelhas e folhas largas. Encontrada perto de pinheiros.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_ro_flower_night_scented', 'Orquídea Noturna', 10, 1, 'item_standard', 1, 921, 1, '{}', 'A Orquídea Noturna tem caules alternados, sépalas longas e flores brancas. Cresce sobre outras plantas, pendendo de árvores.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_ro_flower_queens', 'Orquídea da Rainha', 10, 1, 'item_standard', 1, 922, 1, '{}', 'A Orquídea da Rainha tem sépalas brancas e pétalas roxas e brancas enroladas.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_ro_flower_rat_tail', 'Orquídea Rabo de Rato', 10, 1, 'item_standard', 1, 923, 1, '{}', 'A Orquídea Rabo de Rato tem caules longos e finos, folhas em formato de lápis e até doze flores brancas.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_ro_flower_sparrows', 'Orquídea Pardal', 10, 1, 'item_standard', 1, 924, 1, '{}', 'A Orquídea Pardal geralmente tem de 3 a 7 folhas ovais ou lanceoladas alternadas no caule.', 0, 0.25);
INSERT INTO `items` VALUES ('provision_ro_flower_spider', 'Orquídea Aranha', 10, 1, 'item_standard', 1, 925, 1, '{}', 'A Orquídea Aranha é caracterizada por cinco pétalas longas e um labelo largo curvado para baixo.', 0, 0.25);
INSERT INTO `items` VALUES ('pulp', 'Polpa', 20, 1, 'item_standard', 0, 542, 1, '{}', 'Massa macia e úmida de fibras vegetais, obtida do esmagamento de plantas.', 0, 0.25);
INSERT INTO `items` VALUES ('p_baitBread01x', 'Isca de Pão', 20, 1, 'item_standard', 1, 543, 1, '{}', 'Um pedaço de pão usado como isca para pesca.', 0, 0.25);
INSERT INTO `items` VALUES ('p_baitCheese01x', 'Isca de Queijo', 10, 1, 'item_standard', 1, 946, 1, '{}', 'Isca de queijo macio, preferida por peixes como bagres.', 0, 0.25);
INSERT INTO `items` VALUES ('p_baitCorn01x', 'Isca de Milho', 10, 1, 'item_standard', 1, 945, 1, '{}', 'Isca simples feita de milho, usada para atrair peixes pequenos.', 0, 0.25);
INSERT INTO `items` VALUES ('p_baitCricket01x', 'Isca de Grilo', 10, 1, 'item_standard', 1, 948, 1, '{}', 'Isca viva feita de grilos, eficaz para peixes maiores.', 0, 0.25);
INSERT INTO `items` VALUES ('p_baitWorm01x', 'Isca de Minhoca', 10, 1, 'item_standard', 1, 947, 1, '{}', 'Isca clássica de minhoca, ideal para vários tipos de peixes.', 0, 0.25);
INSERT INTO `items` VALUES ('p_barrelmoonshine', 'Barril', 1, 1, 'item_standard', 1, 544, 1, '{}', 'Recipiente, geralmente de madeira, usado para armazenar e envelhecer moonshine.', 0, 0.25);
INSERT INTO `items` VALUES ('p_crawdad01x', 'Isca de Lagostim', 10, 1, 'item_standard', 1, 949, 1, '{}', 'Isca de água doce feita de lagostim, usada para peixes predadores.', 0, 0.25);
INSERT INTO `items` VALUES ('p_FinisdFishlure01x', 'Isca Artificial', 10, 1, 'item_standard', 1, 951, 1, '{}', 'Isca artificial versátil para atrair várias espécies de peixes.', 0, 0.25);
INSERT INTO `items` VALUES ('p_finisdfishlurelegendary01x', 'Isca Lendária', 10, 1, 'item_standard', 1, 954, 1, '{}', 'Isca premium para capturar peixes lendários.', 0, 0.25);
INSERT INTO `items` VALUES ('p_finishdcrawd01x', 'Isca de Lagostim Artificial', 10, 1, 'item_standard', 1, 952, 1, '{}', 'Isca que imita o movimento do lagostim, atraindo peixes predadores.', 0, 0.25);
INSERT INTO `items` VALUES ('p_finishdcrawdlegendary01x', 'Isca de Lagostim Lendária', 10, 1, 'item_standard', 1, 955, 1, '{}', 'Isca especial de lagostim para peixes lendários.', 0, 0.25);
INSERT INTO `items` VALUES ('p_finishedragonfly01x', 'Isca de Libélula', 10, 1, 'item_standard', 1, 950, 1, '{}', 'Isca realista de libélula, perfeita para peixes que se alimentam na superfície.', 0, 0.25);
INSERT INTO `items` VALUES ('p_finishedragonflylegendary01x', 'Isca de Libélula Lendária', 10, 1, 'item_standard', 1, 953, 1, '{}', 'Isca de alta qualidade para atrair peixes lendários em locais especiais.', 0, 0.25);
INSERT INTO `items` VALUES ('p_lgoc_spinner_v4', 'Spinner V4', 10, 1, 'item_standard', 1, 956, 1, '{}', 'Spinner de alta velocidade, ideal para peixes agressivos e rápidos.', 0, 0.25);
INSERT INTO `items` VALUES ('p_lgoc_spinner_v6', 'Spinner V6', 10, 1, 'item_standard', 1, 957, 1, '{}', 'Spinner avançado com ação aprimorada, ideal para peixes grandes e de águas profundas.', 0, 0.25);
INSERT INTO `items` VALUES ('quailb', 'Bico de Codorna', 20, 1, 'item_standard', 1, 545, 1, '{}', 'O bico de uma codorna, frequentemente usado para artesanato e fins decorativos.', 0, 0.25);
INSERT INTO `items` VALUES ('quailf', 'Pena de Codorna', 20, 1, 'item_standard', 1, 546, 1, '{}', 'Uma pena de codorna, conhecida por seu tamanho pequeno e padrões distintos.', 0, 0.25);
INSERT INTO `items` VALUES ('quartz', 'Quartzo', 20, 1, 'item_standard', 1, 547, 1, '{}', 'Um mineral duro frequentemente usado em joias e itens decorativos.', 0, 0.25);
INSERT INTO `items` VALUES ('rabbitpaw', 'Pé de Coelho', 20, 1, 'item_standard', 1, 548, 1, '{}', 'O pé de um coelho, às vezes considerado um amuleto de sorte.', 0, 0.25);
INSERT INTO `items` VALUES ('rabbits', 'Pele de Coelho', 20, 1, 'item_standard', 1, 549, 1, '{}', 'A pele de um coelho, comumente usada na confecção de roupas e acessórios de pele.', 0, 0.25);
INSERT INTO `items` VALUES ('raccoons', 'Pele de Guaxinim', 20, 1, 'item_standard', 1, 550, 1, '{}', 'A pele de um guaxinim, conhecida por sua cauda anelada e pelo macio.', 0, 0.25);
INSERT INTO `items` VALUES ('raccoont', 'Dente de Guaxinim', 20, 1, 'item_standard', 1, 551, 1, '{}', 'Um dente de guaxinim, frequentemente usado em artesanato e joias.', 0, 0.25);
INSERT INTO `items` VALUES ('raisin', 'Uva Passa', 10, 1, 'item_standard', 1, 926, 1, '{}', 'Uma uva seca que é ótima para comer.', 0, 0.25);
INSERT INTO `items` VALUES ('rajahdysoljy', 'Óleo Explosivo', 30, 1, 'item_standard', 1, 552, 1, '{}', 'Um óleo explosivo usado para diversos fins, como criar dinamite e explosivos.', 0, 0.25);
INSERT INTO `items` VALUES ('ramhorn', 'Chifre de Carneiro', 20, 1, 'item_standard', 1, 553, 1, '{}', 'O chifre de um carneiro, frequentemente usado em artesanato e decoração.', 0, 0.25);
INSERT INTO `items` VALUES ('rams', 'Pele de Carneiro', 20, 1, 'item_standard', 1, 554, 1, '{}', 'A pele e lã de um carneiro, conhecida por sua durabilidade e aquecimento.', 0, 0.25);
INSERT INTO `items` VALUES ('Rams_Head', 'Cabeça de Carneiro', 10, 1, 'item_standard', 1, 555, 1, '{}', 'A cabeça preservada de um carneiro, usada como troféu de caça ou item decorativo.', 0, 0.25);
INSERT INTO `items` VALUES ('Rams_Head_Seed', 'Semente Cabeça de Carneiro', 10, 1, 'item_standard', 1, 556, 1, '{}', 'Uma semente que pode ser plantada para cultivar plantas que lembram uma cabeça de carneiro.', 0, 0.25);
INSERT INTO `items` VALUES ('raspberryale', 'Cerveja de Framboesa', 10, 1, 'item_standard', 1, 557, 1, '{}', 'Uma cerveja aromatizada com framboesas.', 0, 0.25);
INSERT INTO `items` VALUES ('rat_c', 'Rato', 20, 1, 'item_standard', 1, 558, 1, '{}', 'Um pequeno roedor conhecido por sua agilidade e capacidade de adaptação.', 0, 0.25);
INSERT INTO `items` VALUES ('ravenc', 'Garras de Corvo', 20, 1, 'item_standard', 1, 559, 1, '{}', 'As garras de um corvo, frequentemente usadas em artesanato e joias.', 0, 0.25);
INSERT INTO `items` VALUES ('ravenf', 'Pena de Corvo', 20, 1, 'item_standard', 1, 560, 1, '{}', 'Uma pena de corvo, conhecida por sua cor preta brilhante.', 0, 0.25);
INSERT INTO `items` VALUES ('raw_bacon', 'Bacon Cru', 10, 1, 'item_standard', 1, 927, 1, '{}', 'Bacon cru e não cozido.', 0, 0.25);
INSERT INTO `items` VALUES ('rectable', 'Mesa Retangular', 20, 1, 'item_standard', 1, 561, 1, '{}', 'Uma mesa de formato retangular, adequada para refeições ou trabalho.', 0, 0.25);
INSERT INTO `items` VALUES ('rectangle_table', 'Mesa Retangular', 20, 1, 'item_standard', 1, 562, 1, '{}', 'Uma mesa com formato retangular, geralmente usada para refeições ou como superfície de trabalho.', 0, 0.25);
INSERT INTO `items` VALUES ('Red_Raspberry', 'Framboesa Vermelha', 10, 1, 'item_standard', 1, 563, 1, '{}', 'Um tipo de framboesa de cor vermelha, comum em sobremesas e geleias.', 0, 0.25);
INSERT INTO `items` VALUES ('Red_Raspberry_Seed', 'Semente de Framboesa Vermelha', 10, 1, 'item_standard', 1, 564, 1, '{}', 'Uma semente que pode ser plantada para cultivar framboesas vermelhas.', 0, 0.25);
INSERT INTO `items` VALUES ('Red_Sage', 'Sálvia Vermelha', 10, 1, 'item_standard', 1, 565, 1, '{}', 'Um tipo de sálvia com flores vermelhas, usada em remédios e cerimônias.', 0, 0.25);
INSERT INTO `items` VALUES ('Red_Sage_Seed', 'Semente de Sálvia Vermelha', 10, 1, 'item_standard', 1, 566, 1, '{}', 'Uma semente que pode ser plantada para cultivar sálvia vermelha.', 0, 0.25);
INSERT INTO `items` VALUES ('repeaterbarrel', 'Cano de Rifle Repetidor', 5, 1, 'item_standard', 1, 567, 1, '{}', 'Um cano de reposição para rifle repetidor, usado para melhorar precisão e desempenho.', 0, 0.25);
INSERT INTO `items` VALUES ('repeatermold', 'Molde de Rifle Repetidor', 5, 1, 'item_standard', 1, 568, 1, '{}', 'Um molde usado para fundir componentes de rifle repetidor.', 0, 0.25);
INSERT INTO `items` VALUES ('repeaterreceiver', 'Receptor de Rifle Repetidor', 5, 1, 'item_standard', 1, 569, 1, '{}', 'Receptor de reposição para rifle repetidor, abriga o mecanismo de disparo.', 0, 0.25);
INSERT INTO `items` VALUES ('repeaterrecmold', 'Molde de Receptor de Rifle Repetidor', 5, 1, 'item_standard', 1, 570, 1, '{}', 'Molde usado para fundir o receptor de rifle repetidor.', 0, 0.25);
INSERT INTO `items` VALUES ('repeaterstock', 'Coronha de Rifle Repetidor', 5, 1, 'item_standard', 1, 571, 1, '{}', 'Coronha de reposição para rifle repetidor, proporciona estabilidade e controle.', 0, 0.25);
INSERT INTO `items` VALUES ('revolverbarrel', 'Cano de Revólver', 5, 1, 'item_standard', 1, 572, 1, '{}', 'Cano de reposição para revólver, usado para melhorar precisão e desempenho.', 0, 0.25);
INSERT INTO `items` VALUES ('revolvercylinder', 'Cilindro de Revólver', 5, 1, 'item_standard', 1, 573, 1, '{}', 'Cilindro de reposição para revólver, onde ficam as munições.', 0, 0.25);
INSERT INTO `items` VALUES ('revolverhandle', 'Cabo de Revólver', 5, 1, 'item_standard', 1, 574, 1, '{}', 'Cabo de reposição para revólver, proporciona aderência e controle.', 0, 0.25);
INSERT INTO `items` VALUES ('revolvermold', 'Molde de Revólver', 5, 1, 'item_standard', 1, 575, 1, '{}', 'Molde usado para fundir componentes de revólver.', 0, 0.25);
INSERT INTO `items` VALUES ('riflebarrel', 'Cano de Rifle', 5, 1, 'item_standard', 1, 576, 1, '{}', 'Cano de reposição para rifle, usado para melhorar precisão e desempenho.', 0, 0.25);
INSERT INTO `items` VALUES ('riflemold', 'Molde de Rifle', 5, 1, 'item_standard', 1, 577, 1, '{}', 'Molde usado para fundir componentes de rifle.', 0, 0.25);
INSERT INTO `items` VALUES ('riflereceiver', 'Receptor de Rifle', 5, 1, 'item_standard', 1, 578, 1, '{}', 'Receptor de reposição para rifle, abriga o mecanismo de disparo.', 0, 0.25);
INSERT INTO `items` VALUES ('riflerecmold', 'Molde de Receptor de Rifle', 5, 1, 'item_standard', 1, 579, 1, '{}', 'Molde usado para fundir o receptor de rifle.', 0, 0.25);
INSERT INTO `items` VALUES ('riflestock', 'Coronha de Rifle', 5, 1, 'item_standard', 1, 580, 1, '{}', 'Coronha de reposição para rifle, proporciona estabilidade e controle.', 0, 0.25);
INSERT INTO `items` VALUES ('roach', 'Barata', 10, 1, 'item_standard', 0, 581, 1, '{}', 'Um pequeno inseto comumente encontrado em casas e outros ambientes.', 0, 0.25);
INSERT INTO `items` VALUES ('robberyplanning', 'Kit de Planejamento de Roubo', 20, 1, 'item_standard', 1, 582, 1, '{}', 'Um conjunto de ferramentas e materiais usados para planejar roubos.', 0, 0.25);
INSERT INTO `items` VALUES ('robin_c', 'Pisco', 20, 1, 'item_standard', 1, 583, 1, '{}', 'Um pequeno pássaro conhecido por seu peito vermelho e canto melodioso.', 0, 0.25);
INSERT INTO `items` VALUES ('rock', 'Pedra', 30, 1, 'item_standard', 0, 584, 1, '{}', 'Material mineral sólido que forma a crosta terrestre, encontrado em vários formatos.', 0, 0.25);
INSERT INTO `items` VALUES ('rollingpaper', 'Papel de Seda', 30, 1, 'item_standard', 1, 585, 1, '{}', 'Papel fino e leve usado para enrolar cigarros ou outros materiais para fumar.', 0, 0.25);
INSERT INTO `items` VALUES ('roundtable', 'Mesa Redonda', 20, 1, 'item_standard', 1, 586, 1, '{}', 'Uma mesa circular, geralmente usada para refeições ou reuniões.', 0, 0.25);
INSERT INTO `items` VALUES ('round_table', 'Mesa Redonda', 20, 1, 'item_standard', 1, 587, 1, '{}', 'Uma mesa com tampo redondo, típica para refeições ou encontros.', 0, 0.25);
INSERT INTO `items` VALUES ('rspoonb', 'Bico de Colhereiro', 20, 1, 'item_standard', 1, 588, 1, '{}', 'O bico longo e fino de um colhereiro, conhecido por seu formato e cor distintos.', 0, 0.25);
INSERT INTO `items` VALUES ('rspoonf', 'Pena de Colhereiro', 20, 1, 'item_standard', 1, 589, 1, '{}', 'Uma pena de colhereiro, frequentemente usada em artesanato e decoração.', 0, 0.25);
INSERT INTO `items` VALUES ('rubber', 'Borracha', 20, 1, 'item_standard', 0, 590, 1, '{}', 'Material flexível e elástico derivado da seiva de certas plantas ou sintetizado.', 0, 0.25);
INSERT INTO `items` VALUES ('rubbertube', 'Tubo de Borracha', 5, 1, 'item_standard', 0, 591, 1, '{}', 'Um tubo cilíndrico de borracha, usado em aplicações como encanamento ou medicina.', 0, 0.25);
INSERT INTO `items` VALUES ('salamelle', 'Carne Suína Fresca', 20, 1, 'item_standard', 1, 592, 1, '{}', 'Carne suína fresca tipo salamelle.', 0, 0.25);
INSERT INTO `items` VALUES ('salmon', 'Salmão', 10, 1, 'item_standard', 0, 593, 1, '{}', 'Salmão fresco.', 0, 0.25);
INSERT INTO `items` VALUES ('salt', 'Sal', 20, 1, 'item_standard', 1, 594, 1, '{}', 'Sal comum.', 0, 0.25);
INSERT INTO `items` VALUES ('Saltbush', 'Atriplex', 10, 1, 'item_standard', 1, 595, 1, '{}', 'Planta do gênero Atriplex.', 0, 0.25);
INSERT INTO `items` VALUES ('Saltbush_Seed', 'Semente de Atriplex', 10, 1, 'item_standard', 1, 596, 1, '{}', 'Semente da planta Atriplex.', 0, 0.25);
INSERT INTO `items` VALUES ('sandbag', 'Saco de Areia', 10, 1, 'item_standard', 1, 928, 1, '{}', 'Um saco de areia, frequentemente usado em construções.', 0, 0.25);
INSERT INTO `items` VALUES ('sandpaper', 'Lixa', 10, 1, 'item_standard', 1, 929, 1, '{}', 'Uma folha de lixa usada para alisar madeira.', 0, 0.25);
INSERT INTO `items` VALUES ('sap', 'Seiva', 20, 1, 'item_standard', 0, 597, 1, '{}', 'Seiva pegajosa.', 0, 0.25);
INSERT INTO `items` VALUES ('sarsaparilla', 'Salsaparrilha', 10, 1, 'item_standard', 1, 598, 1, '{}', 'Salsaparrilha medicinal.', 0, 0.25);
INSERT INTO `items` VALUES ('scale', 'Balança', 5, 1, 'item_standard', 1, 599, 1, '{}', 'Balança de medição', 0, 0.25);
INSERT INTO `items` VALUES ('scentg', 'Glad Perfumado', 20, 1, 'item_standard', 1, 600, 1, '{}', 'Glad perfumado', 0, 0.25);
INSERT INTO `items` VALUES ('seagullb', 'Bico de Gaivota', 20, 1, 'item_standard', 1, 601, 1, '{}', 'Bico de uma gaivota', 0, 0.25);
INSERT INTO `items` VALUES ('seagullf', 'Pena de Gaivota', 20, 1, 'item_standard', 1, 602, 1, '{}', 'Pena de uma gaivota', 0, 0.25);
INSERT INTO `items` VALUES ('secondchance', 'Segunda Chance', 10, 1, 'item_standard', 1, 603, 1, '{}', 'Oportunidade para uma segunda chance', 0, 0.25);
INSERT INTO `items` VALUES ('sheephead', 'Cabeça de Ovelha', 20, 1, 'item_standard', 1, 604, 1, '{}', 'Cabeça de uma ovelha', 0, 0.25);
INSERT INTO `items` VALUES ('shellcasing', 'Estojo de Munição', 40, 1, 'item_standard', 1, 605, 1, '{}', 'Estojo de munição vazio', 0, 0.25);
INSERT INTO `items` VALUES ('shootingtarget', 'Alvo de Tiro', 20, 1, 'item_standard', 1, 606, 1, '{}', 'Alvo para prática de tiro', 0, 0.25);
INSERT INTO `items` VALUES ('shotgunbarrel', 'Cano de Espingarda', 5, 1, 'item_standard', 1, 607, 1, '{}', 'Cano para uma espingarda', 0, 0.25);
INSERT INTO `items` VALUES ('shotgunmold', 'Molde de Espingarda', 5, 1, 'item_standard', 1, 608, 1, '{}', 'Molde para uma espingarda', 0, 0.25);
INSERT INTO `items` VALUES ('shotgunstock', 'Coronha de Espingarda', 5, 1, 'item_standard', 1, 609, 1, '{}', 'Coronha para uma espingarda', 0, 0.25);
INSERT INTO `items` VALUES ('shrimps', 'Ensopado de Camarão', 1, 1, 'item_standard', 1, 610, 1, '{}', 'Delicioso ensopado de camarão', 0, 0.25);
INSERT INTO `items` VALUES ('sidetable', 'Mesa Lateral 1', 20, 1, 'item_standard', 1, 611, 1, '{}', 'Mesa lateral funcional', 0, 0.25);
INSERT INTO `items` VALUES ('sidetablea', 'Mesa Lateral 2', 20, 1, 'item_standard', 1, 612, 1, '{}', 'Mesa lateral estilosa', 0, 0.25);
INSERT INTO `items` VALUES ('sidetableb', 'Mesa Lateral 3', 20, 1, 'item_standard', 1, 613, 1, '{}', 'Uma bela mesa lateral', 0, 0.25);
INSERT INTO `items` VALUES ('side_table', 'Mesa Lateral 1', 20, 1, 'item_standard', 1, 614, 1, '{}', 'Uma mesa lateral estilosa', 0, 0.25);
INSERT INTO `items` VALUES ('side_tablea', 'Mesa Lateral 2', 20, 1, 'item_standard', 1, 615, 1, '{}', 'Uma mesa lateral elegante', 0, 0.25);
INSERT INTO `items` VALUES ('side_tableb', 'Mesa Lateral 3', 20, 1, 'item_standard', 1, 616, 1, '{}', 'Uma mesa lateral moderna', 0, 0.25);
INSERT INTO `items` VALUES ('singlebed', 'Cama de Solteiro', 20, 1, 'item_standard', 1, 617, 1, '{}', 'Uma confortável cama de solteiro', 0, 0.25);
INSERT INTO `items` VALUES ('skullpost', 'Poste de Caveira', 20, 1, 'item_standard', 1, 618, 1, '{}', 'Um poste decorativo com caveira', 0, 0.25);
INSERT INTO `items` VALUES ('smallchest', 'Baú Pequeno', 1, 1, 'item_standard', 1, 619, 1, '{}', 'Um pequeno baú de armazenamento', 0, 0.25);
INSERT INTO `items` VALUES ('smallmcandle', 'Vela Pequena Derretida', 20, 1, 'item_standard', 1, 620, 1, '{}', 'Uma pequena vela derretida', 0, 0.25);
INSERT INTO `items` VALUES ('Small_Leather', 'Couro Pequeno', 10, 1, 'item_standard', 1, 621, 1, '{}', 'Um pequeno pedaço de couro', 0, 0.25);
INSERT INTO `items` VALUES ('SnakeSkin', 'Pele de Cobra', 20, 1, 'item_standard', 1, 622, 1, '{}', 'Uma pele de cobra', 0, 0.25);
INSERT INTO `items` VALUES ('snaket', 'Dente de Cobra', 20, 1, 'item_standard', 1, 623, 1, '{}', 'Um dente de cobra', 0, 0.25);
INSERT INTO `items` VALUES ('Snake_Poison', 'Veneno de Cobra', 10, 1, 'item_standard', 1, 624, 1, '{}', 'Veneno extraído de uma cobra', 0, 0.25);
INSERT INTO `items` VALUES ('soborno', 'Álcool Soborno', 15, 1, 'item_standard', 0, 625, 1, '{}', 'Uma garrafa de álcool Soborno', 0, 0.25);
INSERT INTO `items` VALUES ('songbird2_c', 'Pássaro Cantor Escarlate', 20, 1, 'item_standard', 1, 626, 1, '{}', 'Um belo pássaro cantor escarlate', 0, 0.25);
INSERT INTO `items` VALUES ('songbird_c', 'Pássaro Cantor', 20, 1, 'item_standard', 1, 627, 1, '{}', 'Um adorável pássaro cantor', 0, 0.25);
INSERT INTO `items` VALUES ('sparrow0_c', 'Pardal Comum', 20, 1, 'item_standard', 1, 628, 1, '{}', 'Um pardal comum', 0, 0.25);
INSERT INTO `items` VALUES ('sparrow1_c', 'Pardal', 20, 1, 'item_standard', 1, 629, 1, '{}', 'Um pardal', 0, 0.25);
INSERT INTO `items` VALUES ('sparrow2_c', 'Pardal Dourado', 20, 1, 'item_standard', 1, 630, 1, '{}', 'Um pardal dourado', 0, 0.25);
INSERT INTO `items` VALUES ('spool', 'Carretel', 10, 1, 'item_standard', 1, 930, 1, '{}', 'Um carretel vazio, geralmente usado para enrolar fios.', 0, 0.25);
INSERT INTO `items` VALUES ('squirrel_black_c', 'Esquilo Preto', 20, 1, 'item_standard', 1, 631, 1, '{}', 'Um esquilo preto', 0, 0.25);
INSERT INTO `items` VALUES ('squirrel_grey_c', 'Esquilo Cinza', 20, 1, 'item_standard', 1, 632, 1, '{}', 'Um esquilo cinza', 0, 0.25);
INSERT INTO `items` VALUES ('squirrel_red_c', 'Esquilo Vermelho', 20, 1, 'item_standard', 1, 633, 1, '{}', 'Um esquilo vermelho', 0, 0.25);
INSERT INTO `items` VALUES ('standard_table', 'Mesa Padrão', 20, 1, 'item_standard', 1, 634, 1, '{}', 'Uma mesa padrão para diversos usos.', 0, 0.25);
INSERT INTO `items` VALUES ('standingtorch', 'Tocha de Pé', 20, 1, 'item_standard', 1, 635, 1, '{}', 'Uma tocha de pé para fornecer luz.', 0, 0.25);
INSERT INTO `items` VALUES ('steak', 'Bife', 10, 1, 'item_standard', 1, 636, 1, '{}', 'Um delicioso bife para uma refeição reforçada.', 0, 0.25);
INSERT INTO `items` VALUES ('steakveg', 'Bife com Legumes', 10, 1, 'item_standard', 1, 637, 1, '{}', 'Uma refeição balanceada com bife e legumes.', 0, 0.25);
INSERT INTO `items` VALUES ('stillkit', 'Kit de Alambique', 5, 1, 'item_standard', 1, 638, 1, '{}', 'Um kit para montar um alambique e fazer destilados.', 0, 0.25);
INSERT INTO `items` VALUES ('stim', 'Estimulante para Cavalo', 2, 1, 'item_standard', 1, 639, 1, '{}', 'Um estimulante para aumentar o desempenho do cavalo.', 0, 0.25);
INSERT INTO `items` VALUES ('stolenmerch', 'Itens Roubados', 10, 1, 'item_standard', 0, 640, 1, '{}', 'Diversos itens roubados de origem duvidosa.', 0, 0.25);
INSERT INTO `items` VALUES ('stonehammer', 'Martelo de Pedra', 5, 1, 'item_standard', 1, 641, 1, '{}', 'Um martelo resistente feito de pedra.', 0, 0.25);
INSERT INTO `items` VALUES ('string', 'Barbante', 10, 1, 'item_standard', 1, 931, 1, '{}', 'Um rolo de barbante com muitos usos.', 0, 0.25);
INSERT INTO `items` VALUES ('stringy', 'Carne Fibrosa', 20, 1, 'item_standard', 1, 642, 1, '{}', 'Carne dura e fibrosa que requer cozimento prolongado.', 0, 0.25);
INSERT INTO `items` VALUES ('sugar', 'Açúcar', 20, 1, 'item_standard', 0, 643, 1, '{}', 'Uma substância doce e granulada usada para adoçar.', 0, 0.25);
INSERT INTO `items` VALUES ('sugarcaneseed', 'Semente de Cana-de-Açúcar', 10, 1, 'item_standard', 1, 644, 1, '{}', 'Sementes para plantar cana-de-açúcar.', 0, 0.25);
INSERT INTO `items` VALUES ('sugarcube', 'Cubo de Açúcar', 10, 1, 'item_standard', 1, 645, 1, '{}', 'Uma forma compacta de açúcar para uso fácil.', 0, 0.25);
INSERT INTO `items` VALUES ('sulfur', 'Enxofre', 30, 1, 'item_standard', 0, 646, 1, '{}', 'Um elemento químico amarelo usado em manufatura.', 0, 0.25);
INSERT INTO `items` VALUES ('syn', 'Sintético', 50, 1, 'item_standard', 1, 647, 1, '{}', 'Uma substância sintética usada para diversos fins.', 0, 0.25);
INSERT INTO `items` VALUES ('synpackage', 'Pacote Sintético', 10, 1, 'item_standard', 1, 648, 1, '{}', 'Um pacote contendo substâncias sintéticas.', 0, 0.25);
INSERT INTO `items` VALUES ('syringe', 'Seringa', 20, 1, 'item_standard', 1, 649, 1, '{}', 'Instrumento médico usado para injetar líquidos.', 0, 0.25);
INSERT INTO `items` VALUES ('syringecert', 'Certificado de Seringa', 10, 1, 'item_standard', 1, 651, 1, '{}', 'Certificação para o uso adequado de seringas.', 0, 0.25);
INSERT INTO `items` VALUES ('syringe_2', 'Seringa', 20, 1, 'item_standard', 1, 650, 1, '{}', 'Instrumento médico usado para injetar líquidos.', 0, 0.25);
INSERT INTO `items` VALUES ('teabag', 'Saquinho de Chá', 10, 1, 'item_standard', 1, 932, 1, '{}', 'Um saquinho de chá para preparar a xícara perfeita.', 0, 0.25);
INSERT INTO `items` VALUES ('tealeaf', 'Folha de Chá', 10, 1, 'item_standard', 1, 933, 1, '{}', 'Usada para fazer chá ou saquinhos de chá.', 0, 0.25);
INSERT INTO `items` VALUES ('tent', 'Barraca', 1, 1, 'item_standard', 1, 652, 1, '{}', 'Um abrigo portátil para acampamento ou uso temporário.', 0, 0.25);
INSERT INTO `items` VALUES ('tent2', 'Barraca de Comerciante', 20, 1, 'item_standard', 1, 653, 1, '{}', 'Uma barraca projetada especificamente para comércio.', 0, 0.25);
INSERT INTO `items` VALUES ('tent3', 'Barraca Simples', 20, 1, 'item_standard', 1, 654, 1, '{}', 'Uma barraca básica para acampamento.', 0, 0.25);
INSERT INTO `items` VALUES ('tent4', 'Toldo de Lona', 20, 1, 'item_standard', 1, 655, 1, '{}', 'Um toldo de lona para abrigo.', 0, 0.25);
INSERT INTO `items` VALUES ('tequila', 'Tequila', 10, 1, 'item_standard', 1, 656, 1, '{}', 'Uma garrafa de tequila.', 0, 0.25);
INSERT INTO `items` VALUES ('Texas_Bonnet', 'Chapéu Texas', 10, 1, 'item_standard', 1, 657, 1, '{}', 'Um chapéu tradicional do Texas.', 0, 0.25);
INSERT INTO `items` VALUES ('Texas_Bonnet_Seed', 'Semente de Chapéu Texas', 10, 1, 'item_standard', 1, 658, 1, '{}', 'Sementes para cultivar flores Chapéu Texas.', 0, 0.25);
INSERT INTO `items` VALUES ('timber', 'Madeira Serrada', 10, 1, 'item_standard', 1, 934, 1, '{}', 'Um pedaço robusto de madeira serrada.', 0, 0.25);
INSERT INTO `items` VALUES ('timbertable', 'Mesa de Madeira Serrada', 20, 1, 'item_standard', 1, 659, 1, '{}', 'Uma mesa resistente feita de madeira serrada.', 0, 0.25);
INSERT INTO `items` VALUES ('timber_table', 'Mesa de Madeira Serrada', 20, 1, 'item_standard', 1, 660, 1, '{}', 'Uma mesa feita de madeira serrada.', 0, 0.25);
INSERT INTO `items` VALUES ('tipi', 'Tenda Tipi Nativa', 20, 1, 'item_standard', 1, 661, 1, '{}', 'Uma tenda tradicional indígena americana.', 0, 0.25);
INSERT INTO `items` VALUES ('toaddesert_c', 'Sapo do Deserto', 20, 1, 'item_standard', 1, 662, 1, '{}', 'Um sapo encontrado no deserto.', 0, 0.25);
INSERT INTO `items` VALUES ('toadpoison_c', 'Sapo Venenoso', 20, 1, 'item_standard', 1, 663, 1, '{}', 'Um sapo que carrega veneno.', 0, 0.25);
INSERT INTO `items` VALUES ('toad_c', 'Sapo', 20, 1, 'item_standard', 1, 664, 1, '{}', 'Um sapo comum.', 0, 0.25);
INSERT INTO `items` VALUES ('token', 'Licença de Acampamento', 5, 1, 'item_standard', 1, 665, 1, '{}', 'Uma licença para montar acampamento.', 0, 0.25);
INSERT INTO `items` VALUES ('toolbarrel', 'Barril de Ferramentas', 20, 1, 'item_standard', 1, 666, 1, '{}', 'Um barril para armazenar ferramentas.', 0, 0.25);
INSERT INTO `items` VALUES ('tool_barrel', 'Barril de Ferramentas', 20, 1, 'item_standard', 1, 667, 1, '{}', 'Um barril usado para guardar ferramentas.', 0, 0.25);
INSERT INTO `items` VALUES ('trainkey', 'Chave de Trem', 1, 1, 'item_standard', 1, 668, 1, '{}', 'Uma chave para destrancar um trem.', 0, 0.25);
INSERT INTO `items` VALUES ('trayoffood', 'Mesa de Servir', 20, 1, 'item_standard', 1, 669, 1, '{}', 'Uma mesa usada para servir comida.', 0, 0.25);
INSERT INTO `items` VALUES ('tropicalPunchMash', 'Mosto de Ginseng', 10, 1, 'item_standard', 0, 670, 1, '{}', 'Um mosto feito de ginseng.', 0, 0.25);
INSERT INTO `items` VALUES ('tropicalPunchMoonshine', 'Moonshine de Ginseng', 10, 1, 'item_standard', 1, 671, 1, '{}', 'Moonshine infusionado com ginseng.', 0, 0.25);
INSERT INTO `items` VALUES ('trout', 'Truta', 10, 1, 'item_standard', 0, 672, 1, '{}', 'Um peixe da família das trutas.', 0, 0.25);
INSERT INTO `items` VALUES ('turkeyb', 'Bico de Peru', 20, 1, 'item_standard', 1, 673, 1, '{}', 'O bico de um peru.', 0, 0.25);
INSERT INTO `items` VALUES ('turkeyf', 'Pena de Peru', 20, 1, 'item_standard', 1, 674, 1, '{}', 'Uma pena de peru.', 0, 0.25);
INSERT INTO `items` VALUES ('TurtleShell', 'Casco de Tartaruga', 20, 1, 'item_standard', 1, 675, 1, '{}', 'O casco de uma tartaruga.', 0, 0.25);
INSERT INTO `items` VALUES ('turtlet', 'Dente de Tartaruga', 20, 1, 'item_standard', 1, 676, 1, '{}', 'Um dente extraído de uma tartaruga.', 0, 0.25);
INSERT INTO `items` VALUES ('tylenol', 'Tylenol', 10, 1, 'item_standard', 1, 677, 1, '{}', 'Um medicamento chamado Tylenol.', 0, 0.25);
INSERT INTO `items` VALUES ('undertaker1', 'Caixão', 20, 1, 'item_standard', 1, 678, 1, '{}', 'Um caixão de madeira.', 0, 0.25);
INSERT INTO `items` VALUES ('undertaker2', 'Caixão com Flores', 20, 1, 'item_standard', 1, 679, 1, '{}', 'Um caixão decorado com flores.', 0, 0.25);
INSERT INTO `items` VALUES ('unique_brad_horsesugar', 'Açúcar para Cavalo do Brad', 5, 1, 'item_standard', 1, 680, 1, '{}', 'Açúcar usado para cavalos do Brad.', 0, 0.25);
INSERT INTO `items` VALUES ('unique_horse_feed', 'Ração Especial para Cavalo', 5, 1, 'item_standard', 1, 681, 1, '{}', 'Ração para cavalos.', 0, 0.25);
INSERT INTO `items` VALUES ('vanillacake', 'Bolo de Baunilha', 10, 1, 'item_standard', 1, 935, 1, '{}', 'Um delicioso bolo sabor baunilha.', 0, 0.25);
INSERT INTO `items` VALUES ('vanillaFlower', 'Flor de Baunilha', 20, 1, 'item_standard', 0, 682, 1, '{}', 'Uma flor conhecida como baunilha.', 0, 0.25);
INSERT INTO `items` VALUES ('varnish', 'Verniz', 10, 1, 'item_standard', 1, 936, 1, '{}', 'Um acabamento típico para madeira feito de óleos e resinas.', 0, 0.25);
INSERT INTO `items` VALUES ('venison', 'Carne de Veado', 20, 1, 'item_standard', 1, 683, 1, '{}', 'Carne magra obtida de veado.', 0, 0.25);
INSERT INTO `items` VALUES ('Violet_Snowdrop', 'Gota-de-Neve Violeta', 10, 1, 'item_standard', 1, 684, 1, '{}', 'Uma delicada flor chamada Gota-de-Neve Violeta.', 0, 0.25);
INSERT INTO `items` VALUES ('Violet_Snowdrop_Seed', 'Semente de Gota-de-Neve Violeta', 10, 1, 'item_standard', 1, 685, 1, '{}', 'Sementes para cultivar Gota-de-Neve Violeta.', 0, 0.25);
INSERT INTO `items` VALUES ('vodka', 'Vodka', 10, 1, 'item_standard', 1, 686, 1, '{}', 'Uma bebida alcoólica forte conhecida como Vodka.', 0, 0.25);
INSERT INTO `items` VALUES ('Volture_Egg', 'Ovo de Urubu', 10, 1, 'item_standard', 1, 687, 1, '{}', 'Um ovo posto por um urubu.', 0, 0.25);
INSERT INTO `items` VALUES ('vulturetaxi', 'Taxidermia de Urubu', 20, 1, 'item_standard', 1, 688, 1, '{}', 'Um urubu empalhado.', 0, 0.25);
INSERT INTO `items` VALUES ('vulture_taxidermy', 'Taxidermia de Urubu', 20, 1, 'item_standard', 1, 689, 1, '{}', 'Um urubu preservado para exibição.', 0, 0.25);
INSERT INTO `items` VALUES ('washtub', 'Bacia de Lavar', 20, 1, 'item_standard', 1, 690, 1, '{}', 'Uma bacia usada para lavar roupas ou outros itens.', 0, 0.25);
INSERT INTO `items` VALUES ('water', 'Água', 15, 1, 'item_standard', 1, 691, 1, '{}', 'Água potável limpa.', 0, 0.25);
INSERT INTO `items` VALUES ('waterbarrel', 'Barril de Água', 20, 1, 'item_standard', 1, 692, 1, '{}', 'Um grande barril usado para armazenar água.', 0, 0.25);
INSERT INTO `items` VALUES ('wateringcan', 'Regador', 10, 1, 'item_standard', 1, 693, 1, '{}', 'Um recipiente em formato de jarro usado para regar plantas.', 0, 0.25);
INSERT INTO `items` VALUES ('wateringcan_dirtywater', 'Regador com Água Suja', 10, 1, 'item_standard', 1, 694, 1, '{}', 'Um regador cheio de água suja.', 0, 0.25);
INSERT INTO `items` VALUES ('wateringcan_empty', 'Regador Vazio', 10, 1, 'item_standard', 1, 695, 1, '{}', 'Um regador vazio.', 0, 0.25);
INSERT INTO `items` VALUES ('waterpump', 'Bomba de Água', 20, 1, 'item_standard', 1, 696, 1, '{}', 'Um dispositivo usado para bombear água.', 0, 0.25);
INSERT INTO `items` VALUES ('water_pump', 'Bomba da Água', 20, 1, 'item_standard', 1, 697, 1, '{}', 'Uma bomba projetada para mover água.', 0, 0.25);
INSERT INTO `items` VALUES ('wedding_chain_ring', 'Aliança de Casamento em Corrente', 10, 1, 'item_standard', 1, 937, 1, '{}', 'Uma aliança de casamento em corrente, geralmente usada assim para não ser perdida.', 0, 0.25);
INSERT INTO `items` VALUES ('wedding_ring', 'Aliança de Casamento', 10, 1, 'item_standard', 1, 938, 1, '{}', 'Uma bela aliança de casamento.', 0, 0.25);
INSERT INTO `items` VALUES ('wheat', 'Trigo', 10, 1, 'item_standard', 1, 939, 1, '{}', 'Geralmente moído para virar farinha e usado em receitas.', 0, 0.25);
INSERT INTO `items` VALUES ('wheatseed', 'Semente de Trigo', 10, 1, 'item_standard', 1, 940, 1, '{}', 'Quando plantada, cresce e vira trigo.', 0, 0.25);
INSERT INTO `items` VALUES ('whisky', 'Uísque', 10, 1, 'item_standard', 1, 698, 1, '{}', 'Uma bebida alcoólica conhecida como uísque.', 0, 0.25);
INSERT INTO `items` VALUES ('wicker', 'Vime', 10, 1, 'item_standard', 1, 941, 1, '{}', 'Um material natural feito de galhos ou juncos trançados.', 0, 0.25);
INSERT INTO `items` VALUES ('wickerbench', 'Banco de Vime', 20, 1, 'item_standard', 1, 699, 1, '{}', 'Um banco feito de vime.', 0, 0.25);
INSERT INTO `items` VALUES ('wicker_bench', 'Banco de Vime', 20, 1, 'item_standard', 1, 700, 1, '{}', 'Um banco construído com material de vime.', 0, 0.25);
INSERT INTO `items` VALUES ('wildCiderMash', 'Mosto de Amora', 10, 1, 'item_standard', 0, 701, 1, '{}', 'Amoras amassadas usadas para fazer sidra.', 0, 0.25);
INSERT INTO `items` VALUES ('wildCiderMoonshine', 'Moonshine de Amora', 10, 1, 'item_standard', 1, 702, 1, '{}', 'Moonshine caseiro feito de amoras.', 0, 0.25);
INSERT INTO `items` VALUES ('Wild_Carrot', 'Cenoura Selvagem', 10, 1, 'item_standard', 1, 703, 1, '{}', 'Um tipo de cenoura que cresce na natureza.', 0, 0.25);
INSERT INTO `items` VALUES ('Wild_Carrot_Seed', 'Semente de Cenoura Selvagem', 10, 1, 'item_standard', 1, 704, 1, '{}', 'Sementes para cultivar cenouras selvagens.', 0, 0.25);
INSERT INTO `items` VALUES ('Wild_Feverfew', 'Margarida Selvagem', 10, 1, 'item_standard', 1, 705, 1, '{}', 'Uma planta silvestre conhecida como margarida.', 0, 0.25);
INSERT INTO `items` VALUES ('Wild_Feverfew_Seed', 'Semente de Margarida Selvagem', 10, 1, 'item_standard', 1, 706, 1, '{}', 'Sementes para cultivar margaridas.', 0, 0.25);
INSERT INTO `items` VALUES ('Wild_Mint', 'Hortelã Selvagem', 10, 1, 'item_standard', 1, 707, 1, '{}', 'Um tipo de hortelã que cresce na natureza.', 0, 0.25);
INSERT INTO `items` VALUES ('Wild_Mint_Seed', 'Semente de Hortelã Selvagem', 10, 1, 'item_standard', 1, 708, 1, '{}', 'Sementes para cultivar hortelã selvagem.', 0, 0.25);
INSERT INTO `items` VALUES ('Wild_Rhubarb', 'Ruibarbo Selvagem', 10, 1, 'item_standard', 1, 709, 1, '{}', 'Uma planta de ruibarbo que cresce na natureza.', 0, 0.25);
INSERT INTO `items` VALUES ('Wild_Rhubarb_Seed', 'Semente de Ruibarbo Selvagem', 10, 1, 'item_standard', 1, 710, 1, '{}', 'Sementes para cultivar ruibarbo selvagem.', 0, 0.25);
INSERT INTO `items` VALUES ('wine', 'Vinho', 10, 1, 'item_standard', 1, 711, 1, '{}', 'Uma bebida alcoólica feita de uvas fermentadas.', 0, 0.25);
INSERT INTO `items` VALUES ('Wintergreen_Berry', 'Fruta de Wintergreen', 10, 1, 'item_standard', 1, 712, 1, '{}', 'Frutas da planta wintergreen.', 0, 0.25);
INSERT INTO `items` VALUES ('Wintergreen_Berry_Seed', 'Semente de Wintergreen', 10, 1, 'item_standard', 1, 713, 1, '{}', 'Sementes para cultivar frutas de wintergreen.', 0, 0.25);
INSERT INTO `items` VALUES ('Wisteria', 'Glicínia', 10, 1, 'item_standard', 1, 714, 1, '{}', 'Uma planta florida chamada glicínia.', 0, 0.25);
INSERT INTO `items` VALUES ('Wisteria_Seed', 'Semente de Glicínia', 10, 1, 'item_standard', 1, 715, 1, '{}', 'Sementes para cultivar glicínias.', 0, 0.25);
INSERT INTO `items` VALUES ('wojape', 'Wojape', 5, 1, 'item_standard', 1, 716, 1, '{}', 'Um molho tradicional indígena feito de frutas.', 0, 0.25);
INSERT INTO `items` VALUES ('wolfheart', 'Coração de Lobo', 20, 1, 'item_standard', 1, 717, 1, '{}', 'O coração de um lobo.', 0, 0.25);
INSERT INTO `items` VALUES ('wolfpelt', 'Pele de Lobo', 20, 1, 'item_standard', 1, 718, 1, '{}', 'A pele de um lobo.', 0, 0.25);
INSERT INTO `items` VALUES ('wolftooth', 'Dente de Lobo', 20, 1, 'item_standard', 1, 719, 1, '{}', 'Um dente extraído de um lobo.', 0, 0.25);
INSERT INTO `items` VALUES ('wood', 'Madeira Macia', 20, 1, 'item_standard', 0, 720, 1, '{}', 'Um tipo de madeira macia e fácil de trabalhar.', 0, 0.25);
INSERT INTO `items` VALUES ('woodbench', 'Banco de Madeira', 20, 1, 'item_standard', 1, 721, 1, '{}', 'Um banco feito de madeira.', 0, 0.25);
INSERT INTO `items` VALUES ('woodchair', 'Cadeira de Madeira', 20, 1, 'item_standard', 1, 722, 1, '{}', 'Uma cadeira feita de madeira.', 0, 0.25);
INSERT INTO `items` VALUES ('wooden_bench', 'Banco de Madeira', 20, 1, 'item_standard', 1, 723, 1, '{}', 'Um banco construído com madeira.', 0, 0.25);
INSERT INTO `items` VALUES ('wooden_boards', 'Tábuas de Madeira', 25, 1, 'item_standard', 0, 724, 1, '{}', 'Tábuas feitas de madeira.', 0, 0.25);
INSERT INTO `items` VALUES ('woodpeck01_c', 'Pica-pau', 20, 1, 'item_standard', 1, 725, 1, '{}', 'A pele e penas de um pica-pau.', 0, 0.25);
INSERT INTO `items` VALUES ('woodpeck02_c', 'Pica-pau 2', 20, 1, 'item_standard', 1, 726, 1, '{}', 'A pele e penas de um pica-pau.', 0, 0.25);
INSERT INTO `items` VALUES ('woodsaw', 'Serrote de Madeira', 10, 1, 'item_standard', 1, 942, 1, '{}', 'Usado para cortar madeira.', 0, 0.25);
INSERT INTO `items` VALUES ('wood_chair', 'Cadeira de Madeira', 20, 1, 'item_standard', 1, 727, 1, '{}', 'Uma cadeira feita de madeira.', 0, 0.25);
INSERT INTO `items` VALUES ('wood_plane', 'Plaina de Madeira', 10, 1, 'item_standard', 1, 943, 1, '{}', 'Uma plaina usada para dar forma à madeira.', 0, 0.25);
INSERT INTO `items` VALUES ('wool', 'Lã', 50, 1, 'item_standard', 1, 728, 1, '{}', 'Fibra obtida do velo de ovelhas.', 0, 0.25);
INSERT INTO `items` VALUES ('wrench', 'Chave Inglesa', 10, 1, 'item_standard', 1, 944, 1, '{}', 'Uma chave usada para apertar parafusos e outras coisas.', 0, 0.25);
INSERT INTO `items` VALUES ('wsnakes', 'Pele de Cascavel do Oeste', 20, 1, 'item_standard', 1, 729, 1, '{}', 'A pele de uma cascavel do oeste.', 0, 0.25);
INSERT INTO `items` VALUES ('wsnakeskin', 'Pele de Cobra-d’água', 20, 1, 'item_standard', 1, 730, 1, '{}', 'A pele de uma cobra-d’água.', 0, 0.25);
INSERT INTO `items` VALUES ('Yarrow', 'Milefólio', 10, 1, 'item_standard', 1, 731, 1, '{}', 'Uma planta florida conhecida como milefólio.', 0, 0.25);
INSERT INTO `items` VALUES ('Yarrow_Seed', 'Semente de Milefólio', 10, 1, 'item_standard', 1, 732, 1, '{}', 'Sementes para cultivar milefólio.', 0, 0.25);

-- ----------------------------
-- Table structure for items_crafted
-- ----------------------------
DROP TABLE IF EXISTS `items_crafted`;
CREATE TABLE `items_crafted`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `character_id` int NOT NULL,
  `item_id` int NOT NULL,
  `item_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'item',
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `ID`(`id` ASC) USING BTREE,
  INDEX `crafted_item_idx`(`character_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of items_crafted
-- ----------------------------
INSERT INTO `items_crafted` VALUES (1, 1, 39, 'ammorevolvernormal', '2025-07-22 14:53:42', '[]');
INSERT INTO `items_crafted` VALUES (2, 1, 209, 'consumable_raspberrywater', '2025-07-22 14:53:42', '[]');

-- ----------------------------
-- Table structure for loadout
-- ----------------------------
DROP TABLE IF EXISTS `loadout`;
CREATE TABLE `loadout`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `identifier` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `charidentifier` int NULL DEFAULT NULL,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `ammo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '{}',
  `components` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '{}',
  `dirtlevel` double NULL DEFAULT 0,
  `mudlevel` double NULL DEFAULT 0,
  `conditionlevel` double NULL DEFAULT 0,
  `rustlevel` double NULL DEFAULT 0,
  `used` tinyint NULL DEFAULT 0,
  `used2` tinyint NULL DEFAULT 0,
  `dropped` int NOT NULL DEFAULT 0,
  `comps` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `label` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `curr_inv` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'default',
  `serial_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `custom_label` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `custom_desc` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `id`(`id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of loadout
-- ----------------------------
INSERT INTO `loadout` VALUES (1, 'steam:11000010ba989c5', 1, 'WEAPON_MELEE_KNIFE', '[]', '[]', 0, 0, 0, 0, 1, 0, 0, '[]', 'Knife', 'default', '', 'Knife', NULL);

-- ----------------------------
-- Table structure for mailbox_mails
-- ----------------------------
DROP TABLE IF EXISTS `mailbox_mails`;
CREATE TABLE `mailbox_mails`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `sender_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `sender_firstname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `sender_lastname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `receiver_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `receiver_firstname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `receiver_lastname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `opened` tinyint(1) NULL DEFAULT 0,
  `received_at` datetime NULL DEFAULT current_timestamp,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of mailbox_mails
-- ----------------------------

-- ----------------------------
-- Table structure for outfits
-- ----------------------------
DROP TABLE IF EXISTS `outfits`;
CREATE TABLE `outfits`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `identifier` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `charidentifier` int NULL DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `comps` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `compTints` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of outfits
-- ----------------------------

-- ----------------------------
-- Table structure for rooms
-- ----------------------------
DROP TABLE IF EXISTS `rooms`;
CREATE TABLE `rooms`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `identifier` varchar(60) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `charidentifier` int NOT NULL,
  `key` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of rooms
-- ----------------------------

-- ----------------------------
-- Table structure for stables
-- ----------------------------
DROP TABLE IF EXISTS `stables`;
CREATE TABLE `stables`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `identifier` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `charidentifier` int NOT NULL,
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `modelname` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `type` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `status` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `xp` int NULL DEFAULT 0,
  `injured` int NULL DEFAULT 0,
  `gear` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `isDefault` int NOT NULL DEFAULT 0,
  `inventory` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of stables
-- ----------------------------

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `identifier` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `group` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'user',
  `warnings` int NULL DEFAULT 0,
  `banned` tinyint(1) NULL DEFAULT NULL,
  `banneduntil` int NULL DEFAULT 0,
  `char` int NULL DEFAULT 5,
  PRIMARY KEY (`identifier`) USING BTREE,
  UNIQUE INDEX `identifier`(`identifier` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES ('steam:11000010ba989c5', 'admin', 0, 0, 0, 5);

-- ----------------------------
-- Table structure for wagons
-- ----------------------------
DROP TABLE IF EXISTS `wagons`;
CREATE TABLE `wagons`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `identifier` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `charid` int NOT NULL,
  `selected` int NOT NULL DEFAULT 0,
  `model` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `items` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `FK_horses_characters`(`charid` ASC) USING BTREE,
  INDEX `model`(`model` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wagons
-- ----------------------------

-- ----------------------------
-- Table structure for whitelist
-- ----------------------------
DROP TABLE IF EXISTS `whitelist`;
CREATE TABLE `whitelist`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `identifier` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `status` tinyint(1) NULL DEFAULT NULL,
  `firstconnection` tinyint(1) NULL DEFAULT 1,
  `discordid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `identifier`(`identifier` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of whitelist
-- ----------------------------

SET FOREIGN_KEY_CHECKS = 1;
