# PostgreSQL for Task Service
  task-db:
    image: postgres:14-alpine
    container_name: task-db
    networks:
      - app_network
    environment:
      POSTGRES_USER: task_admin
      POSTGRES_PASSWORD: strong_password
      POSTGRES_DB: task_db
    ports:
      - "5434:5432"
    volumes:
      - ./database/init-scripts/task_db.sql:/docker-entrypoint-initdb.d/init.sql