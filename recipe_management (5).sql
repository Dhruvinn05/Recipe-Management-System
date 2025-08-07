-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 24, 2024 at 08:48 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `recipe_management`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_dishes_by_ingredients` (IN `ingredient_list` TEXT)   BEGIN
    -- Create a temporary table to store ingredients
    CREATE TEMPORARY TABLE temp_ingredients (
        ingredient TEXT
    );

    -- Insert ingredients into the temporary table
    INSERT INTO temp_ingredients (ingredient)
    SELECT TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(ingredient_list, ',', numbers.n), ',', -1)) AS ingredient
    FROM (SELECT 1 n UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10) numbers
    WHERE CHAR_LENGTH(ingredient_list) - CHAR_LENGTH(REPLACE(ingredient_list, ',', '')) >= numbers.n - 1;

    -- Retrieve dishes with the specified ingredients (static query)
    SELECT Dish_Name, Food_type, ingredients, Recipe
    FROM veg
    WHERE EXISTS (
        SELECT 1
        FROM temp_ingredients t
        WHERE veg.ingredients LIKE CONCAT('%', t.ingredient, '%')
    );

    -- Drop the temporary table
    DROP TEMPORARY TABLE temp_ingredients;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `SearchDish` (IN `f_name` VARCHAR(255))   BEGIN
    -- Check if the dish exists in the veg table
    IF EXISTS (SELECT 1 FROM veg WHERE Dish_name = f_name) THEN
        SELECT Dish_Name, Ingredients, Recipe
        FROM veg
        WHERE Dish_Name = f_name;
    END IF;

    -- Check if the dish exists in the non_veg table
    IF EXISTS (SELECT 1 FROM non_veg WHERE Dish_name = f_name) THEN
        SELECT Dish_Name, Ingredient, Recipe
        FROM non_veg
        WHERE Dish_Name = f_name;
    END IF;

    -- Check if the dish exists in the dessert table
    IF EXISTS (SELECT 1 FROM dessert WHERE dessert_name = f_name) THEN
        SELECT dessert_name AS Dish_Name,Ingrdients, Recipe
        FROM dessert
        WHERE dessert_name = f_name;
    END IF;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `dessert`
--

CREATE TABLE `dessert` (
  `Dessert_name` varchar(50) NOT NULL,
  `Ingrdients` text NOT NULL,
  `Recipe` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dessert`
--

INSERT INTO `dessert` (`Dessert_name`, `Ingrdients`, `Recipe`) VALUES
('Rasgulla', 'milk\r\nlemon juice\r\nvinegar\r\nsugar\r\nwater\r\ncardamom pods\r\nrose water', '1. Prepare the Chhena (Cottage Cheese):\r\n   - Boil the milk in a large pot. Once it starts boiling, reduce the heat to low and add the lemon juice or vinegar gradually, stirring gently until the milk curdles and separates into curds and whey.\r\n   - Turn off the heat and let it sit for a minute. Then, strain the curds using a cheesecloth or muslin cloth, and rinse under cold water to remove the sourness. Squeeze out excess water gently.\r\n\r\n2. Knead the Chhena:\r\n   - Transfer the chhena to a flat surface and knead it gently with the heel of your hand for about 7-10 minutes until it becomes smooth and soft. This step is crucial for soft rasgullas.\r\n   - Divide the dough into small portions and roll them into smooth, crack-free balls.\r\n\r\n3. Prepare the Sugar Syrup:\r\n   - In a large pot, mix sugar and water, and bring it to a boil. Add the cardamom pods if using. Stir until the sugar dissolves completely.\r\n   - Once the syrup is boiling, gently add the chhena balls into the syrup. Cover the pot with a lid and cook on medium heat for about 15-20 minutes. The rasgullas will expand and double in size as they cook.\r\n\r\n4. Cool and Flavor:\r\n   - After cooking, remove the pot from heat and allow the rasgullas to cool in the syrup.\r\n   - Once cooled, you can add rose water or kewra water for additional flavor.\r\n\r\n5. Serve:\r\n   - Serve the rasgullas chilled, garnished with a bit of syrup.'),
('Rasmalai', 'milk\r\nlemon juice\r\nvinegar\r\nsugar\r\nwater\r\nsaffron strands\r\ncardamom powder\r\nalmonds\r\npistachios', '1. Prepare the Rasgullas:\r\n   - Boil the Milk: Boil 1 liter of milk in a large pot. Once it boils, reduce the heat and add lemon juice or vinegar gradually, stirring gently until the milk curdles and separates into curds and whey.\r\n   - Strain the Chhena: Strain the curds using a cheesecloth or muslin cloth, rinse under cold water, and squeeze out excess water gently.\r\n   - Knead the Chhena: Knead the chhena on a flat surface until smooth and soft (about 7-10 minutes). Form small, smooth balls with no cracks.\r\n   - Cook the Rasgullas: Boil 1 cup of sugar in 4 cups of water to make syrup. Add the chhena balls to the boiling syrup, cover, and cook for 15-20 minutes until they double in size. Let them cool.\r\n\r\n2. Prepare the Rabri:\r\n   - Boil the Milk: Boil 1 liter of milk in a heavy-bottomed pan. Once it comes to a boil, reduce the heat and simmer, stirring    frequently, until it reduces to half its original volume.\r\n   - Add Flavorings: Add sugar, saffron strands, cardamom powder, and chopped nuts. Stir well and let it simmer for another 5-7 minutes. Let it cool slightly.\r\n\r\n3. Assemble the Rasmalai:\r\n   - Squeeze the Rasgullas: Gently squeeze the cooled rasgullas to remove excess sugar syrup.\r\n   - Soak in Rabri: Add the squeezed rasgullas to the warm rabri and let them soak for at least 1-2 hours.\r\n\r\n4. Serve:\r\n   - Serve chilled, garnished with more chopped nuts and a few saffron strands.');

-- --------------------------------------------------------

--
-- Table structure for table `favourites`
--

CREATE TABLE `favourites` (
  `Dish_Name` varchar(30) NOT NULL,
  `Food_Type` varchar(30) NOT NULL,
  `Ingredient` text NOT NULL,
  `Recipe` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `favourites`
--

INSERT INTO `favourites` (`Dish_Name`, `Food_Type`, `Ingredient`, `Recipe`) VALUES
('Bruschetta', 'Italian', 'baguette\r\ncherry\r\ngrape tomatoes\r\ngarlic\r\nolive oil \r\nbasil\r\nSalt\r\nblack pepper\r\nBalsamic glaze', '1. Prepare Bread:\r\n   - Preheat your oven to 400°F (200°C).\r\n   - Place baguette slices on a baking sheet. Brush lightly with olive oil.\r\n   - Toast in the oven for 5-7 minutes, or until golden and crispy.\r\n\r\n2. Prepare Topping:\r\n   - In a bowl, combine diced tomatoes, minced garlic, olive oil, chopped basil, salt, and pepper.\r\n\r\n3. Assemble Bruschetta:\r\n   - Spoon the tomato mixture onto the toasted baguette slices.\r\n\r\n4. Optional Garnish:\r\n   - Drizzle with balsamic glaze if desired.\r\n\r\n5. Serve:\r\n   - Serve immediately.'),
('Chhole bhature', 'Punjabi', 'Chhole\r\nonion\r\ntomatoes\r\nginger-garlic paste\r\ngreen chili\r\ncumin seeds\r\nturmeric powder\r\nred chili powder\r\ncoriander powder\r\ngaram masala\r\nchole masala\r\nSalt\r\noil\r\ncoriander\r\n\r\nBhature (Fried Bread) Ingredients:\r\n- 2 cups all-purpose flour (maida)\r\n- 1/4 cup yogurt\r\n- 1 tbsp semolina (sooji)\r\n- 1/2 tsp baking powder\r\n- 1/2 tsp sugar\r\n- Salt to taste\r\n- Water, as needed\r\n- Oil for frying\r\n\r\nSteps:\r\n', 'For Chhole:\r\n\r\n1. Cook chhole: Boil soaked chhole until tender. Drain and set aside.\r\n\r\n2. Prepare Masala: Heat oil, add cumin seeds. Sauté onions until golden. Add ginger-garlic paste and green chili, cook for a minute.\r\n\r\n3. Add Spices and Tomatoes: Add turmeric, red chili powder, coriander powder, and pureed tomatoes. Cook until oil separates from the masala.\r\n\r\n4. Combine chhole: Add cooked chhole and some water if needed. Simmer for 15 minutes. Stir in garam masala and chole masala (if using). Garnish with fresh coriander.\r\n\r\nFor Bhature:\r\n\r\n1. Make Dough: Mix flour, yogurt, semolina, baking powder, sugar, and salt. Add water gradually to make a soft, elastic dough. Let it rest for 2 hours.\r\n\r\n2. Shape Bhature: Divide dough into small balls. Roll each ball into a round, flat disc.\r\n\r\n3. Fry Bhature: Heat oil in a pan. Fry each disc until puffed and golden brown on both sides.\r\n\r\n4. Serve: Serve hot bhature with chhole.'),
('Dhokla', 'Gujarati', 'besan\r\nsooji\r\nginger-green chili paste\r\nlemon juice\r\nsugar\r\nturmeric powder\r\nSalt to taste\r\nwater\r\nEno fruit salt or baking soda\r\n', 'Make Batter: Mix besan, semolina, ginger-green chili paste, lemon juice, sugar, turmeric, salt, and water to a smooth batter. Let it rest for 10 minutes.\r\n\r\nAdd Eno: Just before steaming, add Eno or baking soda to the batter and mix gently.\r\n\r\nSteam: Pour the batter into a greased plate or thali and steam for 15-20 minutes until a toothpick comes out clean.\r\n\r\nPrepare Tempering: Heat oil, add mustard seeds, green chilies, hing, and curry leaves. Add water and sugar, and let it boil.\r\n\r\nFinish: Pour the tempering over the steamed dhokla. Cut into pieces.\r\n\r\nServe: Serve warm with chutney.'),
('Dosa', 'South-Indian', 'rice\r\nurad dal\r\nfenugreek seeds (optional)\r\nSalt\r\nOil', '\r\n1. Soak Ingredients:\r\n   Soak rice, urad dal, and fenugreek seeds in water separately for 4-6 hours.\r\n\r\n2. Grind to Batter:\r\n   Drain the water and grind the rice and urad dal separately into a smooth paste, \r\n   adding water as needed.\r\n   Mix both pastes together in a large bowl, adding salt to taste.\r\n   The consistency should be like a thick pancake batter.\r\n\r\n3. Ferment the Batter:\r\n   Cover the bowl and let the batter ferment overnight or for 8-12 hours in a warm \r\n   place.\r\n\r\n4. Prepare the Dosa:\r\n   Heat a non-stick or cast-iron pan on medium heat.\r\n   Pour a ladleful of batter onto the center of the pan and spread it out in a \r\n   circular motion to form a thin layer.\r\n   Drizzle a little oil or ghee around the edges.\r\n\r\n5. Cook:\r\n   Cook until the edges start to lift, and the bottom turns golden brown. Flip if \r\n   needed (for softer dosa).\r\n   Cook for another minute, then remove from the pan.\r\n\r\n6. Serve:\r\n   Serve hot with chutney, sambar, or any filling of your choice.'),
('Fafda', 'Gujarati', 'besan\r\najwain\r\nturmeric powder\r\nA pinch of baking soda\r\noil\r\nSalt to taste\r\nWater, as needed\r\nOil for deep frying', 'Make Dough: In a bowl, mix besan, ajwain, turmeric, baking soda, salt, and oil. Gradually add water to make a firm, smooth dough. Knead well.\r\n\r\nShape Fafda: Take a small portion of the dough and roll it into a ball. Flatten it and stretch it into a thin, long strip using your palms.\r\n\r\nFry Fafda: Heat oil in a deep pan. Fry the shaped fafda strips on medium heat until they are crispy and golden brown.\r\n\r\nDrain: Remove from oil and drain on paper towels.\r\n\r\nServe: Serve hot with chutney and fried green chilies.'),
('Jalebi', 'Gujarati', 'maida\r\ncornflour\r\nturmeric powder\r\nbaking soda\r\nyogurt\r\nWater\r\nsugar\r\nsaffron strands\r\nlemon juice\r\nGhee\r\n', '1. Make Batter: Mix all-purpose flour, cornflour, turmeric powder, baking soda, and yogurt. Add water gradually to make a smooth, thick batter. Let it ferment for 4-5 hours.\r\n\r\n2. Prepare Sugar Syrup: Boil sugar and water until the syrup is sticky but not too thick. Add saffron or cardamom powder and lemon juice. Keep warm.\r\n\r\n3. Shape Jalebis: Pour the batter into a piping bag or squeeze bottle. Heat ghee/oil in a pan. Pipe the batter in circular shapes directly into the hot oil.\r\n\r\n4. Fry Jalebis: Fry until they are golden and crisp.\r\n\r\n5. Dip in Syrup: Immediately soak the fried jalebis in warm sugar syrup for a few seconds. Remove and let them drain.\r\n\r\n6. Serve: Serve warm and enjoy your crispy, syrupy Jalebis!'),
('Kheer', 'Bengali', 'basmati rice\r\nmilk\r\nsugar\r\nnuts\r\nalmonds \r\ncashews\r\npistachios\r\ncardamom powder\r\nghee\r\nsaffron strands\r\nRaisins', '1. Prepare Rice: Rinse the basmati rice and soak it in water for 30 minutes. Drain.\r\n\r\n2. Cook Rice: Heat ghee in a pan, add the soaked rice, and sauté for a couple of minutes.\r\n\r\n3. Add Milk: Pour in the milk and bring it to a boil. Reduce heat and simmer, stirring occasionally, until the rice is cooked and the milk thickens (about 20-25 minutes).\r\n\r\n4. Add Sugar and Flavorings: Stir in sugar, cardamom powder, and saffron (if using). Cook for another 5 minutes.\r\n\r\n5. Add Nuts and Raisins: Add chopped nuts and raisins. Cook for an additional 5 minutes.\r\n\r\n6. Serve: Serve warm or chilled.'),
('Spring roll', 'Chinese', 'cabbage\r\ncarrots\r\nbean sprouts\r\nmushrooms\r\nsoya sauce\r\nhoisin sauce\r\nsesame oil\r\ngarlic\r\nginger\r\nSalt\r\npepper\r\nSpring roll wrappers\r\nOil', '1. Prepare Filling: Heat sesame oil in a pan. Add minced garlic and ginger, sauté for a minute. Add cabbage, carrots, bean sprouts, and mushrooms. Stir-fry for 3-4 minutes.\r\n\r\n2. Season Filling: Add soy sauce, hoisin sauce (if using), salt, and pepper. Cook for another 2 minutes. Remove from heat and let the filling cool.\r\n\r\n3. Assemble Rolls: Place a spring roll wrapper on a flat surface. Add a spoonful of filling to the center. Fold the sides over the filling and roll tightly from the bottom.\r\n\r\n4. Seal Rolls: Seal the edge with a little water or cornstarch slurry.\r\n\r\n5. Heat Oil: Heat oil in a pan or deep fryer to 350°F (175°C).\r\n\r\n6. Fry Rolls: Fry the rolls in batches until golden brown and crispy, about 3-4 minutes per side.\r\n\r\n7. Drain and Serve: Drain on paper towels. Serve hot with dipping sauce (like sweet and sour sauce or soy sauce).');

-- --------------------------------------------------------

--
-- Table structure for table `login_log`
--

CREATE TABLE `login_log` (
  `login_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `insertAt` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `login_log`
--

INSERT INTO `login_log` (`login_id`, `user_id`, `insertAt`) VALUES
(9, 3, '2024-08-23 14:16:20'),
(10, 3, '2024-08-24 09:11:12'),
(11, 3, '2024-08-24 09:15:33'),
(12, 4, '2024-08-24 09:15:33'),
(14, 5, '2024-08-24 11:12:12');

-- --------------------------------------------------------

--
-- Table structure for table `non_veg`
--

CREATE TABLE `non_veg` (
  `Dish_Name` varchar(30) NOT NULL,
  `Food_Type` varchar(30) NOT NULL,
  `Ingredient` text NOT NULL,
  `Recipe` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `non_veg`
--

INSERT INTO `non_veg` (`Dish_Name`, `Food_Type`, `Ingredient`, `Recipe`) VALUES
('Kung Pao Chicken', 'Chinese', 'chicken breasts\r\npeanuts\r\nbell pepper\r\nzucchini\r\nred chilies\r\ncloves garlic\r\nginger\r\ngreen onions\r\nvegetable oil\r\nsesame oil\r\nsoy sauce\r\ndark soy sauce\r\nhoisin sauce\r\nrice vinegar\r\nsugar\r\ncornstarch\r\nwater', '1. Prepare the Sauce:\r\n   - In a small bowl, mix together soy sauce, dark soy sauce, hoisin sauce, rice vinegar, sugar, cornstarch, and water. Set aside.\r\n\r\n2. Cook the Chicken:\r\n   - Heat 1 tablespoon of vegetable oil in a large pan or wok over medium-high heat. Add the diced chicken and cook until browned and cooked through. Remove from the pan and set aside.\r\n\r\n3. Sauté Vegetables:\r\n   - In the same pan, add the remaining vegetable oil and sesame oil. Add the dried red chilies, minced garlic, and ginger. Stir-fry for a few seconds until fragrant.\r\n\r\n4. Add Vegetables and Chicken:\r\n   - Add the diced bell pepper, zucchini (if using), and green onions. Stir-fry for 2-3 minutes until the vegetables are slightly tender but still crisp. Return the cooked chicken to the pan.\r\n\r\n5. Combine with Sauce:\r\n   - Pour the prepared sauce over the chicken and vegetables. Stir well to coat everything evenly. Cook for another 2-3 minutes until the sauce thickens and everything is well combined.\r\n\r\n6. Add Peanuts:\r\n   - Add the roasted peanuts and mix well.\r\n\r\n7. Serve:\r\n   - Serve hot with steamed rice or noodles.'),
('Kofte', 'Turkey', 'beef\r\nonion\r\ncloves garlic\r\nparsley\r\nground cumin\r\nground coriander\r\npaprika\r\nground cinnamon\r\nsalt\r\nblack pepper\r\nbreadcrumbs\r\negg\r\nvegetable oil\r\ntomato sauce\r\nonion\r\ncloves garlic\r\nground cumin\r\npaprika\r\nSalt', '1. Prepare the Meat Mixture:\r\n   - In a large bowl, combine the ground meat, chopped onion, minced garlic, parsley, cumin, coriander, paprika, cinnamon (if using), salt, and black pepper. \r\n   - Add breadcrumbs and egg if using, and mix until everything is well combined.\r\n\r\n2. Shape the Kofte:\r\n   - With your hands, shape the mixture into small meatballs or oval shapes, about the size of a golf ball.\r\n\r\n3. Cook the Kofte:\r\n   - Heat vegetable oil in a large skillet over medium heat. Add the kofte in batches and cook, turning occasionally, until browned on all sides and cooked through, about 8-10 minutes. Remove from the skillet and set aside.\r\n\r\n4. Prepare the Sauce (Optional):\r\n   - In the same skillet, add the chopped onion and garlic. Sauté until softened.\r\n   - Add tomato sauce or pureed tomatoes, cumin, paprika, salt, and pepper. Cook for 5-7 minutes until the sauce thickens slightly.\r\n\r\n5. Combine and Serve:\r\n   - Add the cooked kofte to the sauce and simmer for a few minutes until they are heated through and coated in the sauce.\r\n   - Serve hot with rice, bread, or as a side dish.');

-- --------------------------------------------------------

--
-- Table structure for table `search_history`
--

CREATE TABLE `search_history` (
  `Dish_Name` varchar(50) NOT NULL,
  `date_time` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `user_id` int(10) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `isLogin` int(11) NOT NULL DEFAULT 0,
  `isActive` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`user_id`, `username`, `password`, `isLogin`, `isActive`) VALUES
(4, 'raghu', '81dc9bdb52d04dc20036dbd8313ed055', 1, 1),
(5, 'dhruv', 'c4ca4238a0b923820dcc509a6f75849b', 1, 1);

--
-- Triggers `user`
--
DELIMITER $$
CREATE TRIGGER `after_Update` AFTER UPDATE ON `user` FOR EACH ROW BEGIN
INSERT INTO login_log(user_id) values(OLD.user_id);
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `veg`
--

CREATE TABLE `veg` (
  `Dish_Name` varchar(30) NOT NULL,
  `Food_Type` varchar(30) NOT NULL,
  `Ingredients` text NOT NULL,
  `Recipe` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `veg`
--

INSERT INTO `veg` (`Dish_Name`, `Food_Type`, `Ingredients`, `Recipe`) VALUES
('Dhokla', 'Gujarati', 'besan\r\nsooji\r\nginger-green chili paste\r\nlemon juice\r\nsugar\r\nturmeric powder\r\nSalt to taste\r\nwater\r\nEno fruit salt or baking soda\r\n', 'Make Batter: Mix besan, semolina, ginger-green chili paste, lemon juice, sugar, turmeric, salt, and water to a smooth batter. Let it rest for 10 minutes.\r\n\r\nAdd Eno: Just before steaming, add Eno or baking soda to the batter and mix gently.\r\n\r\nSteam: Pour the batter into a greased plate or thali and steam for 15-20 minutes until a toothpick comes out clean.\r\n\r\nPrepare Tempering: Heat oil, add mustard seeds, green chilies, hing, and curry leaves. Add water and sugar, and let it boil.\r\n\r\nFinish: Pour the tempering over the steamed dhokla. Cut into pieces.\r\n\r\nServe: Serve warm with chutney.'),
('Fafda', 'Gujarati', 'besan\r\najwain\r\nturmeric powder\r\nA pinch of baking soda\r\noil\r\nSalt to taste\r\nWater, as needed\r\nOil for deep frying', 'Make Dough: In a bowl, mix besan, ajwain, turmeric, baking soda, salt, and oil. Gradually add water to make a firm, smooth dough. Knead well.\r\n\r\nShape Fafda: Take a small portion of the dough and roll it into a ball. Flatten it and stretch it into a thin, long strip using your palms.\r\n\r\nFry Fafda: Heat oil in a deep pan. Fry the shaped fafda strips on medium heat until they are crispy and golden brown.\r\n\r\nDrain: Remove from oil and drain on paper towels.\r\n\r\nServe: Serve hot with chutney and fried green chilies.'),
('Thepla', 'Gujarati', 'wheat flour\r\nbesan\r\nmethi leaves chopped\r\nturmeric powder\r\nred chili powder\r\ncumin seeds\r\ncoriander powder\r\nginger-green chili paste\r\nyogurt\r\noil\r\nSalt to taste\r\nWater', 'Mix Ingredients: In a bowl, combine wheat flour, besan, chopped methi leaves, turmeric, red chili powder, cumin seeds, coriander powder, ginger-chili paste, yogurt, and salt.\r\n\r\nKnead Dough: Add oil and knead into a soft dough, adding water as needed. Let it rest for 10-15 minutes.\r\n\r\nRoll Theplas: Divide the dough into small balls. Roll each ball into a thin, round thepla using a rolling pin.\r\n\r\nCook Theplas: Heat a tawa (griddle) and cook each thepla on medium heat, applying oil on both sides, until golden brown spots appear.\r\n\r\nServe: Serve hot with yogurt, pickle, or chutney.'),
('Ghari', 'Gujarati', 'maida\r\nsooji\r\nghee\r\nWater\r\nOil\r\nmawa\r\nsugar\r\ndry fruits\r\ncardamom powder', 'Make Dough: Mix maida, semolina, and ghee. Add water gradually to form a smooth, stiff dough. Let it rest for 15 minutes.\r\n\r\nPrepare Filling: In a pan, roast khoya until it turns slightly golden. Let it cool, then mix in powdered sugar, chopped dry fruits, and cardamom powder.\r\n\r\nShape Ghari: Divide the dough into small balls. Roll each ball into a small disc, place some filling in the center, and fold the edges to seal it into a round shape.\r\n\r\nFry Ghari: Heat oil and deep fry the gharis on medium heat until they are golden brown. Drain excess oil.\r\n\r\nCoat with Ghee and Sugar: Once slightly cooled, brush the gharis with melted ghee and dust them with powdered sugar.\r\n\r\nServe: Serve the gharis at room temperature.'),
('Jalebi', 'Gujarati', 'maida\r\ncornflour\r\nturmeric powder\r\nbaking soda\r\nyogurt\r\nWater\r\nsugar\r\nsaffron strands\r\nlemon juice\r\nGhee\r\n', '1. Make Batter: Mix all-purpose flour, cornflour, turmeric powder, baking soda, and yogurt. Add water gradually to make a smooth, thick batter. Let it ferment for 4-5 hours.\r\n\r\n2. Prepare Sugar Syrup: Boil sugar and water until the syrup is sticky but not too thick. Add saffron or cardamom powder and lemon juice. Keep warm.\r\n\r\n3. Shape Jalebis: Pour the batter into a piping bag or squeeze bottle. Heat ghee/oil in a pan. Pipe the batter in circular shapes directly into the hot oil.\r\n\r\n4. Fry Jalebis: Fry until they are golden and crisp.\r\n\r\n5. Dip in Syrup: Immediately soak the fried jalebis in warm sugar syrup for a few seconds. Remove and let them drain.\r\n\r\n6. Serve: Serve warm and enjoy your crispy, syrupy Jalebis!'),
('Khaman', 'Gujarati', 'besan\r\nsooji\r\nlemon juice\r\nsugar\r\nbaking soda\r\nginger-green chili paste\r\nturmeric powder\r\nSalt\r\nwater\r\noil\r\nmustard seeds\r\ngreen chilies, slit\r\nhing\r\nCurry leaves\r\nCoriander leaves\r\ncoconut\r\n\r\n', '1. Make Batter: Mix besan, semolina, lemon juice, sugar, turmeric, ginger-chili paste, salt, and water to a smooth batter. Rest for 10 minutes.\r\n\r\n2. Add Eno: Stir in Eno/baking soda, mix gently.\r\n\r\n3. Steam: Pour into a greased plate, steam for 15-20 minutes.\r\n\r\n4. Temper: Heat oil, add mustard seeds, green chilies, hing, curry leaves, water, and sugar.\r\n\r\n5. Finish: Pour tempering over the steamed khaman. Garnish with coriander and coconut.\r\n\r\n6. Serve: Cut into pieces and enjoy with chutney.'),
('Undhiyu', 'Gujarati', 'potatoes\r\nsweet potatoes\r\ngreen beans\r\npeas\r\nmethi\r\ncoconut\r\ncoriander leaves\r\nginger-green chili paste\r\nlemon juice\r\nsugar\r\nturmeric powder\r\nred chili powder\r\ncoriander-cumin powder\r\nSalt\r\noil\r\najwain', '1. Prepare Vegetables: Cut mixed vegetables into medium-sized pieces. Set aside.\r\n\r\n2. Make Masala: In a bowl, mix grated coconut, coriander leaves, ginger-green chili paste, lemon juice, sugar, turmeric, red chili powder, coriander-cumin powder, and salt.\r\n\r\n3. Stuff Vegetables: Stuff the masala into the vegetables or mix it with them.\r\n\r\n4. Cook Vegetables: Heat oil in a large pan, add ajwain. Add the stuffed vegetables and cook on low heat, covered, until they are tender. Stir occasionally.\r\n\r\n5. Add Muthiyas: If using, add methi muthiyas to the vegetables and cook for a few more minutes.\r\n\r\n6. Serve: Garnish with fresh coriander and serve hot with puris or rice.'),
('aloo-tikki', 'Punjabi', 'potatoes\r\nboiled peas\r\nginger-green chili paste\r\ncumin seeds\r\nred chili powder\r\ngaram masala\r\ncoriander leaves\r\nSalt\r\noil\r\nbreadcrumbs', '1. Prepare Mixture: In a bowl, mix mashed potatoes, boiled peas, ginger-green chili paste, cumin seeds, red chili powder, garam masala, coriander leaves, and salt. Add breadcrumbs if the mixture is too soft.\r\n\r\n2. Shape Tikkis: Divide the mixture into small portions and shape them into round patties or discs.\r\n\r\n3. Fry Tikkis: Heat oil in a pan. Fry the tikkis on medium heat until they are golden brown and crisp on both sides.\r\n\r\n4. Serve: Serve hot with green chutney, tamarind chutney, or yogurt.'),
('Amritsari kulchhe', 'Punjabi', 'maida\r\nyogurt\r\nbaking soda\r\nsugar\r\ncumin seeds\r\najwain\r\nWater\r\noil\r\npotatoes\r\ncoriander leaves\r\ncumin seeds\r\ngaram masala\r\nred chili powder\r\nSalt', 'Prepare the Dough:\r\n\r\n1. Mix Ingredients: In a bowl, mix flour, baking powder, baking soda, sugar, salt, and optional cumin seeds and ajwain.\r\n\r\n2. Add Yogurt and Oil: Add yogurt and oil. Mix well and knead into a soft, pliable dough, adding water as needed. Let it rest for 1-2 hours.\r\n\r\nPrepare the Filling:\r\n\r\n3. Mix Filling Ingredients: Combine mashed potatoes, coriander leaves, cumin seeds, garam masala, red chili powder, and salt in a bowl.\r\n\r\nShape and Cook Kulche:\r\n\r\n4. Divide Dough: Divide dough into small balls. Flatten each ball and place a spoonful of filling in the center. Seal the dough around the filling and roll it out into a thick circle.\r\n\r\n5. Cook Kulche: Heat a tawa (griddle) and cook each kulcha on medium heat. Apply a little oil or ghee, and cook until both sides are golden brown and slightly crisp.\r\n\r\n6. Serve: Serve hot with butter, pickle, or yogurt.'),
('Chhole bhature', 'Punjabi', 'Chhole\r\nonion\r\ntomatoes\r\nginger-garlic paste\r\ngreen chili\r\ncumin seeds\r\nturmeric powder\r\nred chili powder\r\ncoriander powder\r\ngaram masala\r\nchole masala\r\nSalt\r\noil\r\ncoriander\r\n\r\nBhature (Fried Bread) Ingredients:\r\n- 2 cups all-purpose flour (maida)\r\n- 1/4 cup yogurt\r\n- 1 tbsp semolina (sooji)\r\n- 1/2 tsp baking powder\r\n- 1/2 tsp sugar\r\n- Salt to taste\r\n- Water, as needed\r\n- Oil for frying\r\n\r\nSteps:\r\n', 'For Chhole:\r\n\r\n1. Cook chhole: Boil soaked chhole until tender. Drain and set aside.\r\n\r\n2. Prepare Masala: Heat oil, add cumin seeds. Sauté onions until golden. Add ginger-garlic paste and green chili, cook for a minute.\r\n\r\n3. Add Spices and Tomatoes: Add turmeric, red chili powder, coriander powder, and pureed tomatoes. Cook until oil separates from the masala.\r\n\r\n4. Combine chhole: Add cooked chhole and some water if needed. Simmer for 15 minutes. Stir in garam masala and chole masala (if using). Garnish with fresh coriander.\r\n\r\nFor Bhature:\r\n\r\n1. Make Dough: Mix flour, yogurt, semolina, baking powder, sugar, and salt. Add water gradually to make a soft, elastic dough. Let it rest for 2 hours.\r\n\r\n2. Shape Bhature: Divide dough into small balls. Roll each ball into a round, flat disc.\r\n\r\n3. Fry Bhature: Heat oil in a pan. Fry each disc until puffed and golden brown on both sides.\r\n\r\n4. Serve: Serve hot bhature with chhole.'),
('Dal Makhani', 'Punjabi', 'urad dal\r\nrajma\r\nghee\r\ncumin seeds\r\nonion\r\ngarlic\r\nginger\r\ntomatoes\r\nturmeric powder\r\nred chili powder\r\ncoriander powder\r\ngaram masala\r\ncup cream\r\nSalt\r\ncoriander\r\n', '1. Soak Lentils: Soak black lentils and kidney beans overnight in water.\r\n\r\n2. Cook Lentils: Drain and cook the soaked lentils and beans in a pressure cooker with enough water until soft. Alternatively, cook in a pot until tender.\r\n\r\n3. Prepare Masala: Heat ghee or oil in a pan. Add cumin seeds, then sauté onions, garlic, and ginger until golden brown.\r\n\r\n4. Add Spices and Tomatoes: Add turmeric, red chili powder, coriander powder, and pureed tomatoes. Cook until the oil separates from the masala.\r\n\r\n5. Combine Lentils: Add the cooked lentils and beans to the masala. Simmer for 15-20 minutes, stirring occasionally.\r\n\r\n6. Add Cream: Stir in cream and garam masala. Simmer for an additional 5 minutes.\r\n\r\n7. Garnish and Serve: Garnish with fresh coriander and serve hot with naan or rice.'),
('Palak Paneer', 'Punjabi', 'palak\r\npaneer\r\nonion\r\ntomatoes\r\nginger-garlic paste\r\ngreen chili\r\ncumin seeds\r\nturmeric powder\r\nred chili powder\r\ncoriander powder\r\ngaram masala\r\ncream\r\noil\r\nSalt', '1. Blanch Spinach: Boil spinach leaves for 2 minutes, then immediately transfer them to ice-cold water. Drain and blend into a smooth puree.\r\n\r\n2. Cook Paneer: Heat 1 tbsp oil in a pan and lightly fry the paneer cubes until golden. Set aside.\r\n\r\n3. Prepare Masala: In the same pan, add cumin seeds. Once they splutter, add chopped onions and sauté until golden brown. Add ginger-garlic paste and green chili (if using) and cook for a minute.\r\n\r\n4. Add Spices and Tomatoes: Add turmeric, red chili powder, coriander powder, and pureed tomatoes. Cook until the oil separates from the masala.\r\n\r\n5. Combine Spinach: Add the spinach puree to the masala. Cook for 5-7 minutes, stirring occasionally.\r\n\r\n6. Add Paneer: Add the fried paneer cubes. Stir gently and cook for another 5 minutes.\r\n\r\n7. Finish: Stir in garam masala and cream (if using). Cook for a few more minutes.\r\n\r\n8. Serve: Serve hot with roti, naan, or rice.'),
('Paneer Tikka', 'Punjabi', 'paneer\r\nthick yogurt\r\nlemon juice\r\nginger-garlic paste\r\nred chili powder\r\nturmeric powder\r\ngaram masala\r\ncumin powder\r\nchaat masala\r\nSalt\r\noil\r\nbell pepper\r\nonion', '1. Prepare Marinade: In a bowl, mix yogurt, lemon juice, ginger-garlic paste, red chili powder, turmeric, garam masala, cumin powder, chaat masala, salt, and oil.\r\n\r\n2. Marinate Paneer: Add paneer cubes, bell pepper, and onion pieces to the marinade. Coat well and let it marinate for at least 1 hour in the refrigerator.\r\n\r\n3. Preheat Grill/Oven: Preheat your grill or oven to 200°C (400°F). \r\n\r\n4. Assemble Skewers: Thread the marinated paneer, bell pepper, and onion onto skewers.\r\n\r\n5. Grill/Cook: Grill or bake the skewers for about 15-20 minutes, turning occasionally, until the paneer is cooked and slightly charred.\r\n\r\n6. Serve: Serve hot with mint chutney and lemon wedges.'),
('Panjiri', 'Punjabi', 'wheat flour\r\nghee\r\nsugar\r\nalmonds\r\ncashews\r\npistachios\r\ndried coconut\r\nmelon seeds\r\nkhus-khus\r\ncardamom powder\r\nsesame seeds', '1. Roast Flour: Heat ghee in a pan. Add whole wheat flour and roast on low heat until it turns golden brown and aromatic (about 10-15 minutes).\r\n\r\n2. Add Nuts and Seeds: Add chopped nuts, melon seeds, poppy seeds, and sesame seeds (if using). Roast for another 2-3 minutes.\r\n\r\n3. Mix Coconut and Sugar: Stir in grated coconut and cook for a few minutes. Add powdered sugar and cardamom powder. Mix well and cook for another 2-3 minutes until everything is combined.\r\n\r\n4. Cool and Store: Remove from heat and let it cool. Store in an airtight container.'),
('Rajma', 'Punjabi', 'rajma\r\nonion\r\ntomatoes\r\nginger-garlic paste\r\ngreen chili\r\ncumin seeds\r\nturmeric powder\r\nred chili powder\r\ncoriander powder\r\ngaram masala\r\noil\r\nSalt\r\ncoriander', '1. Cook Kidney Beans: Drain and rinse the soaked kidney beans. Cook them in a pressure cooker with enough water until tender (about 15-20 minutes). Set aside.\r\n\r\n2. Prepare Masala: Heat oil in a pan. Add cumin seeds and let them splutter. Add chopped onions and sauté until golden brown. Add ginger-garlic paste and green chili (if using), and cook for a minute.\r\n\r\n3. Add Spices and Tomatoes: Add turmeric, red chili powder, and coriander powder. Stir well, then add the pureed tomatoes. Cook until the oil separates from the masala.\r\n\r\n4. Combine Beans: Add the cooked kidney beans along with some of the cooking water to the masala. Simmer for 15-20 minutes, stirring occasionally.\r\n\r\n5. Finish: Stir in garam masala and adjust salt. Cook for another 5 minutes.\r\n\r\n6. Serve: Garnish with fresh coriander and serve hot with rice or roti.'),
('Alo Posto', 'Bengali', 'medium potatoes\r\npoppy seeds\r\ngreen chili\r\ncumin seeds\r\nturmeric powder\r\nnigella seeds\r\nkalonji\r\nsugar\r\noil\r\nSalt\r\ncoriander', '1. Prepare Poppy Seed Paste: Grind poppy seeds with a little water to make a smooth paste.\r\n\r\n2. Heat Oil: Heat oil in a pan. Add cumin seeds (and nigella seeds, if using) and let them splutter.\r\n\r\n3. Add Potatoes: Add cubed potatoes and sauté for a few minutes.\r\n\r\n4. Add Spices: Add turmeric powder, chopped green chili, and salt. Mix well.\r\n\r\n5. Cook Potatoes: Cover and cook on low heat until potatoes are tender (about 15-20 minutes). Stir occasionally.\r\n\r\n6. Add Poppy Seed Paste: Add the poppy seed paste and sugar. Mix well and cook for another 5-7 minutes until the potatoes are coated with the paste.\r\n\r\n7. Serve: Garnish with fresh coriander if desired and serve hot with rice or roti.'),
('Bhaja', 'Bengali', 'potatoes\r\nraw banana\r\nrice flour\r\nbesan\r\nturmeric powder\r\nred chili powder\r\ncumin seeds\r\najwain\r\ncarom seeds\r\nSalt\r\nOil', '1. Prepare Vegetables: Wash and slice the vegetables thinly.\r\n\r\n2. Mix Spices: In a bowl, mix rice flour or besan, turmeric powder, red chili powder, cumin seeds, ajwain, and salt.\r\n\r\n3. Coat Vegetables: Toss the sliced vegetables in the spice mixture until they are evenly coated.\r\n\r\n4. Heat Oil: Heat oil in a frying pan over medium heat.\r\n\r\n5. Fry Vegetables: Add the coated vegetables to the hot oil and fry until crispy and golden brown. Do not overcrowd the pan; fry in batches if necessary.\r\n\r\n6. Drain Oil: Remove the fried vegetables with a slotted spoon and drain excess oil on paper towels.\r\n\r\n7. Serve: Serve hot as a snack or side dish.'),
('Cholar Dal', 'Bengali', 'chana dal\r\nonion\r\ntomatoes\r\nginger\r\ngarlic\r\ngreen chilies\r\ncumin seeds\r\nturmeric powder\r\nred chili powder\r\ncumin powder\r\ncoriander powder\r\ngaram masala\r\ncoconut\r\nsugar\r\noil\r\nghee\r\nSalt\r\ncoriander', '1. Cook Dal: Rinse and soak chana dal for 1-2 hours. Cook in a pressure cooker with enough water until tender (about 3-4 whistles). Drain and set aside.\r\n\r\n2. Prepare Masala: Heat oil or ghee in a pan. Add cumin seeds and let them splutter. Add chopped onions and sauté until golden brown.\r\n\r\n3. Add Spices and Tomatoes: Add ginger-garlic paste, green chilies, turmeric powder, red chili powder, cumin powder, and coriander powder. Cook for a minute, then add chopped tomatoes. Cook until tomatoes are soft and oil separates from the masala.\r\n\r\n4. Combine Dal: Add the cooked chana dal to the pan. Mix well and simmer for 10-15 minutes, adding water if needed to adjust consistency.\r\n\r\n5. Finish: Stir in garam masala, sugar, and grated coconut (if using). Cook for a few more minutes.\r\n\r\n6. Serve: Garnish with fresh coriander and serve hot with rice or roti.'),
('Kheer', 'Bengali', 'basmati rice\r\nmilk\r\nsugar\r\nnuts\r\nalmonds \r\ncashews\r\npistachios\r\ncardamom powder\r\nghee\r\nsaffron strands\r\nRaisins', '1. Prepare Rice: Rinse the basmati rice and soak it in water for 30 minutes. Drain.\r\n\r\n2. Cook Rice: Heat ghee in a pan, add the soaked rice, and sauté for a couple of minutes.\r\n\r\n3. Add Milk: Pour in the milk and bring it to a boil. Reduce heat and simmer, stirring occasionally, until the rice is cooked and the milk thickens (about 20-25 minutes).\r\n\r\n4. Add Sugar and Flavorings: Stir in sugar, cardamom powder, and saffron (if using). Cook for another 5 minutes.\r\n\r\n5. Add Nuts and Raisins: Add chopped nuts and raisins. Cook for an additional 5 minutes.\r\n\r\n6. Serve: Serve warm or chilled.'),
('Panch Phoron', 'Bengali', 'cumin seeds\r\nfennel seeds\r\nmustard seeds\r\nnigella seeds\r\nkalonji\r\nfenugreek seeds', '1. Heat Pan: Heat a dry pan on low heat.\r\n\r\n2. Toast Seeds: Add each seed one by one, toasting them lightly until they become aromatic. Be careful not to burn them.\r\n\r\n3. Cool and Mix: Once toasted, let the seeds cool. Mix them together in a bowl.\r\n\r\n4. Store: Store the panch phoron in an airtight container.'),
('Shukto', 'Bengali', 'potatoes\r\nbeans\r\ncarrots\r\nraw banana\r\nridged gourd\r\nmustard oil\r\npanch phoran\r\nginger\r\nbitter gourd\r\nturmeric powder\r\nsugar\r\ncumin powder\r\ncoriander powder\r\nSalt\r\ngreen chilies', '1. Prepare Vegetables: Peel and chop the vegetables into bite-sized pieces.\r\n\r\n2. Heat Oil: Heat mustard oil in a pan. Add panch phoran and let it splutter.\r\n\r\n3. Add Vegetables: Add chopped vegetables and sauté for a few minutes.\r\n\r\n4. Add Spices: Add ginger paste, turmeric powder, cumin powder, coriander powder, sugar, and salt. Mix well.\r\n\r\n5. Cook Vegetables: Add a little water, cover, and cook until vegetables are tender (about 15-20 minutes). Add bitter gourd paste if using.\r\n\r\n6. Finish: Adjust seasoning and cook for a few more minutes until the dish is well combined and flavors meld together.\r\n\r\n7. Serve: Serve hot with steamed rice or roti.'),
('Tarkari', 'Bengali', 'potatoes\r\ncarrots\r\nbeans\r\npeas\r\nonion\r\ntomatoes\r\nginger\r\ngarlic\r\ngreen chili\r\ncumin seeds\r\nturmeric powder\r\nred chili powder\r\ncoriander powder\r\ngaram masala\r\noil\r\nSalt\r\ncoriander', '1. Heat Oil: Heat oil in a pan. Add cumin seeds and let them splutter.\r\n\r\n2. Sauté Onions: Add chopped onions and sauté until golden brown. Add ginger-garlic paste and green chili (if using), and cook for a minute.\r\n\r\n3. Add Spices and Tomatoes: Add turmeric powder, red chili powder, coriander powder, and chopped tomatoes. Cook until tomatoes are soft and the oil starts to separate.\r\n\r\n4. Add Vegetables: Add the chopped mixed vegetables and salt. Stir well and cook for a couple of minutes.\r\n\r\n5. Cook Vegetables: Add a little water if needed, cover, and cook on low heat until vegetables are tender (about 15-20 minutes). Stir occasionally.\r\n\r\n6. Finish: Stir in garam masala and cook for a few more minutes.\r\n\r\n7. Serve: Garnish with fresh coriander and serve hot with rice or roti.'),
('Fried Rice', 'Chinese', 'cooked rice\r\ncarrots\r\npeas\r\nbell peppers\r\nbeans\r\noil\r\nonion\r\ngarlic cloves\r\ngreen chilies\r\nsoy sauce\r\nhoisin sauce\r\nblack pepper\r\nSesame oil\r\nSalt\r\nGreen onions', '1. Heat Oil: Heat oil in a large pan or wok over medium-high heat.\r\n\r\n2. Sauté Aromatics: Add chopped onions and sauté until translucent. Add minced garlic and green chilies (if using), and cook for a minute.\r\n\r\n3. Add Vegetables: Add chopped mixed vegetables and stir-fry until they are tender-crisp (about 3-4 minutes).\r\n\r\n4. Add Rice: Add the cold, cooked rice to the pan. Break up any clumps and stir to combine with the vegetables.\r\n\r\n5. Season: Add soy sauce, hoisin sauce (if using), black pepper, and salt. Stir well to evenly coat the rice.\r\n\r\n6. Finish: Drizzle with sesame oil if desired. Stir-fry for an additional 2 minutes.\r\n\r\n7. Garnish and Serve: Garnish with chopped green onions and serve hot.'),
('Hot  and Sour soup', 'Chinese', 'carrots\r\nmushrooms\r\nbell peppers\r\nvegetable broth\r\nsoya sauce\r\nvinegar\r\nsauce\r\ncornstarch\r\nginger\r\ngarlic\r\nblack pepper\r\nwhite pepper\r\ngreen chilies\r\noil\r\nonions\r\ncoriander', '1. Heat Oil: Heat oil in a large pot over medium heat. Add minced ginger and garlic, and sauté for a minute until fragrant.\r\n\r\n2. Add Vegetables: Add finely chopped vegetables and sauté for a few minutes until they start to soften.\r\n\r\n3. Add Broth: Pour in the vegetable broth and bring to a boil. Reduce heat and simmer for 5-7 minutes.\r\n\r\n4. Season Soup: Stir in soy sauce, vinegar, and chili sauce (if using). Add black pepper and white pepper. Adjust seasoning as needed.\r\n\r\n5. Thicken Soup: Add the cornstarch mixture while stirring to thicken the soup. Simmer for another 2 minutes.\r\n\r\n6. Finish: Garnish with sliced green chilies, spring onions, and fresh coriander.\r\n\r\n7. Serve: Serve hot.'),
('Kung Pao Vegetable', 'Chinese', 'bell peppers\r\ncarrots\r\nbroccoli\r\ncashews\r\noil\r\nonion\r\ngarlic\r\nginger\r\nsoya sauce\r\nrice vinegar\r\nregular vinegar\r\nhoisin sauce\r\nchili sauce\r\nred pepper flakes\r\ncornstarch\r\nwater\r\nSalt\r\nonions', '1. Prepare Vegetables: Heat oil in a large pan or wok over medium-high heat.\r\n\r\n2. Sauté Aromatics: Add minced garlic, ginger, and chopped onion. Sauté until onions are translucent.\r\n\r\n3. Add Vegetables: Add chopped mixed vegetables and stir-fry for 4-5 minutes until they start to soften.\r\n\r\n4. Add Nuts: Stir in cashews or peanuts and cook for another 2 minutes.\r\n\r\n5. Prepare Sauce: In a bowl, mix soy sauce, rice vinegar, hoisin sauce (if using), and chili sauce or red pepper flakes.\r\n\r\n6. Combine: Pour the sauce over the vegetables. Stir well to coat.\r\n\r\n7. Thicken Sauce: Add the cornstarch mixture and cook until the sauce thickens (about 2 minutes).\r\n\r\n8. Finish: Adjust seasoning with salt if needed. Garnish with chopped green onions.\r\n\r\n9. Serve: Serve hot with rice or noodles.'),
('Manchurian', 'Chinese', 'cabbage\r\ncarrots\r\nbeans\r\nonions\r\nall-purpose flour\r\ncornflour\r\nginger\r\ngarlic\r\ngreen chilies\r\nSalt\r\npepper\r\nOil\r\noil\r\nonion\r\nbell pepper\r\ngarlic\r\nginger\r\nsoya sauce\r\nvinegar\r\ntomato ketchup\r\nchili sauce\r\ncornflour\r\nSalt\r\npepper\r\nonions', '1. Prepare Manchurian Balls:\r\n   - Mix grated cabbage, carrots, beans, spring onions, all-purpose flour, cornflour, ginger-garlic paste, green chilies, salt, and pepper in a bowl.\r\n   - Form small balls from the mixture.\r\n   - Heat oil in a pan and fry the balls until golden brown. Drain on paper towels.\r\n\r\n2. Prepare Sauce:\r\n   - Heat oil in a separate pan. Add chopped onions and bell pepper; sauté until they start to soften.\r\n   - Add minced garlic and ginger; cook for a minute.\r\n   - Stir in soy sauce, vinegar, tomato ketchup, and chili sauce (if using). Cook for 2 minutes.\r\n   - Add the cornflour mixture and cook until the sauce thickens.\r\n\r\n3. Combine:\r\n   - Add the fried Manchurian balls to the sauce. Toss gently to coat the balls evenly with the sauce.\r\n\r\n4. Serve:\r\n   - Garnish with chopped spring onions and serve hot.'),
('Mapo Tofu', 'Chinese', 'firm tofu\r\nvegetable oil\r\nonion\r\ngarlic\r\nginger\r\nbell pepper\r\nmushrooms\r\nsoya sauce\r\nhoisin sauce\r\nchili bean\r\nsesame oil\r\nvegetable broth\r\ncornstarch\r\nSichuan peppercorns \r\nSalt\r\nGreen onions', '1. Prepare Tofu: Drain and cube the tofu. For extra crispiness, you can lightly pan-fry the tofu cubes until golden brown, then set aside.\r\n\r\n2. Heat Oil: Heat vegetable oil in a pan over medium heat. Add chopped onions and sauté until translucent.\r\n\r\n3. Add Aromatics: Add minced garlic and ginger. Sauté for a minute until fragrant.\r\n\r\n4. Add Vegetables: Add chopped red bell pepper and mushrooms (if using). Cook for a few minutes until vegetables start to soften.\r\n\r\n5. Prepare Sauce: Stir in soy sauce, hoisin sauce, and chili bean paste. Cook for a minute.\r\n\r\n6. Add Broth: Pour in vegetable broth or water. Bring to a simmer.\r\n\r\n7. Add Tofu: Gently add the tofu cubes to the pan. Simmer for 5-7 minutes to allow the flavors to meld.\r\n\r\n8. Thicken Sauce: Stir in the cornstarch mixture and cook until the sauce thickens. Add ground Sichuan peppercorns if using.\r\n\r\n9. Finish: Drizzle with sesame oil. Adjust seasoning with salt if needed.\r\n\r\n10. Serve: Garnish with chopped green onions and serve hot with rice.'),
('Spring roll', 'Chinese', 'cabbage\r\ncarrots\r\nbean sprouts\r\nmushrooms\r\nsoya sauce\r\nhoisin sauce\r\nsesame oil\r\ngarlic\r\nginger\r\nSalt\r\npepper\r\nSpring roll wrappers\r\nOil', '1. Prepare Filling: Heat sesame oil in a pan. Add minced garlic and ginger, sauté for a minute. Add cabbage, carrots, bean sprouts, and mushrooms. Stir-fry for 3-4 minutes.\r\n\r\n2. Season Filling: Add soy sauce, hoisin sauce (if using), salt, and pepper. Cook for another 2 minutes. Remove from heat and let the filling cool.\r\n\r\n3. Assemble Rolls: Place a spring roll wrapper on a flat surface. Add a spoonful of filling to the center. Fold the sides over the filling and roll tightly from the bottom.\r\n\r\n4. Seal Rolls: Seal the edge with a little water or cornstarch slurry.\r\n\r\n5. Heat Oil: Heat oil in a pan or deep fryer to 350°F (175°C).\r\n\r\n6. Fry Rolls: Fry the rolls in batches until golden brown and crispy, about 3-4 minutes per side.\r\n\r\n7. Drain and Serve: Drain on paper towels. Serve hot with dipping sauce (like sweet and sour sauce or soy sauce).'),
('Stir fried mushrooms', 'Chinese', 'mushrooms\r\nbell pepper\r\nonion\r\ngarlic\r\nsoya sauce\r\nvegetable oil\r\nblack pepper\r\npaprika\r\nchili powder \r\nSalt\r\ncoriander', '1. Heat Oil: Heat vegetable oil in a large pan or wok over medium-high heat.\r\n\r\n2. Sauté Garlic: Add minced garlic and sauté for 30 seconds until fragrant.\r\n\r\n3. Add Vegetables: Add sliced onions and bell pepper. Stir-fry for 2-3 minutes until they begin to soften.\r\n\r\n4. Add Mushrooms: Add sliced mushrooms and cook, stirring frequently, until they release their moisture and become tender (about 5 minutes).\r\n\r\n5. Season: Stir in soy sauce, black pepper, and paprika or chili powder (if using). Cook for another 2 minutes.\r\n\r\n6. Finish: Adjust seasoning with salt if needed. Garnish with fresh coriander if desired.\r\n\r\n7. Serve: Serve hot as a side dish or with rice.'),
('Bruschetta', 'Italian', 'baguette\r\ncherry\r\ngrape tomatoes\r\ngarlic\r\nolive oil \r\nbasil\r\nSalt\r\nblack pepper\r\nBalsamic glaze', '1. Prepare Bread:\r\n   - Preheat your oven to 400°F (200°C).\r\n   - Place baguette slices on a baking sheet. Brush lightly with olive oil.\r\n   - Toast in the oven for 5-7 minutes, or until golden and crispy.\r\n\r\n2. Prepare Topping:\r\n   - In a bowl, combine diced tomatoes, minced garlic, olive oil, chopped basil, salt, and pepper.\r\n\r\n3. Assemble Bruschetta:\r\n   - Spoon the tomato mixture onto the toasted baguette slices.\r\n\r\n4. Optional Garnish:\r\n   - Drizzle with balsamic glaze if desired.\r\n\r\n5. Serve:\r\n   - Serve immediately.'),
('Caprese Salad', 'Italian', 'tomatoes\r\nmozzarella cheese\r\nbasil leaves\r\nolive oil\r\nbalsamic vinegar\r\nSalt\r\nblack pepper', '1. Slice Ingredients: Arrange tomato and mozzarella slices alternately on a plate.\r\n\r\n2. Add Basil: Tuck fresh basil leaves between the tomato and mozzarella slices.\r\n\r\n3. Season: Drizzle with extra-virgin olive oil and balsamic vinegar (if using).\r\n\r\n4. Finish: Sprinkle with salt and freshly ground black pepper to taste.\r\n\r\n5. Serve: Serve immediately.'),
('Margherita Pizza', 'Italian', 'active dry yeast\r\nwarm water\r\nall-purpose flour\r\nolive oil\r\nsalt\r\nsugar\r\ntomato sauce\r\nmozzarella cheese \r\nbasil leaves\r\nolive oil\r\nSalt\r\nblack pepper', '1. Prepare Dough:\r\n   - Dissolve yeast and sugar in warm water. Let it sit for 5 minutes until frothy.\r\n   - In a large bowl, mix flour and salt. Make a well in the center and add the yeast mixture and olive oil.\r\n   - Mix and knead the dough on a floured surface for about 5-7 minutes until smooth.\r\n   - Place in a greased bowl, cover with a cloth, and let rise in a warm place for 1-2 hours or until doubled in size.\r\n\r\n2. Preheat Oven: Preheat your oven to 475°F (245°C).\r\n\r\n3. Prepare Dough: Punch down the risen dough and divide it into two portions. Roll each portion into a round pizza base on a floured surface.\r\n\r\n4. Add Sauce: Spread a thin layer of tomato sauce over each pizza base.\r\n\r\n5. Add Toppings: Arrange mozzarella slices evenly on top of the sauce. Drizzle with olive oil and season with salt and pepper.\r\n\r\n6. Bake Pizza: Transfer the pizzas to a baking sheet or pizza stone. Bake for 10-15 minutes, or until the crust is golden and the cheese is bubbly.\r\n\r\n7. Finish: Remove from the oven and scatter fresh basil leaves on top.\r\n\r\n8. Serve: Slice and serve hot.'),
('Pasta puttanesca', 'Italian', 'pasta\r\nolive oil\r\ngarlic\r\nanchovy fillets\r\nblack olives\r\ncapers\r\ntomatoes\r\nred pepper flakes\r\ndried oregano\r\nSalt\r\nblack pepper \r\n\r\nparsley', '1. Cook Pasta: Cook pasta according to package instructions. Drain and set aside.\r\n\r\n2. Heat Oil: Heat olive oil in a large pan over medium heat.\r\n\r\n3. Sauté Aromatics: Add minced garlic and anchovy fillets (if using). Sauté for 1-2 minutes until fragrant.\r\n\r\n4. Add Ingredients: Stir in sliced olives, capers, and red pepper flakes (if using). Cook for another 2 minutes.\r\n\r\n5. Add Tomatoes: Add diced tomatoes, oregano, salt, and pepper. Simmer for 5-7 minutes until the sauce thickens.\r\n\r\n6. Combine Pasta: Add cooked pasta to the sauce and toss to coat evenly.\r\n\r\n7. Finish: Garnish with fresh parsley if desired.\r\n\r\n8. Serve: Serve hot.'),
('Margherita Pizza', 'Italian', '', ''),
('Dosa', 'South-Indian', 'rice\r\nurad dal\r\nfenugreek seeds (optional)\r\nSalt\r\nOil', '\r\n1. Soak Ingredients:\r\n   Soak rice, urad dal, and fenugreek seeds in water separately for 4-6 hours.\r\n\r\n2. Grind to Batter:\r\n   Drain the water and grind the rice and urad dal separately into a smooth paste, \r\n   adding water as needed.\r\n   Mix both pastes together in a large bowl, adding salt to taste.\r\n   The consistency should be like a thick pancake batter.\r\n\r\n3. Ferment the Batter:\r\n   Cover the bowl and let the batter ferment overnight or for 8-12 hours in a warm \r\n   place.\r\n\r\n4. Prepare the Dosa:\r\n   Heat a non-stick or cast-iron pan on medium heat.\r\n   Pour a ladleful of batter onto the center of the pan and spread it out in a \r\n   circular motion to form a thin layer.\r\n   Drizzle a little oil or ghee around the edges.\r\n\r\n5. Cook:\r\n   Cook until the edges start to lift, and the bottom turns golden brown. Flip if \r\n   needed (for softer dosa).\r\n   Cook for another minute, then remove from the pan.\r\n\r\n6. Serve:\r\n   Serve hot with chutney, sambar, or any filling of your choice.'),
('Idli', 'South-Indian', 'rice\r\nurad dal\r\nfenugreek seeds\r\nSalt\r\nWater', 'Steps:\r\n\r\n1. Soak Ingredients:\r\n   - Soak the rice and fenugreek seeds together in water for 4-6 hours.\r\n   - Soak the urad dal separately for 4-6 hours.\r\n\r\n2. Grind to Batter:\r\n   - Drain the water and grind the urad dal into a smooth, fluffy paste, adding water as needed.\r\n   - Grind the rice into a slightly coarse paste, adding water as needed.\r\n   - Mix both pastes together in a large bowl and add salt to taste.\r\n   - The consistency should be thick and smooth.\r\n\r\n3. Ferment the Batter:\r\n   - Cover the bowl and let the batter ferment overnight or for 8-12 hours in a warm place until it doubles in size.\r\n\r\n4. Prepare the Idli:\r\n   - Grease the idli molds with a little oil.\r\n   - Pour the fermented batter into the molds, filling them about 3/4 full.\r\n\r\n5. Steam:\r\n   - Steam the idlis in an idli steamer or pressure cooker (without the whistle) for 10-15 minutes on medium heat.\r\n   - Insert a toothpick or knife to check if the idlis are cooked (it should come out clean).\r\n\r\n6. Serve:\r\n   - Remove the idlis from the molds and serve hot with chutney, sambar, or any other accompaniment.'),
('Upma', 'South-Indian', 'semolina\r\noil\r\nmustard seeds\r\ncumin seeds\r\ngreen chilies\r\nonion\r\ncarrots\r\npeas\r\nbeans\r\nturmeric powder\r\nSalt\r\nwater\r\ncoriander leaves\r\nLemon juice', 'Steps:\r\n\r\n1. Roast Semolina:\r\n   - Heat a pan on medium heat.\r\n   - Dry roast the semolina until it turns light golden and fragrant. Set aside.\r\n\r\n2. Prepare the Tempering:\r\n   - In the same pan, heat oil or ghee.\r\n   - Add mustard seeds and cumin seeds. When they start to splutter, add chopped green chilies and onions.\r\n   - Sauté until the onions turn translucent.\r\n\r\n3. Add Vegetables:\r\n   - Add the chopped mixed vegetables and turmeric powder.\r\n   - Cook for a few minutes until the vegetables are slightly tender.\r\n\r\n4. Cook Upma:\r\n   - Add water and salt to the pan, and bring it to a boil.\r\n   - Reduce the heat to low and slowly add the roasted semolina, stirring continuously to avoid lumps.\r\n\r\n5. Simmer:\r\n   - Cover and cook on low heat for 5-7 minutes, until the semolina absorbs the water and the upma thickens.\r\n   - Stir occasionally to prevent sticking.\r\n\r\n6. Finish and Serve:\r\n   - Garnish with fresh coriander leaves and a squeeze of lemon juice, if desired.\r\n   - Serve hot.'),
('Uttapam', 'South-Indian', 'dosa batter\r\nonion\r\ntomato\r\ngreen chili\r\nbell peppers\r\ncoriander leaves, chopped\r\nSalt\r\nghee', 'Steps:\r\n\r\n1. Prepare Toppings:\r\n   - Mix the chopped onions, tomatoes, green chilies, bell peppers, and coriander leaves in a bowl. Set aside.\r\n\r\n2. Heat Pan:\r\n   - Heat a non-stick or cast-iron pan on medium heat.\r\n\r\n3. Cook Uttapam:\r\n   - Pour a ladleful of dosa batter onto the pan and spread it slightly into a thick circle (about 1/2 inch thick).\r\n   - Sprinkle the prepared toppings evenly over the batter.\r\n\r\n4. Cook:\r\n   - Drizzle a little oil or ghee around the edges of the uttapam.\r\n   - Cook until the bottom is golden brown and crispy. Flip carefully and cook the other side for another 1-2 minutes.\r\n\r\n5. Serve:\r\n   - Remove from the pan and serve hot with chutney and sambar.'),
('Rasam', 'South-Indian', 'tomatoes\r\ntoor dal\r\ngarlic cloves\r\nblack peppercorns\r\ncumin seeds\r\nturmeric powder\r\nrasam powder\r\nhing\r\nSalt\r\ncurry leaves\r\nwater\r\nghee\r\nmustard seeds\r\ncoriander leaves', '1. Cook Toor Dal: \r\n   - Wash and pressure cook the toor dal with enough water until soft. Mash it well and keep it aside.\r\n\r\n2. Prepare Tamarind Water:\r\n   - Soak tamarind in warm water for about 10 minutes. Extract the juice and discard the pulp.\r\n\r\n3. Grind Spices:\r\n   - Coarsely grind the peppercorns and cumin seeds. Set aside.\r\n\r\n4. Cook Tomatoes:\r\n   - In a pot, heat tamarind water, add chopped tomatoes, turmeric, crushed garlic, salt, and curry leaves. Boil until the tomatoes soften.\r\n\r\n5. Add Spices:\r\n   - Add the coarsely ground pepper and cumin seeds, and rasam powder (if using). Let it simmer for 5 minutes.\r\n\r\n6. Combine Dal and Water:\r\n   - Add the mashed toor dal to the pot and mix well. Add water to adjust consistency and bring it to a gentle boil.\r\n\r\n7. Tadka (Tempering):\r\n   - In a small pan, heat ghee or oil. Add mustard seeds, and let them splutter. Add a pinch of asafoetida, then pour the tadka into the                    rasam.\r\n\r\n8. Garnish and Serve:\r\n   - Garnish with chopped coriander leaves. Serve hot with rice or enjoy as a soup.'),
('', '', '', '');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `dessert`
--
ALTER TABLE `dessert`
  ADD PRIMARY KEY (`Dessert_name`);

--
-- Indexes for table `favourites`
--
ALTER TABLE `favourites`
  ADD PRIMARY KEY (`Dish_Name`);

--
-- Indexes for table `login_log`
--
ALTER TABLE `login_log`
  ADD PRIMARY KEY (`login_id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `login_log`
--
ALTER TABLE `login_log`
  MODIFY `login_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `user_id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
