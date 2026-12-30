CREATE TABLE `tb_regencia_orixas` (
  `regencia_id` int NOT NULL,
  `linha_id` int NOT NULL,
  `ordem` int NOT NULL,
  PRIMARY KEY (`regencia_id`,`linha_id`),
  UNIQUE KEY `UQ_regencia_orixas_ordem` (`regencia_id`,`ordem`),
  KEY `IDX_regencia_orixas_linha` (`linha_id`),
  CONSTRAINT `FK_regencia_orixas_linha` FOREIGN KEY (`linha_id`) REFERENCES `tb_linhas` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `FK_regencia_orixas_regencia` FOREIGN KEY (`regencia_id`) REFERENCES `tb_regencias` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci