
-- TASK 3: MULTI-TENANT SAAS MANAGEMENT SYSTEM

CREATE TABLE tenants (
    tenant_id SERIAL PRIMARY KEY,
    tenant_name VARCHAR(100) NOT NULL,
    domain VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    tenant_id INT NOT NULL,
    email VARCHAR(150) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active',

    CONSTRAINT uq_tenant_email UNIQUE (tenant_id, email),
    CONSTRAINT uq_tenant_user UNIQUE (tenant_id, user_id),

    CONSTRAINT chk_user_status
    CHECK (status IN ('active', 'inactive')),

    CONSTRAINT fk_user_tenant
    FOREIGN KEY (tenant_id)
    REFERENCES tenants(tenant_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE
);

CREATE TABLE user_profiles (
    user_id INT PRIMARY KEY,
    phone VARCHAR(20),
    address VARCHAR(200),

    CONSTRAINT fk_profile_user
    FOREIGN KEY (user_id)
    REFERENCES users(user_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    tenant_id INT NOT NULL,
    project_name VARCHAR(100) NOT NULL,
    description VARCHAR(255),

    CONSTRAINT uq_tenant_project UNIQUE (tenant_id, project_id),
    CONSTRAINT uq_project_name UNIQUE (tenant_id, project_name),

    CONSTRAINT fk_project_tenant
    FOREIGN KEY (tenant_id)
    REFERENCES tenants(tenant_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    tenant_id INT NOT NULL,
    project_id INT NOT NULL,
    user_id INT NOT NULL,
    role_id INT NOT NULL,

    CONSTRAINT uq_project_member UNIQUE (project_id, user_id),

    CONSTRAINT fk_member_project
    FOREIGN KEY (tenant_id, project_id)
    REFERENCES projects(tenant_id, project_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE,

    CONSTRAINT fk_member_user
    FOREIGN KEY (tenant_id, user_id)
    REFERENCES users(tenant_id, user_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE,

    CONSTRAINT fk_member_role
    FOREIGN KEY (role_id)
    REFERENCES roles(role_id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    tenant_id INT NOT NULL,
    project_id INT NOT NULL,
    assigned_user_id INT,
    task_name VARCHAR(150) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'pending',

    CONSTRAINT chk_task_status
    CHECK (status IN ('pending', 'in_progress', 'completed')),

    CONSTRAINT fk_task_project
    FOREIGN KEY (tenant_id, project_id)
    REFERENCES projects(tenant_id, project_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE,

    CONSTRAINT fk_task_user
    FOREIGN KEY (tenant_id, assigned_user_id)
    REFERENCES users(tenant_id, user_id)
    ON UPDATE CASCADE
    ON DELETE SET NULL (assigned_user_id)
);
