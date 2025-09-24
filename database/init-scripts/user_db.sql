 # PostgreSQL for User Service
  user-db:
    image: postgres:14-alpine
    container_name: user-db
    networks:
      - app_network
    environment:
      POSTGRES_USER: user_admin
      POSTGRES_PASSWORD: strong_password
      POSTGRES_DB: user_db
    ports:
      - "5433:5432" # Expose a different port for external access
    volumes:
      - ./database/init-scripts/user_db.sql:/docker-entrypoint-initdb.d/init.sql