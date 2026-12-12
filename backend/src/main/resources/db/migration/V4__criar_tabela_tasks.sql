ALTER TABLE categories
    ADD CONSTRAINT uk_categories_user_id_id UNIQUE (user_id, id);

CREATE TABLE tasks (
                       id UUID PRIMARY KEY,
                       title TEXT NOT NULL,
                       description TEXT,
                       status TEXT NOT NULL DEFAULT 'PENDING',
                       priority TEXT NOT NULL DEFAULT 'MEDIUM',
                       due_date DATE,
                       created_at TIMESTAMP WITH TIME ZONE NOT NULL,
                       updated_at TIMESTAMP WITH TIME ZONE NOT NULL,
                       user_id UUID NOT NULL,
                       category_id UUID,

                       CONSTRAINT ck_tasks_title
                           CHECK (title ~ '[^[:space:]]'),

    CONSTRAINT ck_tasks_status
        CHECK (status IN ('PENDING', 'IN_PROGRESS', 'COMPLETED')),

    CONSTRAINT ck_tasks_priority
        CHECK (priority IN ('LOW', 'MEDIUM', 'HIGH')),

    CONSTRAINT fk_tasks_user
        FOREIGN KEY (user_id) REFERENCES users (id),

    CONSTRAINT fk_tasks_category
        FOREIGN KEY (user_id, category_id)
        REFERENCES categories (user_id, id)
        ON DELETE SET NULL (category_id)
);