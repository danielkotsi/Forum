
DROP TABLE IF EXISTS posts;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS sessions;



CREATE TABLE posts(
id INTEGER PRIMARY KEY AUTOINCREMENT,
title VARCHAR(255) NOT NULL,
content TEXT NOT NULL,
createdAt DATETIME NOT NULL
);




CREATE TABLE users(
uuid BLOB PRIMARY KEY ,
mail TEXT NOT NULL,
username TEXT NOT NULL,
password TEXT NOT NULL,
TYPE TEXT NOT NULL,
createdAt DATETIME NOT NULL
);


CREATE TABLE sessions(
uuid BLOB NOT NULL,
cookie BLOB NOT NULL,
createdAt DATETIME NOT NULL,
expiration DATETIME NOT NULL,
absoluteExpiration DATETIME NOT NULL
);



INSERT INTO posts
  (title, content, createdAt)
VALUES
  ('Blue Train', 'there was a blue train ', '04-05-2025'),
  ('Blue Train', 'there was a blue train ', '04-05-2025'),
  ('Blue Train', 'there was a blue train ', '04-05-2025'),
  ('Blue Train', 'there was a blue train ', '04-05-2025'),
  ('Blue Train', 'there was a blue train ', '04-05-2025'),
  ('Blue Train', 'there was a blue train ', '04-05-2025');


