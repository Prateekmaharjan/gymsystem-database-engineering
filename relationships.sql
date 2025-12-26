ALTER TABLE user_memberships
ADD CONSTRAINT fk_user_memberships_user
FOREIGN KEY (user_id) REFERENCES users(id)
ON DELETE CASCADE;

ALTER TABLE user_memberships
ADD CONSTRAINT fk_user_memberships_membership
FOREIGN KEY (membership_id) REFERENCES memberships(id)
ON DELETE CASCADE;
