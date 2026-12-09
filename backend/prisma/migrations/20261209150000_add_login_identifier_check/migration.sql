ALTER TABLE users
ADD CONSTRAINT users_login_identifiers_not_blank_check
CHECK (
    (username IS NULL OR LENGTH(TRIM(username)) > 0)
    AND
    (email IS NULL OR LENGTH(TRIM(email)) > 0)
);