-- Table utilisateurs
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(150) UNIQUE,
    password_hash TEXT,
    role VARCHAR(50)
);

-- Table contacts
CREATE TABLE contacts (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    company VARCHAR(150),
    email VARCHAR(150),
    phone VARCHAR(20),
    tags TEXT[],
    notes TEXT
);

-- Table modèles WhatsApp
CREATE TABLE whatsapp_templates (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    content TEXT,
    media_url TEXT,
    approved BOOLEAN DEFAULT false
);

-- Table messages WhatsApp
CREATE TABLE whatsapp_messages (
    id SERIAL PRIMARY KEY,
    contact_id INTEGER REFERENCES contacts(id),
    template_id INTEGER REFERENCES whatsapp_templates(id),
    content TEXT,
    status VARCHAR(50),
    scheduled_at TIMESTAMP,
    sent_at TIMESTAMP,
    api_response JSONB
);
