CREATE TABLE users (

    id UUID PRIMARY KEY ,
    name TEXT NOT NULL ,
    email TEXT NOT NULL ,
    password_hash TEXT NOT NULL ,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL,
    CONSTRAINT uk_users_email UNIQUE (email)

);
