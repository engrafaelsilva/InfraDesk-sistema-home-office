CREATE TABLE emails (
                        email_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
                        owner_ref VARCHAR(255),
                        email_from VARCHAR(255),
                        email_to VARCHAR(255),
                        subject VARCHAR(255),
                        text TEXT,
                        send_date_email TIMESTAMP,
                        email_status VARCHAR(50)
);