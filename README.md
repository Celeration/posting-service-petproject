## The <u>News Api</u> application project

#### Basic application settings described [here](application-properties.example.md)

News API 📰

Backend API для платформы публикации коротких новостей (аналог Twitter/X).
Пользователи могут публиковать посты, просматривать ленту, управлять профилем и загружать изображения.

Проект создан как pet-project для практики разработки REST API на Spring Boot.

🚀 Технологии<br>
Java 21<br>
Spring Boot 3.3.5<br>
Spring Security<br>
JWT (JJWT / JwtParserBuilder)<br>
Hibernate + JPA<br>
PostgreSQL<br>
Liquibase<br>
H2 <br>
Docker<br>
Swagger / OpenAPI<br>
Gradle<br>

⚙️ Основные возможности<br>
Регистрация и авторизация пользователей<br>
JWT аутентификация<br>
Refresh токены<br>
CRUD операции для новостей<br>
Пагинация новостей<br>
Управление профилем пользователя<br>
Загрузка изображений<br>
Документация API через Swagger<br>
Миграции базы данных через Liquibase<br>

📂 Архитектура проекта
Проект построен по классической layered architecture.
src/main/java/net/dunice/newsapi  
│  
├── configurations   # Конфигурации Spring  
├── constants        # Константы проекта  
├── controllers      # REST контроллеры  
├── dtos             # Data Transfer Objects  
├── entities         # JPA сущности  
├── errors           # Обработка ошибок  
├── interceptors     # HTTP интерсепторы  
├── mappers          # Мапперы Entity ↔ DTO  
├── repositories     # JPA репозитории  
├── security         # JWT и безопасность  
├── services         # Бизнес-логика  
├── utils            # Вспомогательные утилиты  
└── validations      # Валидации  

📡 API Контроллеры  <br>
AuthController  <br>
Аутентификация пользователей<br>
POST /auth/register — регистрация<br>
POST /auth/login — вход<br>
POST /auth/refresh — обновление токена<br>

UserController<br>
Работа с пользователями<br>
получение профиля<br>
обновление данных пользователя<br>

NewsController<br>
CRUD операции для новостей<br>
создание поста<br>
получение списка новостей (pagination)<br>
получение новости<br>
редактирование<br>
удаление<br>

FileController<br>
Работа с файлами<br>
загрузка изображений<br>
получение файлов<br>

🗄 База данных<br>
Используется PostgreSQL + H2.<br>
Миграции выполняются через Liquibase.<br>

resources/db.changelog<br>
▶️ Запуск проекта<br>
1. Клонировать репозиторий<br>
   git clone https://github.com/yourusername/news-api.git<br>
   cd news-api<br>
2. Настроить application.properties<br>
Создать файл:<br>
application-dev.properties<br>
или использовать пример:<br>
application-properties.example.md<br>
3. Запуск приложения<br>
   ./gradlew bootRun<br>
   🐳 Docker<br>
Проект поддерживает запуск через Docker.<br>

docker build -t news-api .<br>
docker run -p 8080:8080 news-api<br>
📖 Swagger / OpenAPI<br>

После запуска документация доступна по адресу:<br>
http://localhost:8080/swagger-ui.html<br>
или<br>
http://localhost:8080/swagger-ui/index.html<br>

🔐 Аутентификация<br>
Аутентификация реализована через JWT.<br>
Используются:<br>
Access Token<br>
Refresh Token<br>
JWT обрабатывается через JwtParserBuilder.<br>

📑 Pagination<br>
Для получения списка новостей используется пагинация:<br>
GET /news?page=0&size=10<br>

📌 Roadmap<br>
Планируемые улучшения:<br>
лайки для постов<br>
комментарии<br>
подписки на пользователей<br>
лента новостей<br>
кеширование (Redis)<br>
rate limiting<br>
интеграционные тесты<br>

👨‍💻 Автор<br>
Pet-project для практики backend разработки на Spring Boot.<br>
Соколов Евгений Денисович