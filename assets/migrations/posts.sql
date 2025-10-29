
DROP TABLE IF EXISTS posts;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS sessions;


CREATE TABLE IF NOT EXISTS categories (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT UNIQUE NOT NULL
);

CREATE TABLE IF NOT EXISTS posts (
    id BLOB PRIMARY KEY ,
    title VARCHAR(255) NOT NULL,
    content TEXT NOT NULL,
    user_uuid TEXT NOT NULL,
    image TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_uuid) REFERENCES users (uuid) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS post_categories (
    post_id BLOB NOT NULL ,
    category_id INTEGER NOT NULL,
    FOREIGN KEY (post_id) REFERENCES posts (id) ON DELETE CASCADE,
    FOREIGN KEY (category_id) REFERENCES categories (id) ON DELETE CASCADE
);


CREATE TABLE users(
uuid BLOB PRIMARY KEY ,
mail TEXT NOT NULL,
username TEXT NOT NULL,
password TEXT NOT NULL,
TYPE TEXT NOT NULL,
createdAt DATETIME NOT NULL,
verified BOOLEAN NOT NULL DEFAULT 0
);


CREATE TABLE sessions(
uuid BLOB NOT NULL,
cookie BLOB NOT NULL,
createdAt DATETIME NOT NULL,
expiration DATETIME NOT NULL,
absoluteExpiration DATETIME NOT NULL
);

CREATE TABLE IF NOT EXISTS comments (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    content TEXT NOT NULL,
    user_uuid TEXT NOT NULL,
    post_id INTEGER NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_uuid) REFERENCES users (uuid) ON DELETE CASCADE,
    FOREIGN KEY (post_id) REFERENCES posts (id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS reactions (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_uuid TEXT NOT NULL,
    post_id INTEGER,
    comment_id INTEGER,
    like bool,
    dislike bool,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_uuid) REFERENCES users (uuid) ON DELETE CASCADE,
    FOREIGN KEY (post_id) REFERENCES posts (id) ON DELETE CASCADE,
    FOREIGN KEY (comment_id) REFERENCES comments (id) ON DELETE CASCADE,
    CHECK ((post_id IS NOT NULL AND comment_id IS NULL) OR (post_id IS NULL AND comment_id IS NOT NULL))
    CHECK ((like IS NOT TRUE AND dislike IS TRUE) OR (like IS TRUE AND dislike IS NOT TRUE))
);



INSERT INTO posts
  (id,title, content, user_uuid, created_at)
VALUES
  ('23*^#24352435','Blue Train', 'there was a blue train ', '234123@#$%73546', '4-05-2025'),
  ('23*^#2435243','Blue Train', 'there was a blue train ', '234123@#$%73546', '4-05-2025'),
  ('23*^#2435245','Blue Train', 'there was a blue train ', '234123@#$%73546', '4-05-2025'),
  ('23*^#2435235','Blue Train', 'there was a blue train ', '234123@#$%73546', '4-05-2025'),
  ('23*^#2435435','Blue Train', 'there was a blue train ', '234123@#$%73546', '4-05-2025'),
  ('23*^#2432435','Blue Train', 'there was a blue train ', '234123@#$%73546', '4-05-2025');


INSERT INTO post_categories
  (post_id,category_id)
VALUES
  ('23*^#24352435','1'),
  ('23*^#24352435','3'),
  ('23*^#2435243','2'),
  ('23*^#2435243','4'),
  ('23*^#2435245','3'),
  ('23*^#2435235','4'),
  ('23*^#2435435','2'),
  ('23*^#2435435','1'),
  ('23*^#2432435','1');

