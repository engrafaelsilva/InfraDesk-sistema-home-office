CREATE TABLE tickets (
                         id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
                         title VARCHAR(255) NOT NULL,
                         description TEXT NOT NULL,
                         priority_ticket VARCHAR(50) NOT NULL,
                         ticket_status VARCHAR(50) NOT NULL,
                         user_id UUID,
                         technician_id UUID,
                         created_at TIMESTAMP NOT NULL,

                         CONSTRAINT fk_ticket_user
                             FOREIGN KEY (user_id)
                                 REFERENCES users(id)
                                 ON DELETE SET NULL,

                         CONSTRAINT fk_ticket_technician
                             FOREIGN KEY (technician_id)
                                 REFERENCES users(id)
                                 ON DELETE SET NULL
);