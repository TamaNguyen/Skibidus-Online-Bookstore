PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS authors (
	author_id INTEGER PRIMARY KEY AUTOINCREMENT,
	author_name TEXT NOT NULL,
	bio TEXT
);

CREATE TABLE IF NOT EXISTS publishers (
	publisher_id INTEGER PRIMARY KEY AUTOINCREMENT,
	publisher_name TEXT NOT NULL,
	slug TEXT NOT NULL UNIQUE,
	description TEXT
);

CREATE TABLE IF NOT EXISTS categories (
	category_id INTEGER PRIMARY KEY AUTOINCREMENT,
	category_name TEXT NOT NULL,
	description TEXT,
	slug TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS permissions (
	permission_id INTEGER PRIMARY KEY AUTOINCREMENT,
	created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_at TEXT,
	description TEXT,
	title TEXT NOT NULL,
	slug TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS roles (
	role_id INTEGER PRIMARY KEY AUTOINCREMENT,
	title TEXT NOT NULL,
	description TEXT NOT NULL,
	slug TEXT NOT NULL UNIQUE,
	created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_at TEXT,
	is_active INTEGER NOT NULL DEFAULT 1 CHECK (is_active IN (0, 1))
);

CREATE TABLE IF NOT EXISTS users (
	user_id INTEGER PRIMARY KEY AUTOINCREMENT,
	username TEXT NOT NULL UNIQUE,
	email TEXT NOT NULL UNIQUE, 
	password_hash TEXT NOT NULL,
	mobile TEXT NOT NULL UNIQUE,
	created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
	user_status INTEGER NOT NULL DEFAULT 1 CHECK (user_status IN (0, 1)),
	role_id INTEGER NOT NULL,
	FOREIGN KEY (role_id) REFERENCES roles(role_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS role_permissions (
	role_id INTEGER NOT NULL,
	permission_id INTEGER NOT NULL,
	created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_at TEXT,
	PRIMARY KEY (role_id, permission_id),
	FOREIGN KEY (role_id) REFERENCES roles(role_id) ON DELETE CASCADE,
	FOREIGN KEY (permission_id) REFERENCES permissions(permission_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS books (
	book_id INTEGER PRIMARY KEY AUTOINCREMENT,
	book_title TEXT NOT NULL,
	stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK(stock_quantity >= 0),
	book_price REAL NOT NULL CHECK(book_price >= 0),
	description TEXT NOT NULL,
	slug TEXT NOT NULL UNIQUE,
	image_url TEXT,
	isbn TEXT NOT NULL UNIQUE,
	created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_at TEXT,
	publisher_id INTEGER NOT NULL,
	FOREIGN KEY (publisher_id) REFERENCES publishers(publisher_id)
);

CREATE TABLE IF NOT EXISTS book_categories (
	category_id INTEGER NOT NULL,
	book_id INTEGER NOT NULL,
	PRIMARY KEY (category_id, book_id),
	FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE CASCADE,
	FOREIGN KEY (book_id) REFERENCES books(book_id)
);

CREATE TABLE IF NOT EXISTS book_authors (
	book_id INTEGER NOT NULL,
	author_id INTEGER NOT NULL,
	PRIMARY KEY (book_id, author_id),
	FOREIGN KEY (book_id) REFERENCES books(book_id),
	FOREIGN KEY (author_id) REFERENCES authors(author_id)
);

CREATE TABLE IF NOT EXISTS orders (
	order_id INTEGER PRIMARY KEY AUTOINCREMENT,
	total_amount REAL NOT NULL DEFAULT 0 CHECK (total_amount >= 0),
	order_status INTEGER NOT NULL DEFAULT 0 CHECK (order_status BETWEEN 0 AND 4),
	created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
	shipping_address TEXT NOT NULL,
	user_id INTEGER NOT NULL,
	FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE IF NOT EXISTS order_items (
	order_item_id INTEGER PRIMARY KEY AUTOINCREMENT,
	quantity INTEGER NOT NULL DEFAULT 1 CHECK (quantity > 0),
	unit_price REAL NOT NULL CHECK (unit_price >= 0),
	order_id INTEGER NOT NULL,
	book_id INTEGER NOT NULL,
	FOREIGN KEY (book_id) REFERENCES books(book_id), 
	FOREIGN KEY (order_id) REFERENCES orders(order_id) 
);

CREATE TABLE IF NOT EXISTS stock_movements (
	movement_id INTEGER PRIMARY KEY AUTOINCREMENT,
	quantity_change INTEGER NOT NULL,
	movement_type TEXT NOT NULL,
	note TEXT, 
	created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
	reference_type TEXT,
	book_id INTEGER NOT NULL,
	actor_id INTEGER,
	order_id INTEGER,
	FOREIGN KEY (book_id) REFERENCES books(book_id),
	FOREIGN KEY (actor_id) REFERENCES users(user_id),
	FOREIGN KEY (order_id) REFERENCES orders(order_id)
);