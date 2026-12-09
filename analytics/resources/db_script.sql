CREATE TABLE models (
    model_id SERIAL PRIMARY KEY,
    model_name VARCHAR(100),
    category VARCHAR(100)
);

CREATE TABLE sessions (
    session_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    session_start TIMESTAMP,
    device_type VARCHAR(100),
    traffic_source VARCHAR(100)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    session_id INTEGER REFERENCES sessions(session_id),
    order_date TIMESTAMP,
    status VARCHAR(100),
    discount_percent NUMERIC(10, 2)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    model_id INTEGER REFERENCES models(model_id),
    quantity INTEGER,
    unit_price NUMERIC(10, 2)
);