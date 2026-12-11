### Концептуальний опис архітектури програмного продукту

#### Архітектурний тип програмного продукту

Архітектурний тип ПП – **Mixed Application** (змішаний тип), який поєднує три типи.

- **Mobile Application (MA)** – мобільний застосунок інженера для Android та iOS. Інженер виконує задачі на виробничому об'єкті, тому ПП залежить від портативних пристроїв. Він також має підтримувати перегляд пояснень правил безпеки праці без постійного підключення до мережі, через локальний кеш.
- **Rich WEB Application (RWA)** – веб-клієнт для керівника інженерного підрозділу та фахівця з охорони праці. Він потребує насиченого інтерактивного інтерфейсу для створення пояснень правил з ілюстраціями, тестів, інженерних задач і перегляду статистики порушень. Встановлення програм на робочі ПК при цьому не потрібне.
- **Service Application (SA)** – серверна частина з REST API. Вона надає спільну функціональність обом клієнтам та взаємодіє із зовнішніми інформаційними сервісами.

#### Компоненти ПП за рівнями роботи

| Рівень | Компонент | Апаратне забезпечення | Операційна система / середовище | Технології розробки | Дані |
|---|---|---|---|---|---|
| PL (Frontend) | Мобільний застосунок | смартфон (ARM, екран ≥ 5,5", RAM ≥ 3 ГБ, камера ≥ 8 Мп) | Android 10+ / iOS 16+ | Flutter 3, Dart | JSON; локальний кеш SQLite (реляційні) |
| PL (Frontend) | Сервіс даних про сон | смартфон + фітнес-браслет (Bluetooth LE) | Health Connect (Android) / HealthKit (iOS) | API платформи | записи про сон |
| PL (Frontend) | Веб-клієнт SPA | ПК / ноутбук (x86-64, екран ≥ 1366×768) | Windows / macOS / Linux, веб-браузер | React 18, TypeScript, HTML5, CSS3 | JSON |
| BL (Backend) | Веб-сервер | сервер застосунків (x86-64, 4 vCPU, 8 ГБ RAM) | Ubuntu Server 24.04 LTS, Docker Engine | Nginx (HTTPS, TLS 1.2+) | HTTP-запити |
| BL (Backend) | Сервер застосунків REST API | сервер застосунків | Ubuntu Server 24.04 LTS, Docker Engine | Java 21, Spring Boot 3 | JSON |
| AL (Backend) | СКБД | сервер даних (x86-64, 200 ГБ SSD) | Ubuntu Server 24.04 LTS | PostgreSQL 16 | реляційні |
| AL (Backend) | Об'єктне сховище файлів | сервер даних | Ubuntu Server 24.04 LTS | MinIO (S3 API) | файли зображень (JPEG, PNG) |
| Зовнішні сервіси | Google Calendar API v3, API data.rada.gov.ua, Firebase Cloud Messaging | – | – | REST API | JSON |

#### Зв'язки між компонентами

- **Передача даних** (суцільна лінія) пов'язує такі компоненти:
  - фітнес-браслет -> сервіс даних про сон -> мобільний застосунок;
  - мобільний застосунок <-> локальний кеш;
  - клієнти -> Nginx;
  - REST API -> PostgreSQL, MinIO та зовнішні API.
- **Передача управління** (пунктирна лінія) пов'язує такі компоненти:
  - Nginx -> REST API (проксування запитів);
  - REST API -> Firebase Cloud Messaging -> мобільний застосунок (push-повідомлення, наприклад про відгуки колег).

#### UML-діаграма розгортання

Діаграму описано мовою PlantUML у файлі [UML-Deployment.puml](UML-Deployment.puml). Ієрархія вкладеності показує залежність компонентів: апаратний пристрій -> операційна система -> середовище виконання -> програмний компонент.

![](http://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/Veronika-Chumachenko/ai233-chumachenko/Laboratory_work_2/SoftWareProductDevelopment/1-SoftwareRequirements/1.4-SoftwareProjectPlanning/1.4.1-SoftwareArchitectConcept/UML-Deployment.puml)
