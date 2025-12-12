-- Users 테이블
CREATE TABLE Users (
    user_id     VARCHAR2(20)  NOT NULL,
    password    VARCHAR2(20)  NOT NULL,
    nickname    VARCHAR2(20)  NOT NULL,
    age         NUMBER        NOT NULL,
    gender      CHAR(1)       NOT NULL,
    phone       VARCHAR2(20)  NOT NULL,

    PRIMARY KEY (user_id),
    CONSTRAINT chk_gender CHECK (gender IN ('M', 'F'))
);

-- Admins 테이블
CREATE TABLE Admins (
    admin_id    VARCHAR2(20)  NOT NULL,
    password    VARCHAR2(20)  NOT NULL,
    name        VARCHAR2(20)  NOT NULL,

    PRIMARY KEY (admin_id)
);

-- Categories 테이블
CREATE TABLE Categories (
    category_code    VARCHAR2(20) NOT NULL,
    category_name    VARCHAR2(20) NOT NULL,

    PRIMARY KEY (category_code),
    CONSTRAINT chk_cat_code_fixed CHECK (category_code IN ('CH', 'CA', 'ST', 'CO'))
);

-- Restaurants 테이블
CREATE TABLE Restaurants (
    restaurant_id     NUMBER GENERATED ALWAYS AS IDENTITY,
    restaurant_name   VARCHAR2(50) NOT NULL,
    location          VARCHAR2(50) NOT NULL,
    phone             VARCHAR2(50) NOT NULL,
    category_code     VARCHAR2(20) NOT NULL,
    intro             CLOB NULL,         -- TEXT → CLOB 변경
    register_date     DATE NOT NULL,

    PRIMARY KEY (restaurant_id),
    FOREIGN KEY (category_code) REFERENCES Categories(category_code)
);

-- Reservations 테이블
CREATE TABLE Reservations (
    reservation_id     NUMBER GENERATED ALWAYS AS IDENTITY,
    user_id            VARCHAR2(20) NOT NULL,
    restaurant_id      NUMBER NOT NULL,
    reservation_time   DATE NOT NULL,        -- DATETIME → DATE
    count              NUMBER NOT NULL,
    status             VARCHAR2(20) NOT NULL,

    PRIMARY KEY (reservation_id),

    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id),

    CONSTRAINT chk_count CHECK (count >= 1),
    CONSTRAINT chk_status CHECK (status IN ('대기', '확정', '취소', '완료'))
);

-- Reviews 테이블
CREATE TABLE Reviews (
    review_id      NUMBER GENERATED ALWAYS AS IDENTITY,
    restaurant_id  NUMBER NOT NULL,
    user_id        VARCHAR2(20) NOT NULL,
    rating         NUMBER NOT NULL,
    content        VARCHAR2(500) NULL,
    created_at     DATE NOT NULL,

    PRIMARY KEY (review_id),

    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),

    CONSTRAINT chk_rating CHECK (rating BETWEEN 1 AND 5)
);

INSERT INTO Categories (category_code, category_name) VALUES ('CH', 'Chill');
INSERT INTO Categories (category_code, category_name) VALUES ('CA', 'Calm');
INSERT INTO Categories (category_code, category_name) VALUES ('ST', 'Stylish');
INSERT INTO Categories (category_code, category_name) VALUES ('CO', 'Cozy');


INSERT INTO Restaurants (restaurant_name, location, phone, category_code, intro, register_date)
VALUES ('Chill House', 'Seoul Station', '010-1111-2222', 'CH', 'A relaxing chill restaurant', SYSDATE);

INSERT INTO Restaurants (restaurant_name, location, phone, category_code, intro, register_date)
VALUES ('Calm Garden', 'Gangnam', '010-2222-3333', 'CA', 'Calm and cozy garden dining', SYSDATE);

INSERT INTO Restaurants (restaurant_name, location, phone, category_code, intro, register_date)
VALUES ('Stylish Bite', 'Hongdae', '010-3333-4444', 'ST', 'Trendy stylish place', SYSDATE);

INSERT INTO Restaurants (restaurant_name, location, phone, category_code, intro, register_date)
VALUES ('Cozy Table', 'Sinchon', '010-4444-5555', 'CO', 'Warm cozy atmosphere', SYSDATE);

