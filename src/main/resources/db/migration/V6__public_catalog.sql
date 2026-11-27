-- 系统公共菜谱（不属于任何家庭）。家庭菜谱增加来源字段，复制后各自独立修改。
-- 不改 V1–V5。

CREATE TABLE public_dish (
  id                  BIGINT AUTO_INCREMENT PRIMARY KEY,
  name                VARCHAR(64)   NOT NULL,
  category            VARCHAR(32)   NOT NULL,
  difficulty          VARCHAR(16)   NOT NULL,
  duration_minutes    INT           NOT NULL,
  default_servings    INT           NOT NULL,
  cover_url           VARCHAR(512)  NULL,
  description         VARCHAR(500)  NULL,
  tips                VARCHAR(1000) NULL,
  nutrition_override  BIT(1)        NOT NULL DEFAULT b'0',
  nutrition_kcal      DECIMAL(10,2) NULL,
  nutrition_protein   DECIMAL(10,2) NULL,
  nutrition_fat       DECIMAL(10,2) NULL,
  nutrition_carb      DECIMAL(10,2) NULL,
  active              BIT(1)        NOT NULL DEFAULT b'1',
  created_by          BIGINT        NULL,
  created_at          DATETIME(6)   NOT NULL,
  updated_at          DATETIME(6)   NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE INDEX idx_public_dish_active_cat ON public_dish (active, category);
CREATE INDEX idx_public_dish_name ON public_dish (name);

CREATE TABLE public_dish_step (
  id                      BIGINT AUTO_INCREMENT PRIMARY KEY,
  public_dish_id          BIGINT        NOT NULL,
  step_no                 INT           NOT NULL,
  content                 VARCHAR(1000) NOT NULL,
  duration_minutes        INT           NULL,
  image_url               VARCHAR(512)  NULL,
  video_url               VARCHAR(512)  NULL,
  video_cover_url         VARCHAR(512)  NULL,
  video_duration_seconds  INT           NULL,
  CONSTRAINT fk_pstep_dish FOREIGN KEY (public_dish_id) REFERENCES public_dish (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE INDEX idx_pstep_dish ON public_dish_step (public_dish_id, step_no);

CREATE TABLE public_dish_ingredient (
  id             BIGINT AUTO_INCREMENT PRIMARY KEY,
  public_dish_id BIGINT        NOT NULL,
  kind           VARCHAR(16)   NOT NULL,
  name           VARCHAR(64)   NOT NULL,
  amount         DECIMAL(10,2) NULL,
  unit           VARCHAR(16)   NULL,
  staple         BIT(1)        NOT NULL DEFAULT b'0',
  note           VARCHAR(255)  NULL,
  sort_order     INT           NOT NULL DEFAULT 0,
  CONSTRAINT fk_ping_dish FOREIGN KEY (public_dish_id) REFERENCES public_dish (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE INDEX idx_ping_dish ON public_dish_ingredient (public_dish_id, sort_order);

ALTER TABLE dish
  ADD COLUMN source_public_dish_id BIGINT NULL AFTER created_by,
  ADD CONSTRAINT fk_dish_source_public FOREIGN KEY (source_public_dish_id) REFERENCES public_dish (id) ON DELETE SET NULL;
-- 同一家庭对同一道公共菜谱只保留一份拷贝（家庭自建菜谱的来源为空，MySQL 唯一索引允许多个 NULL）。
CREATE UNIQUE INDEX uk_dish_family_public_source ON dish (family_id, source_public_dish_id);
