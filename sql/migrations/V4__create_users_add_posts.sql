WITH u_ids AS (
    INSERT INTO users (name)
    VALUES ('user_1'), ('user_2')
    RETURNING id
)

INSERT INTO posts (text, owner_id)
SELECT CONCAT('Post ', u_ids.id), u_ids.id
FROM u_ids;
