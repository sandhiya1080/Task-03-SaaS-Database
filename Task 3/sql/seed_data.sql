
-- TASK 3: SAMPLE DATA

INSERT INTO tenants (tenant_name, domain) VALUES
('ABC Technologies', 'abc.com'),
('XYZ Solutions', 'xyz.com');

INSERT INTO roles (role_name) VALUES
('Admin'),
('Manager'),
('Developer');

INSERT INTO users (tenant_id, email, full_name, status) VALUES
(1, 'arun@abc.com', 'Arun Kumar', 'active'),
(1, 'priya@abc.com', 'Priya Sharma', 'active'),
(1, 'kavin@abc.com', 'Kavin Raj', 'inactive'),
(2, 'meena@xyz.com', 'Meena Devi', 'active'),
(2, 'rahul@xyz.com', 'Rahul Kumar', 'active');

INSERT INTO user_profiles (user_id, phone, address) VALUES
(1, '9876543210', 'Chennai'),
(2, '9876543211', 'Coimbatore'),
(3, '9876543212', 'Madurai'),
(4, '9876543213', 'Erode'),
(5, '9876543214', 'Salem');

INSERT INTO projects (tenant_id, project_name, description) VALUES
(1, 'Website Development', 'Company website project'),
(1, 'Mobile Application', 'Mobile app development'),
(2, 'Student Portal', 'Student management portal');

INSERT INTO project_members
(tenant_id, project_id, user_id, role_id) VALUES
(1, 1, 1, 1),
(1, 1, 2, 2),
(1, 2, 3, 3),
(2, 3, 4, 1),
(2, 3, 5, 3);

INSERT INTO tasks
(tenant_id, project_id, assigned_user_id, task_name, status) VALUES
(1, 1, 1, 'Design Homepage', 'completed'),
(1, 1, 2, 'Create Login Page', 'in_progress'),
(1, 2, 3, 'Develop Mobile UI', 'pending'),
(2, 3, 4, 'Design Student Dashboard', 'in_progress'),
(2, 3, 5, 'Test Student Portal', 'pending');
