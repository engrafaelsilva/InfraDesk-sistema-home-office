CREATE TABLE vpn (
                     id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
                     status VARCHAR(50),
                     created_at TIMESTAMP,
                     expires_at TIMESTAMP,
                     user_id UUID UNIQUE,

                     CONSTRAINT fk_vpn_user
                         FOREIGN KEY (user_id)
                             REFERENCES users(id)
                             ON DELETE SET NULL
);