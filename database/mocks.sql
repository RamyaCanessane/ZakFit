-- ZakFit : données fictives de test
-- À exécuter une seule fois, après create_tables.sql
-- Mot de passe des 3 comptes de test : ZakFit2026!
-- Les dates sont relatives au jour de l'import

SET NAMES utf8mb4;
USE zakfit;

START TRANSACTION;

-- Identifiants des utilisateurs
SET @camille = UNHEX(REPLACE('00000001-0000-4000-8000-000000000001', '-', ''));
SET @yanis = UNHEX(REPLACE('00000001-0000-4000-8000-000000000002', '-', ''));
SET @sofia = UNHEX(REPLACE('00000001-0000-4000-8000-000000000003', '-', ''));

-- Utilisateurs
INSERT INTO users
  (id, lastname_user, firstname_user, email_user, passwordHash_user,
   birthdate_user, gender_user, height_user, weight_user, healthGoal_user,
   dietPreference_user, createdAt_user)
VALUES
  (@camille, 'Martin', 'Camille', 'camille.martin@example.com', '$2b$12$A7oV.hmP0fVzTyb6mkifg.MX43rApY84p9O/Y2UrhlJXA/bUhbjzS', '1998-04-12', 'Femme', 166, 64.50, 'Perte de poids', 'Végétarien', CURDATE() - INTERVAL 30 DAY),
  (@yanis, 'Benali', 'Yanis', 'yanis.benali@example.com', '$2b$12$QsSAagLYdyw26reY.wuR5e.36R8WlcEmEXEmXkxmQraZ6Hp20kCa.', '1995-09-03', 'Homme', 181, 76.00, 'Prise de masse', 'Aucun', CURDATE() - INTERVAL 20 DAY),
  (@sofia, 'Nguyen', 'Sofia', 'sofia.nguyen@example.com', '$2b$12$xWxf4g5CB5pMU4zsjllmHO0jNV3/4yZQlSyKg/WwMIovl7PHrzQJK', '2000-01-25', 'Femme', 160, 55.20, 'Maintien', 'Sans lactose', CURDATE() - INTERVAL 10 DAY);

-- Identifiants des aliments
SET @avoine = UNHEX(REPLACE('00000002-0000-4000-8000-000000000001', '-', ''));
SET @banane = UNHEX(REPLACE('00000002-0000-4000-8000-000000000002', '-', ''));
SET @yaourt = UNHEX(REPLACE('00000002-0000-4000-8000-000000000003', '-', ''));
SET @poulet = UNHEX(REPLACE('00000002-0000-4000-8000-000000000004', '-', ''));
SET @riz = UNHEX(REPLACE('00000002-0000-4000-8000-000000000005', '-', ''));
SET @brocoli = UNHEX(REPLACE('00000002-0000-4000-8000-000000000006', '-', ''));
SET @lentilles = UNHEX(REPLACE('00000002-0000-4000-8000-000000000007', '-', ''));
SET @oeuf = UNHEX(REPLACE('00000002-0000-4000-8000-000000000008', '-', ''));
SET @amandes = UNHEX(REPLACE('00000002-0000-4000-8000-000000000009', '-', ''));
SET @saumon = UNHEX(REPLACE('00000002-0000-4000-8000-00000000000a', '-', ''));
SET @pain = UNHEX(REPLACE('00000002-0000-4000-8000-00000000000b', '-', ''));
SET @pomme = UNHEX(REPLACE('00000002-0000-4000-8000-00000000000c', '-', ''));
SET @granola = UNHEX(REPLACE('00000002-0000-4000-8000-00000000000d', '-', ''));

-- Aliments (le dernier est un aliment personnalisé)
INSERT INTO foods
  (id, name_food, caloriesPer100g_food, proteinPer100g_food,
   carbsPer100g_food, fatPer100g_food, isCustom_food, createdBy_user_id_food)
VALUES
  (@avoine, 'Flocons d''avoine', 372, 13.5, 58.7, 7.0, 0, NULL),
  (@banane, 'Banane', 89, 1.1, 22.8, 0.3, 0, NULL),
  (@yaourt, 'Yaourt nature', 61, 3.5, 4.7, 3.3, 0, NULL),
  (@poulet, 'Blanc de poulet cuit', 165, 31, 0, 3.6, 0, NULL),
  (@riz, 'Riz blanc cuit', 130, 2.7, 28.2, 0.3, 0, NULL),
  (@brocoli, 'Brocoli cuit', 35, 2.4, 7.2, 0.4, 0, NULL),
  (@lentilles, 'Lentilles cuites', 116, 9, 20.1, 0.4, 0, NULL),
  (@oeuf, 'Œuf entier', 143, 12.6, 0.7, 9.5, 0, NULL),
  (@amandes, 'Amandes', 579, 21.2, 21.6, 49.9, 0, NULL),
  (@saumon, 'Saumon cuit', 206, 22.1, 0, 12.4, 0, NULL),
  (@pain, 'Pain complet', 247, 13, 41, 3.4, 0, NULL),
  (@pomme, 'Pomme', 52, 0.3, 13.8, 0.2, 0, NULL),
  (@granola, 'Granola maison de Camille', 450, 11, 55, 20, 1, @camille);

-- Repas (les totaux sont calculés plus bas)
INSERT INTO meals
  (id, type_meal, date_meal, user_id_meal,
   totalCalories_meal, totalProtein_meal, totalCarbs_meal, totalFat_meal)
VALUES
  (UNHEX(REPLACE('00000003-0000-4000-8000-000000000001', '-', '')), 'Petit-déjeuner', CURDATE() - INTERVAL 2 DAY, @camille, 0, 0, 0, 0),
  (UNHEX(REPLACE('00000003-0000-4000-8000-000000000002', '-', '')), 'Déjeuner', CURDATE() - INTERVAL 2 DAY, @camille, 0, 0, 0, 0),
  (UNHEX(REPLACE('00000003-0000-4000-8000-000000000003', '-', '')), 'Dîner', CURDATE() - INTERVAL 2 DAY, @camille, 0, 0, 0, 0),
  (UNHEX(REPLACE('00000003-0000-4000-8000-000000000004', '-', '')), 'Petit-déjeuner', CURDATE() - INTERVAL 2 DAY, @yanis, 0, 0, 0, 0),
  (UNHEX(REPLACE('00000003-0000-4000-8000-000000000005', '-', '')), 'Déjeuner', CURDATE() - INTERVAL 2 DAY, @yanis, 0, 0, 0, 0),
  (UNHEX(REPLACE('00000003-0000-4000-8000-000000000006', '-', '')), 'Dîner', CURDATE() - INTERVAL 2 DAY, @yanis, 0, 0, 0, 0),
  (UNHEX(REPLACE('00000003-0000-4000-8000-000000000007', '-', '')), 'Petit-déjeuner', CURDATE() - INTERVAL 1 DAY, @camille, 0, 0, 0, 0),
  (UNHEX(REPLACE('00000003-0000-4000-8000-000000000008', '-', '')), 'Déjeuner', CURDATE() - INTERVAL 1 DAY, @camille, 0, 0, 0, 0),
  (UNHEX(REPLACE('00000003-0000-4000-8000-000000000009', '-', '')), 'Dîner', CURDATE() - INTERVAL 1 DAY, @camille, 0, 0, 0, 0),
  (UNHEX(REPLACE('00000003-0000-4000-8000-00000000000a', '-', '')), 'Petit-déjeuner', CURDATE() - INTERVAL 1 DAY, @yanis, 0, 0, 0, 0),
  (UNHEX(REPLACE('00000003-0000-4000-8000-00000000000b', '-', '')), 'Déjeuner', CURDATE() - INTERVAL 1 DAY, @yanis, 0, 0, 0, 0),
  (UNHEX(REPLACE('00000003-0000-4000-8000-00000000000c', '-', '')), 'Dîner', CURDATE() - INTERVAL 1 DAY, @yanis, 0, 0, 0, 0),
  (UNHEX(REPLACE('00000003-0000-4000-8000-00000000000d', '-', '')), 'Petit-déjeuner', CURDATE(), @camille, 0, 0, 0, 0),
  (UNHEX(REPLACE('00000003-0000-4000-8000-00000000000e', '-', '')), 'Déjeuner', CURDATE(), @camille, 0, 0, 0, 0),
  (UNHEX(REPLACE('00000003-0000-4000-8000-00000000000f', '-', '')), 'Petit-déjeuner', CURDATE(), @yanis, 0, 0, 0, 0),
  (UNHEX(REPLACE('00000003-0000-4000-8000-000000000010', '-', '')), 'Déjeuner', CURDATE(), @yanis, 0, 0, 0, 0),
  (UNHEX(REPLACE('00000003-0000-4000-8000-000000000011', '-', '')), 'Collation', CURDATE() - INTERVAL 1 DAY, @sofia, 0, 0, 0, 0),
  (UNHEX(REPLACE('00000003-0000-4000-8000-000000000012', '-', '')), 'Déjeuner', CURDATE(), @sofia, 0, 0, 0, 0);

-- Contenu des repas
INSERT INTO meals_foods
  (id, meal_id_mealFood, food_id_mealFood, quantity_mealFood, unit_mealFood)
VALUES
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000001', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000001', '-', '')), @granola, 50, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000002', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000001', '-', '')), @yaourt, 125, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000003', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000001', '-', '')), @banane, 120, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000004', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000002', '-', '')), @lentilles, 200, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000005', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000002', '-', '')), @riz, 100, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000006', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000002', '-', '')), @brocoli, 150, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000007', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000003', '-', '')), @oeuf, 120, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000008', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000003', '-', '')), @pain, 80, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000009', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000003', '-', '')), @pomme, 150, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-00000000000a', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000004', '-', '')), @avoine, 80, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-00000000000b', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000004', '-', '')), @banane, 120, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-00000000000c', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000004', '-', '')), @oeuf, 120, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-00000000000d', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000005', '-', '')), @poulet, 180, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-00000000000e', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000005', '-', '')), @riz, 250, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-00000000000f', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000005', '-', '')), @brocoli, 150, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000010', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000006', '-', '')), @saumon, 150, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000011', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000006', '-', '')), @riz, 200, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000012', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000006', '-', '')), @amandes, 30, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000013', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000007', '-', '')), @granola, 50, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000014', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000007', '-', '')), @yaourt, 125, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000015', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000007', '-', '')), @banane, 120, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000016', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000008', '-', '')), @lentilles, 200, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000017', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000008', '-', '')), @riz, 100, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000018', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000008', '-', '')), @brocoli, 150, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000019', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000009', '-', '')), @oeuf, 120, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-00000000001a', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000009', '-', '')), @pain, 80, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-00000000001b', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000009', '-', '')), @pomme, 150, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-00000000001c', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-00000000000a', '-', '')), @avoine, 80, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-00000000001d', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-00000000000a', '-', '')), @banane, 120, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-00000000001e', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-00000000000a', '-', '')), @oeuf, 120, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-00000000001f', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-00000000000b', '-', '')), @poulet, 180, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000020', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-00000000000b', '-', '')), @riz, 250, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000021', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-00000000000b', '-', '')), @brocoli, 150, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000022', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-00000000000c', '-', '')), @saumon, 150, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000023', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-00000000000c', '-', '')), @riz, 200, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000024', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-00000000000c', '-', '')), @amandes, 30, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000025', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-00000000000d', '-', '')), @granola, 50, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000026', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-00000000000d', '-', '')), @yaourt, 125, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000027', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-00000000000d', '-', '')), @banane, 120, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000028', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-00000000000e', '-', '')), @lentilles, 200, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000029', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-00000000000e', '-', '')), @riz, 100, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-00000000002a', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-00000000000e', '-', '')), @brocoli, 150, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-00000000002b', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-00000000000f', '-', '')), @avoine, 80, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-00000000002c', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-00000000000f', '-', '')), @banane, 120, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-00000000002d', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-00000000000f', '-', '')), @oeuf, 120, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-00000000002e', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000010', '-', '')), @poulet, 180, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-00000000002f', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000010', '-', '')), @riz, 250, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000030', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000010', '-', '')), @brocoli, 150, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000031', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000011', '-', '')), @pomme, 150, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000032', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000011', '-', '')), @amandes, 25, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000033', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000012', '-', '')), @saumon, 120, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000034', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000012', '-', '')), @riz, 150, 'g'),
  (UNHEX(REPLACE('00000007-0000-4000-8000-000000000035', '-', '')), UNHEX(REPLACE('00000003-0000-4000-8000-000000000012', '-', '')), @brocoli, 100, 'g');

-- Calcul des totaux : valeur pour 100 g x quantité / 100
UPDATE meals SET
  totalCalories_meal = (SELECT ROUND(SUM(f.caloriesPer100g_food * mf.quantity_mealFood / 100), 2)
    FROM meals_foods mf JOIN foods f ON f.id = mf.food_id_mealFood WHERE mf.meal_id_mealFood = meals.id),
  totalProtein_meal = (SELECT ROUND(SUM(f.proteinPer100g_food * mf.quantity_mealFood / 100), 2)
    FROM meals_foods mf JOIN foods f ON f.id = mf.food_id_mealFood WHERE mf.meal_id_mealFood = meals.id),
  totalCarbs_meal = (SELECT ROUND(SUM(f.carbsPer100g_food * mf.quantity_mealFood / 100), 2)
    FROM meals_foods mf JOIN foods f ON f.id = mf.food_id_mealFood WHERE mf.meal_id_mealFood = meals.id),
  totalFat_meal = (SELECT ROUND(SUM(f.fatPer100g_food * mf.quantity_mealFood / 100), 2)
    FROM meals_foods mf JOIN foods f ON f.id = mf.food_id_mealFood WHERE mf.meal_id_mealFood = meals.id);

-- Activités
INSERT INTO activities
  (id, type_activity, date_activity, duration_activity,
   caloriesBurned_activity, user_id_activity)
VALUES
  (UNHEX(REPLACE('00000004-0000-4000-8000-000000000001', '-', '')), 'Marche', CURDATE() - INTERVAL 6 DAY, 45, 180, @camille),
  (UNHEX(REPLACE('00000004-0000-4000-8000-000000000002', '-', '')), 'Yoga', CURDATE() - INTERVAL 4 DAY, 60, 190, @camille),
  (UNHEX(REPLACE('00000004-0000-4000-8000-000000000003', '-', '')), 'Cardio', CURDATE() - INTERVAL 2 DAY, 30, 260, @camille),
  (UNHEX(REPLACE('00000004-0000-4000-8000-000000000004', '-', '')), 'Marche', CURDATE(), 35, 140, @camille),
  (UNHEX(REPLACE('00000004-0000-4000-8000-000000000005', '-', '')), 'Musculation', CURDATE() - INTERVAL 5 DAY, 60, 330, @yanis),
  (UNHEX(REPLACE('00000004-0000-4000-8000-000000000006', '-', '')), 'Musculation', CURDATE() - INTERVAL 3 DAY, 75, 410, @yanis),
  (UNHEX(REPLACE('00000004-0000-4000-8000-000000000007', '-', '')), 'Cardio', CURDATE() - INTERVAL 1 DAY, 25, 270, @yanis),
  (UNHEX(REPLACE('00000004-0000-4000-8000-000000000008', '-', '')), 'Musculation', CURDATE(), 60, 340, @yanis),
  (UNHEX(REPLACE('00000004-0000-4000-8000-000000000009', '-', '')), 'Yoga', CURDATE() - INTERVAL 3 DAY, 45, 140, @sofia),
  (UNHEX(REPLACE('00000004-0000-4000-8000-00000000000a', '-', '')), 'Marche', CURDATE() - INTERVAL 1 DAY, 50, NULL, @sofia);

-- Objectifs
INSERT INTO goals
  (id, dailyCalories_goal, dailyProtein_goal, dailyCarbs_goal, dailyFat_goal,
   weeklyWorkouts_goal, weeklyMinutes_goal, dailyBurnedCalories_goal,
   createdAt_goal, user_id_goal)
VALUES
  (UNHEX(REPLACE('00000005-0000-4000-8000-000000000001', '-', '')), 1700, 90, 200, 55, 4, 180, 250, CURDATE() - INTERVAL 30 DAY, @camille),
  (UNHEX(REPLACE('00000005-0000-4000-8000-000000000002', '-', '')), 2800, 150, 350, 85, 4, 240, 350, CURDATE() - INTERVAL 20 DAY, @yanis),
  (UNHEX(REPLACE('00000005-0000-4000-8000-000000000003', '-', '')), 1900, 80, 230, 65, 3, 150, 200, CURDATE() - INTERVAL 10 DAY, @sofia);

-- Notifications
INSERT INTO notifications
  (id, type_notification, message_notification, scheduledAt_notification,
   isRead_notification, user_id_notification)
VALUES
  (UNHEX(REPLACE('00000006-0000-4000-8000-000000000001', '-', '')), 'Rappel', 'Pensez à enregistrer votre déjeuner.', TIMESTAMP(CURDATE() - INTERVAL 1 DAY, '12:30:00'), 1, @camille),
  (UNHEX(REPLACE('00000006-0000-4000-8000-000000000002', '-', '')), 'Motivation', 'Bravo, continuez vos efforts !', TIMESTAMP(CURDATE(), '18:00:00'), 0, @camille),
  (UNHEX(REPLACE('00000006-0000-4000-8000-000000000003', '-', '')), 'Rappel', 'Votre séance de musculation vous attend.', TIMESTAMP(CURDATE(), '17:30:00'), 0, @yanis),
  (UNHEX(REPLACE('00000006-0000-4000-8000-000000000004', '-', '')), 'Motivation', 'Chaque pas compte, bonne marche !', TIMESTAMP(CURDATE() - INTERVAL 1 DAY, '09:00:00'), 1, @sofia);

COMMIT;
