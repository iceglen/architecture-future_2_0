-- создаём пользователей
DO
$$
BEGIN
  IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'user01') THEN
    CREATE USER user01 WITH PASSWORD '12345678';
  END IF;
END
$$;

-- создаём базы, если их нет
CREATE DATABASE gitea
    WITH OWNER = user01
        ENCODING = 'UTF8'
        TEMPLATE template0;

CREATE DATABASE woodpecker
    WITH OWNER = user01
        ENCODING = 'UTF8'
        TEMPLATE template0;

-- права на схемы
GRANT ALL PRIVILEGES ON DATABASE gitea TO user01;
GRANT ALL PRIVILEGES ON DATABASE woodpecker TO user01;
