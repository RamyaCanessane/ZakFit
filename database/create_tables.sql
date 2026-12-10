-- ZakFit : création de la base et des tables (MariaDB / MySQL)

SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS zakfit
  CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE zakfit;

-- Table : users
CREATE TABLE users (
  id                  VARBINARY(16) NOT NULL,
  lastname_user       VARCHAR(50)   NOT NULL,
  firstname_user      VARCHAR(50)   NOT NULL,
  email_user          VARCHAR(100)  NOT NULL,
  passwordHash_user   VARCHAR(60)   NOT NULL,
  birthdate_user      DATE,
  gender_user         VARCHAR(20),
  height_user         INT,
  weight_user         DECIMAL(5,2),
  healthGoal_user     VARCHAR(20),
  dietPreference_user VARCHAR(30),
  createdAt_user      DATE          NOT NULL,
  CONSTRAINT pk_users PRIMARY KEY (id),
  CONSTRAINT uq_users_email_user UNIQUE (email_user),
  CONSTRAINT ck_users_gender CHECK (gender_user IN ('Homme', 'Femme', 'Autre')),
  CONSTRAINT ck_users_height CHECK (height_user > 0),
  CONSTRAINT ck_users_weight CHECK (weight_user > 0),
  CONSTRAINT ck_users_health_goal
    CHECK (healthGoal_user IN ('Perte de poids', 'Prise de masse', 'Maintien'))
);

-- Table : foods (createdBy_user_id_food est vide pour les aliments fournis par l'application)
CREATE TABLE foods (
  id                     VARBINARY(16) NOT NULL,
  name_food              VARCHAR(100)  NOT NULL,
  caloriesPer100g_food   DECIMAL(6,2)  NOT NULL,
  proteinPer100g_food    DECIMAL(5,2)  NOT NULL,
  carbsPer100g_food      DECIMAL(5,2)  NOT NULL,
  fatPer100g_food        DECIMAL(5,2)  NOT NULL,
  isCustom_food          BOOL          NOT NULL DEFAULT 0,
  createdBy_user_id_food VARBINARY(16),
  CONSTRAINT pk_foods PRIMARY KEY (id),
  CONSTRAINT fk_foods_users
    FOREIGN KEY (createdBy_user_id_food) REFERENCES users (id)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT ck_foods_calories CHECK (caloriesPer100g_food >= 0),
  CONSTRAINT ck_foods_protein CHECK (proteinPer100g_food >= 0),
  CONSTRAINT ck_foods_carbs CHECK (carbsPer100g_food >= 0),
  CONSTRAINT ck_foods_fat CHECK (fatPer100g_food >= 0),
  CONSTRAINT ck_foods_is_custom CHECK (isCustom_food IN (0, 1))
);

-- Table : meals
CREATE TABLE meals (
  id                 VARBINARY(16) NOT NULL,
  type_meal          VARCHAR(20)   NOT NULL,
  date_meal          DATE          NOT NULL,
  totalCalories_meal DECIMAL(7,2)  NOT NULL DEFAULT 0,
  totalProtein_meal  DECIMAL(6,2)  NOT NULL DEFAULT 0,
  totalCarbs_meal    DECIMAL(6,2)  NOT NULL DEFAULT 0,
  totalFat_meal      DECIMAL(6,2)  NOT NULL DEFAULT 0,
  user_id_meal       VARBINARY(16) NOT NULL,
  CONSTRAINT pk_meals PRIMARY KEY (id),
  CONSTRAINT fk_meals_users
    FOREIGN KEY (user_id_meal) REFERENCES users (id)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT ck_meals_type
    CHECK (type_meal IN ('Petit-déjeuner', 'Déjeuner', 'Dîner', 'Collation')),
  CONSTRAINT ck_meals_calories CHECK (totalCalories_meal >= 0),
  CONSTRAINT ck_meals_protein CHECK (totalProtein_meal >= 0),
  CONSTRAINT ck_meals_carbs CHECK (totalCarbs_meal >= 0),
  CONSTRAINT ck_meals_fat CHECK (totalFat_meal >= 0)
);

-- Table : activities
CREATE TABLE activities (
  id                      VARBINARY(16) NOT NULL,
  type_activity           VARCHAR(20)   NOT NULL,
  date_activity           DATE          NOT NULL,
  duration_activity       INT           NOT NULL,
  caloriesBurned_activity INT          ,
  user_id_activity        VARBINARY(16) NOT NULL,
  CONSTRAINT pk_activities PRIMARY KEY (id),
  CONSTRAINT fk_activities_users
    FOREIGN KEY (user_id_activity) REFERENCES users (id)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT ck_activities_type
    CHECK (type_activity IN ('Cardio', 'Musculation', 'Yoga', 'Marche')),
  CONSTRAINT ck_activities_duration CHECK (duration_activity > 0),
  CONSTRAINT ck_activities_calories CHECK (caloriesBurned_activity > 0)
);

-- Table : goals
CREATE TABLE goals (
  id                       VARBINARY(16) NOT NULL,
  dailyCalories_goal       INT          ,
  dailyProtein_goal        INT          ,
  dailyCarbs_goal          INT          ,
  dailyFat_goal            INT          ,
  weeklyWorkouts_goal      INT          ,
  weeklyMinutes_goal       INT          ,
  dailyBurnedCalories_goal INT          ,
  createdAt_goal           DATE          NOT NULL,
  user_id_goal             VARBINARY(16) NOT NULL,
  CONSTRAINT pk_goals PRIMARY KEY (id),
  CONSTRAINT fk_goals_users
    FOREIGN KEY (user_id_goal) REFERENCES users (id)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT ck_goals_calories CHECK (dailyCalories_goal > 0),
  CONSTRAINT ck_goals_protein CHECK (dailyProtein_goal > 0),
  CONSTRAINT ck_goals_carbs CHECK (dailyCarbs_goal > 0),
  CONSTRAINT ck_goals_fat CHECK (dailyFat_goal > 0),
  CONSTRAINT ck_goals_workouts CHECK (weeklyWorkouts_goal > 0),
  CONSTRAINT ck_goals_minutes CHECK (weeklyMinutes_goal > 0),
  CONSTRAINT ck_goals_burned CHECK (dailyBurnedCalories_goal > 0)
);

-- Table : notifications
CREATE TABLE notifications (
  id                       VARBINARY(16) NOT NULL,
  type_notification        VARCHAR(20)   NOT NULL,
  message_notification     VARCHAR(255)  NOT NULL,
  scheduledAt_notification DATETIME      NOT NULL,
  isRead_notification      BOOL          NOT NULL DEFAULT 0,
  user_id_notification     VARBINARY(16) NOT NULL,
  CONSTRAINT pk_notifications PRIMARY KEY (id),
  CONSTRAINT fk_notifications_users
    FOREIGN KEY (user_id_notification) REFERENCES users (id)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT ck_notifications_type
    CHECK (type_notification IN ('Rappel', 'Motivation')),
  CONSTRAINT ck_notifications_is_read CHECK (isRead_notification IN (0, 1))
);

-- Table : meals_foods (association entre repas et aliments)
CREATE TABLE meals_foods (
  id                VARBINARY(16) NOT NULL,
  meal_id_mealFood  VARBINARY(16) NOT NULL,
  food_id_mealFood  VARBINARY(16) NOT NULL,
  quantity_mealFood DECIMAL(7,2)  NOT NULL,
  unit_mealFood     VARCHAR(10)   NOT NULL,
  CONSTRAINT pk_meals_foods PRIMARY KEY (id),
  CONSTRAINT uq_meals_foods UNIQUE (meal_id_mealFood, food_id_mealFood),
  CONSTRAINT fk_meals_foods_meals
    FOREIGN KEY (meal_id_mealFood) REFERENCES meals (id)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT fk_meals_foods_foods
    FOREIGN KEY (food_id_mealFood) REFERENCES foods (id)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT ck_meals_foods_quantity CHECK (quantity_mealFood > 0),
  CONSTRAINT ck_meals_foods_unit CHECK (unit_mealFood IN ('g', 'unité'))
);
