CREATE DATABASE IF NOT EXISTS skybooking
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE skybooking;

DROP TABLE IF EXISTS chuyen_bay;
DROP TABLE IF EXISTS tau_bay;

CREATE TABLE tau_bay (
    ma_tau_bay VARCHAR(10) NOT NULL,
    hang       VARCHAR(50) NOT NULL,
    model      VARCHAR(50) NOT NULL,
    so_ghe     INT         NOT NULL,
    PRIMARY KEY (ma_tau_bay)
);

CREATE TABLE chuyen_bay (
    ma_cb               VARCHAR(10) NOT NULL,
    diem_di             VARCHAR(30) NOT NULL,
    diem_den            VARCHAR(30) NOT NULL,
    thoi_gian_khoi_hanh DATETIME    NOT NULL,
    ma_tau_bay          VARCHAR(10) NOT NULL,
    PRIMARY KEY (ma_cb),
    CONSTRAINT fk_chuyenbay_taubay
        FOREIGN KEY (ma_tau_bay) REFERENCES tau_bay(ma_tau_bay)
);
