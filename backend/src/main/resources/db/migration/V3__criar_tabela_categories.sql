CREATE TABLE categories (
    id UUID PRIMARY KEY ,
    name TEXT NOT NULL ,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL,
    user_id UUID NOT NULL,
    CONSTRAINT fk_categories_user FOREIGN KEY (user_id) REFERENCES users (id)
);
