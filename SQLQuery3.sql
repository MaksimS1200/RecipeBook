-- категории
CREATE TABLE Categories (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL
);

--ингредиенты
CREATE TABLE Ingredients (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL
);

--рецепты
CREATE TABLE Recipes (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Title NVARCHAR(200) NOT NULL,
    Description NVARCHAR(MAX) NOT NULL,
    CategoryId INT NOT NULL,
    CookTimeMinutes INT NOT NULL,
    Difficulty INT NOT NULL,
    CreatedAt DATETIME NOT NULL,
    FOREIGN KEY (CategoryId) REFERENCES Categories(Id)
);

--таблица связи
CREATE TABLE RecipeIngredients (
    RecipesId INT NOT NULL,
    IngredientsId INT NOT NULL,
    PRIMARY KEY (RecipesId, IngredientsId),
    FOREIGN KEY (RecipesId) REFERENCES Recipes(Id) ON DELETE CASCADE,
    FOREIGN KEY (IngredientsId) REFERENCES Ingredients(Id) ON DELETE CASCADE
);

--шаги приготовления
CREATE TABLE RecipeSteps (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    RecipeId INT NOT NULL,
    StepNumber INT NOT NULL,
    Text NVARCHAR(MAX) NOT NULL,
    FOREIGN KEY (RecipeId) REFERENCES Recipes(Id) ON DELETE CASCADE
);

--категории
INSERT INTO Categories (Name) VALUES 
('Салаты'),
('Супы'),
('Горячее'),
('Десерты');

--ингредиенты
INSERT INTO Ingredients (Name) VALUES 
('Картофель'),
('Морковь'),
('Лук'),
('Мясо'),
('Соль'),
('Перец'),
('Масло растительное'),
('Мука'),
('Яйца'),
('Сахар'),
('Свекла'),
('Капуста'),
('Помидоры'),
('Огурцы'),
('Майонез');

--рецепты
INSERT INTO Recipes (Title, Description, CategoryId, CookTimeMinutes, Difficulty, CreatedAt) VALUES 
('Оливье', 'Классический новогодний салат', 1, 30, 1, GETDATE()),
('Борщ', 'Традиционный украинский суп', 2, 60, 2, GETDATE()),
('Пельмени', 'Домашние пельмени с мясом', 3, 45, 2, GETDATE()),
('Наполеон', 'Слоеный торт с заварным кремом', 4, 90, 2, GETDATE());

-- связь рецепты и ингредиенты
-- оливье (id = 1)
INSERT INTO RecipeIngredients (RecipesId, IngredientsId) VALUES 
(1, 1),   -- картофель
(1, 2),   -- морковь
(1, 3),   -- лук
(1, 9),   -- яйца
(1, 14),  -- огурцы
(1, 15);  -- майонез

-- борщ (id = 2)
INSERT INTO RecipeIngredients (RecipesId, IngredientsId) VALUES 
(2, 1),   -- картофель
(2, 2),   -- морковь
(2, 3),   -- лук
(2, 4),   -- мясо
(2, 11),  -- свекла
(2, 12),  -- капуста
(2, 13),  -- помидоры
(2, 5);   -- соль

--пельмешки (id = 3)
INSERT INTO RecipeIngredients (RecipesId, IngredientsId) VALUES 
(3, 4),   -- мясо
(3, 3),   -- лук
(3, 8),   -- мука
(3, 9),   -- яйца
(3, 5);   -- соль

--наполеон (id = 4)
INSERT INTO RecipeIngredients (RecipesId, IngredientsId) VALUES 
(4, 8),   -- мука
(4, 9),   -- яйца
(4, 10),  -- сахар
(4, 7);   -- масло

-- шаги приготовления
-- оливье (id = 1)
INSERT INTO RecipeSteps (RecipeId, StepNumber, Text) VALUES 
(1, 1, 'Отварить картофель, морковь и яйца до готовности'),
(1, 2, 'Нарезать все ингредиенты кубиками одинакового размера'),
(1, 3, 'Добавить консервированный горошек и нарезанные огурцы'),
(1, 4, 'Заправить майонезом, посолить и перемешать');

-- борщ (id = 2)
INSERT INTO RecipeSteps (RecipeId, StepNumber, Text) VALUES 
(2, 1, 'Сварить мясной бульон, снять пену'),
(2, 2, 'Нарезать свеклу соломкой и обжарить с томатом'),
(2, 3, 'Нарезать остальные овощи, добавить в бульон'),
(2, 4, 'Варить до готовности, добавить соль и специи');

-- пельмешки (id = 3)
INSERT INTO RecipeSteps (RecipeId, StepNumber, Text) VALUES 
(3, 1, 'Замесить тесто из муки, яиц и воды'),
(3, 2, 'Приготовить фарш из мяса и лука, добавить соль'),
(3, 3, 'Слепить пельмени'),
(3, 4, 'Отварить в кипящей подсоленной воде 5-7 минут');

-- наполеон (id = 4)
INSERT INTO RecipeSteps (RecipeId, StepNumber, Text) VALUES 
(4, 1, 'Замесить слоеное тесто и раскатать коржи'),
(4, 2, 'Испечь коржи до золотистого цвета'),
(4, 3, 'Приготовить заварной крем'),
(4, 4, 'Прослоить коржи кремом и оставить пропитаться');