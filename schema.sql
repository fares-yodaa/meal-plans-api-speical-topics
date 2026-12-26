CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  password_hash TEXT NOT NULL,
  role VARCHAR(20) NOT NULL DEFAULT 'shopper' CHECK (role IN ('shopper', 'admin')),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE recipes (
  id SERIAL PRIMARY KEY,
  title VARCHAR(200) NOT NULL,
  description TEXT,
  category VARCHAR(100),
  image_url TEXT,
  cost_per_serving NUMERIC(10,2) NOT NULL CHECK (cost_per_serving >= 0),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE meal_plans (
  id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  name VARCHAR(200) NOT NULL,
  budget NUMERIC(10,2) NOT NULL CHECK (budget > 0),
  people INTEGER NOT NULL CHECK (people > 0),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE plan_meals (
  id SERIAL PRIMARY KEY,
  plan_id INTEGER NOT NULL REFERENCES meal_plans(id) ON DELETE CASCADE,
  recipe_id INTEGER NOT NULL REFERENCES recipes(id) ON DELETE RESTRICT,
  day_of_week VARCHAR(10) NOT NULL CHECK (day_of_week IN ('Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday')),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO recipes (title, description, category, cost_per_serving) VALUES
('Mansaf', 'Rice and lamb served with jameed sauce and almonds.', 'Main', 4.50),
('Maqluba', 'Layered rice with chicken, fried eggplant and cauliflower.', 'Main', 3.20),
('Mujadara', 'Lentils and rice topped with fried onions.', 'Main', 1.80),
('Falafel Plate', 'Crispy chickpea falafel served with pita, pickles and tahini.', 'Main', 1.50),
('Hummus and Pita', 'Mashed chickpeas with tahini and olive oil, served with pita.', 'Breakfast', 1.50),
('Chicken Shawarma Wrap', 'Spiced chicken wrapped in bread with garlic sauce and pickles.', 'Main', 2.80),
('Lentil Soup', 'A simple soup with red lentils, cumin and lemon.', 'Soup', 1.20),
('Fattoush Salad', 'Fresh vegetables and toasted pita with sumac and lemon dressing.', 'Salad', 1.40),
('Shish Tawook', 'Marinated grilled chicken skewers served with rice.', 'Main', 3.50),
('Kofta Bil Tahini', 'Baked minced beef kofta with potatoes and tahini sauce.', 'Main', 3.80),
('Musakhan', 'Roasted chicken with sumac onions on flatbread.', 'Main', 3.60),
('Shakshuka', 'Eggs poached in a tomato and pepper sauce.', 'Breakfast', 1.30),
('Pasta Marinara', 'Pasta tossed in a tomato, garlic and basil sauce.', 'Main', 1.60),
('Grilled Chicken and Rice', 'Grilled chicken breast served with rice and vegetables.', 'Main', 3.00),
('Vegetable Stir Fry', 'Seasonal vegetables stir-fried with soy sauce and garlic.', 'Main', 1.70);

INSERT INTO users (name, email, password_hash, role) VALUES
('Admin', 'admin@mealplan.local', '$2b$10$O8IIByFtzEyWpDNB9uvn6eJeweTWFUth3tqdlkjYcVXvL017nQRQe', 'admin'),
('Shopper', 'shopper@mealplan.local', '$2b$10$WdWfpuctrr1Jhhi4BuA3WePOykk0FoqQoDTYAbHnPqxUjj6Y5qnqa', 'shopper')
ON CONFLICT (email) DO NOTHING;
