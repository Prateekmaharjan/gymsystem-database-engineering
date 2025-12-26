CREATE INDEX idx_users_email ON users(email);

CREATE INDEX idx_user_memberships_user_id
ON user_memberships(user_id);

CREATE INDEX idx_user_memberships_membership_id
ON user_memberships(membership_id);