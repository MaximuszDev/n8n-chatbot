CREATE TABLE services (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  base_price DECIMAL(10,2),
  description TEXT
);

INSERT INTO services (name, base_price, description) VALUES
('kitchen_cleaning', 1500, 'Уборка кухни'),
('room_cleaning', 1000, 'Уборка комнаты'),
('bathroom_cleaning', 1200, 'Уборка ванной комнаты');
