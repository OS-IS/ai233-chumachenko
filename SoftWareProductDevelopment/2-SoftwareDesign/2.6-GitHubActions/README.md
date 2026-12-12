### Автоматизована перевірка норм кодування програмного коду

Усі сценарії GitHub Actions виконано у власному публічному GitHub-репозиторії `Laboratory-work-4`.

#### 1. Перевірка версій програмного забезпечення

Сценарій [PrintSoftwareVersions.yml](PrintSoftwareVersions.yml) містить дві роботи, які відповідають UML-діаграмі розгортання з лабораторної роботи №2:

- `business-level` (рівень обробки даних): Ubuntu Server 24.04 LTS, Java 21, Maven, Spring Boot 3, Docker, Nginx;
- `access-level` (рівень доступу до даних): СКБД PostgreSQL 16 та об'єктне сховище MinIO. Робота починається лише після успішного завершення першої роботи (елемент `needs`).

![](PrintSoftwareVersionsResult.jpg)

#### 2. Перевірка норм кодування схеми даних

Сценарій [DataSchemaCodeConvention.yml](DataSchemaCodeConvention.yml) встановлює утиліту sqlfluff і перевіряє фізичну схему БД з діалектом PostgreSQL. Перевірка виконується у двох паралельних роботах.

**Експеримент 1** – схема `DataSchema.sql` (каталог `2.4-PhysicalSchema`) відповідає нормам кодування:

![](DataSchemaCodeConventionResult.jpg)

**Експеримент 2** – змінена схема `DataSchemaModified.sql` (каталог `2.5-DataLinter`) не відповідає нормам кодування: є порушення LT01, LT02 та CP01.

![](DataSchemaModifiedCodeConventionResult.jpg)

#### 3. Перевірка норм кодування програмного модуля

Для програмного модуля обрано мову **TypeScript**, яку використано на UML-діаграмі розгортання для веб-клієнта (React 18, TypeScript). Програмний модуль [ProgramCode.ts](ProgramCode.ts) виводить у термінал назву програмного продукту. Сценарій [ProgramCodeConvention.yml](ProgramCodeConvention.yml) перевіряє модуль утилітою Biome (`biome ci`), яка контролює правила лінтера та форматування.

**Експеримент 1** – модуль `ProgramCode.ts` відповідає нормам кодування:

![](ProgramCodeConventionResult.jpg)

**Експеримент 2** – змінений модуль [ProgramCodeModified.ts](ProgramCodeModified.ts) не відповідає нормам кодування. У ньому `const` замінено на `var` з типом `any`, шаблонний рядок замінено конкатенацією, додано порівняння `==`, лапки змінено на одинарні, а крапки з комою пропущено. Biome повідомляє про порушення правил `noDoubleEquals`, `useTemplate`, `noExplicitAny` та про невідповідність форматуванню.

![](ProgramCodeModifiedCodeConventionResult.jpg)
