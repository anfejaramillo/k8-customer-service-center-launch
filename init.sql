CREATE DATABASE systemdomain OWNER postgres;

-- USERS TABLE
CREATE TABLE users (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL CHECK (role IN ('CUSTOMER', 'AGENT', 'ADMIN')),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- TICKETS TABLE
CREATE TABLE tickets (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    status VARCHAR(30) NOT NULL CHECK (
        status IN ('OPEN', 'IN_PROGRESS', 'WAITING_CUSTOMER', 'RESOLVED', 'CLOSED')
    ),
    priority VARCHAR(10) NOT NULL CHECK (
        priority IN ('HIGH', 'MEDIUM', 'LOW', 'MAX')
    ),
    customer_id BIGINT NOT NULL,
    assigned_agent_id BIGINT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_ticket_customer
        FOREIGN KEY (customer_id)
        REFERENCES users(id),

    CONSTRAINT fk_ticket_agent
        FOREIGN KEY (assigned_agent_id)
        REFERENCES users(id)
);

-- MESSAGES TABLE
CREATE TABLE messages (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ticket_id BIGINT NOT NULL,
    sender_id BIGINT NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_message_ticket
        FOREIGN KEY (ticket_id)
        REFERENCES tickets(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_message_sender
        FOREIGN KEY (sender_id)
        REFERENCES users(id)
);

-- Inser users

INSERT INTO public.users
("name", email, "role", created_at)
VALUES('Felipe', 'felipe@email.com', 'AGENT', CURRENT_TIMESTAMP);

INSERT INTO public.users
("name", email, "role", created_at)
VALUES('Ricardo', 'ricardo@email.com', 'CUSTOMER', CURRENT_TIMESTAMP);

INSERT INTO public.users
("name", email, "role", created_at)
VALUES('Paula', 'paula@email.com', 'AGENT', CURRENT_TIMESTAMP);

INSERT INTO public.users
("name", email, "role", created_at)
VALUES('Mirian', 'mirian@email.com', 'CUSTOMER', CURRENT_TIMESTAMP);

INSERT INTO public.users
("name", email, "role", created_at)
VALUES('Leonardo', 'leo@email.com', 'ADMIN', CURRENT_TIMESTAMP);
