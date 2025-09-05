##Етапи компіляції С-програм та автоматизація побудови С-програм


2.1 Побудова програми з’єднання з СКБД PostgreSQL на основі монолітної С
програми 
2.1.1 Встановити в ОС Linux програмний пакунок libpq-dev. 
<img width="887" height="147" alt="image" src="https://github.com/user-attachments/assets/7c71f9df-c84a-4c97-9a2f-6e5995580d82" />

2.1.2 Підключитись до ОС від імені користувача із повноваженнями адміністратора  СКБД PostgreSQL, щоб для нього не був потрібен пароль під час підключення до БД. 
<img width="883" height="100" alt="image" src="https://github.com/user-attachments/assets/6f7af898-3704-4454-bbdd-5ff987ca79d4" />

2.1.3 Створити C-програму з назвою «db_connect.c», яка: 
 встановлює з`єднання із СКБД PostgreSQL; 
 під час з’єднання використовує назву БД з попередньої лабораторної роботи та 
ім’я користувача postgres СКБД PostgreSQL, які вбудовані у програмний код; 
 обробляє результат з’єднання (успішне та помилкове), виводячи на екран 
відповідні повідомлення, які враховують назву БД; 
 увесь програмний код розміщується лише у функції main. 
<img width="819" height="564" alt="image" src="https://github.com/user-attachments/assets/ab5850d3-eaaa-47bd-abf1-5f00a8137fad" />

2.1.4 Скомпілювати С-програму, враховуючи каталоги з header-файлами та 
бібліотеками СКБД PostgreSQL.  
Перевірити роботу executable-файла.
<img width="887" height="95" alt="image" src="https://github.com/user-attachments/assets/9ed477b3-de5a-46ea-9ff6-6c356b4fd738" />

2.1.5 Створити C-програму з назвою «db_connect_param.c», яка повторює всі дії C програми з назвою «db_connect.c», але назву бази даних та ім’я користувача програма  повинна брати як параметри командного рядку.
<img width="824" height="757" alt="image" src="https://github.com/user-attachments/assets/9e96bb28-48f2-4b2e-9a94-a4b3568da8e7" />

2.1.6 Скомпілювати С-програму, враховуючи каталоги з header-файлами та 
бібліотеками СКБД PostgreSQL.  
Перевірити роботу executable-файла за двома варіантами назви БД: правильна назва БД та будь-яка неправильна назва БД. 
<img width="883" height="56" alt="image" src="https://github.com/user-attachments/assets/b590f41d-1d53-4bfc-929e-d3abcc1be7ee" />
<img width="826" height="56" alt="image" src="https://github.com/user-attachments/assets/c089fbfd-4686-4134-94dd-18af571c50bc" />
<img width="892" height="77" alt="image" src="https://github.com/user-attachments/assets/7f5cec56-bbd5-4780-8aac-427e92dfae9e" />


2.2 Побудова програми з’єднання з СКБД PostgreSQL за модульним принципом програмування 
2.2.1 Змінити код С-програми, враховуючи модульний принцип програмування: 
 створити С-файл з назвою  «connect_назва таблиці.c», який містить програмний код з’єднання із СКБД PostgreSQL у вигляді функції з назвою «connect_назва таблиці», де «назва таблиці» - назва реляційної таблиці з попередньої лабораторної работи; 
<img width="836" height="494" alt="image" src="https://github.com/user-attachments/assets/d80f8d9b-1beb-4de1-a52d-1f77139d0f19" />

 створити header-файл за шаблоном «назва таблиці.h» та додати до файлу 
декларацію створеної функції; 
<img width="566" height="159" alt="image" src="https://github.com/user-attachments/assets/a9086ca9-51e2-4ac3-b43b-e5590ef11dc5" />

 створити С-файл з назвою «назва таблиці.c», який містить main-функцію з 
викликом функції з назвою «connect_назва таблиці». 
<img width="529" height="276" alt="image" src="https://github.com/user-attachments/assets/a89bf653-3c0c-4298-bc80-437e0966969a" />

2.2.2 Побудувати executable-файл через кроки: 
 створити object-файл з назвою «connect_назва таблиці.o» для «connect_назва  таблиці.c», враховуючи каталоги з header-файлами, бібліотеками СКБД PostgreSQL 
<img width="887" height="56" alt="image" src="https://github.com/user-attachments/assets/914ddb35-a5e8-4f74-b4b5-efd75b1b6bdc" />

 створити object-файл з назвою «назва таблиці.o» для файлу «назва таблиці.c», враховуючи каталоги з header-файлами, бібліотеками СКБД PostgreSQL 
<img width="888" height="56" alt="image" src="https://github.com/user-attachments/assets/b49b4fc2-e46d-4d87-b3fe-01a032eb120a" />

 створити executable-файл з назвою «назва таблиці», враховуючи каталоги з 
header-файлами, бібліотеками СКБД PostgreSQL, а також створені object-файли з назвою «connect_назва таблиці.o» та «назва таблиці.o». 
<img width="883" height="56" alt="image" src="https://github.com/user-attachments/assets/4930daca-31dc-4dcb-b835-cac0a6211006" />

Перевірити роботу executable-файла. 
<img width="602" height="60" alt="image" src="https://github.com/user-attachments/assets/ee63ffb7-7fdb-4b53-9d2f-f98ba672ba46" />


2.3 Побудова програми з’єднання з СКБД PostgreSQL через команду make 
2.3.1 Створити Makefile, який містить наступний опис мети: 
 мета створення object-файлу з назвою «connect_назва таблиці.o»; 
 мета створення object-файлу з назвою «назва таблиці.o»; 
 мета створення executable-файлу з назвою «назва таблиці». 
2.3.2 Викнати команду make для побудови програми.	
<img width="862" height="384" alt="image" src="https://github.com/user-attachments/assets/9bc54988-31ff-490f-999c-0df2910dee7c" />
<img width="585" height="93" alt="image" src="https://github.com/user-attachments/assets/e1f7d4b7-a3fa-4a5e-a233-7668d49ce162" />


2.4 Побудова програми додавання рядку реляційної таблиці 
2.4.1 Створити файл як програмний модуль з назвою «add_назва таблиці.с» із 
описом функції додавання рядку реляційної таблиці, яка повинна містити: 
 команди транзакції (START TRANSACTION, LOCK TABLE назва таблиці …, 
INSERT INTO назва таблиці …, COMMIT); 
 повідомлення про результат виконання кожної команди. 
Команду INSERT INTO створити за прикладом з попередньої лабораторної роботи. 
<img width="878" height="888" alt="image" src="https://github.com/user-attachments/assets/dd936287-ae41-4240-8797-f9f847ab2da5" />

2.4.2 Оновити раніше створені файли: 
 додати до файлу «назва таблиці.h» декларацію нової функції; 
<img width="532" height="194" alt="image" src="https://github.com/user-attachments/assets/af8f4ebd-48c0-444f-b4c6-17884276aab0" />

 виконати виклик нової функції із main-фукції файлу «назва таблиці.c» 
<img width="550" height="314" alt="image" src="https://github.com/user-attachments/assets/9e674dde-47a2-40ec-b7e1-44a298c9ae9b" />

 додати опис нової мети у файл Makefile 
<img width="867" height="349" alt="image" src="https://github.com/user-attachments/assets/e694bc50-484c-481f-b5ee-239b9377b5e3" />

2.4.3 Скомпілювати С-файли програмних модулів командою make. 	
<img width="887" height="117" alt="image" src="https://github.com/user-attachments/assets/e2039d04-c7ec-4922-a0ac-eb81f8c96ca5" />



2.5 Побудова програми перегляду рядків реляційної таблиці 
2.5.1 Створити файл як програмний модуль з назвою «get_назва таблиці».с із описом функції перегляду рядків реляційної таблиці, яка повинна містити: 
 команди транзакції (START TRANSACTION, LOCK TABLE назва таблиці …, 
SELECT … FROM назва таблиці …, COMMIT); 
 повідомлення про результат виконання кожної команди. 
Команду SELECT … FROM створити за прикладом з попередньої лабораторної 
роботи. 
<img width="913" height="805" alt="image" src="https://github.com/user-attachments/assets/1e74748b-5b7b-4fe8-aa6a-e85b93798f04" />

2.5.2 Оновити раніше створені файли: 	
 додати до файлу «назва таблиці».h декларацію нової функції; 
<img width="536" height="217" alt="image" src="https://github.com/user-attachments/assets/c5700a07-0ba2-4f07-b03f-2c3c3cd21539" />

 виконати виклик нової функції із main-фукції файлу «назва таблиці».c 
<img width="546" height="369" alt="image" src="https://github.com/user-attachments/assets/7f229ce4-4959-4f10-8f0e-d54c5d095dbf" />

 додати опис нової мети у файл Makefile 
<img width="874" height="388" alt="image" src="https://github.com/user-attachments/assets/a58b11d9-3bfd-4800-aaae-e1e049c9ca06" />

2.5.3 Скомпілювати С-файли програмних модулів командою make. 
Перевірити роботу executable-файла.	
<img width="978" height="140" alt="image" src="https://github.com/user-attachments/assets/02b0ce69-a6f9-4544-8d99-c9d317fd713a" />
<img width="585" height="81" alt="image" src="https://github.com/user-attachments/assets/3cb4ef5b-f8c6-4fe4-aa47-b24f2e9fae68" />

2.6 Додаткове налаштування процесу керування файлами через команду make 
2.6.1 Додати до файлу Makefile наступні описи мети: 
install – копіювання executable-файлу до каталогу bin домашнього каталогу 
користувача postgres, наприклад, /var/lib/postgresql/bin/ (попередньо створити такий каталог); 
clean – видалення всіх object-файлів та executable-файлу.
<img width="890" height="552" alt="image" src="https://github.com/user-attachments/assets/61f16d13-35f6-4e6e-a27b-07ce003a34ea" />


2.6.2 Виконати команду make з метою clean. 	
Перевірити відсутність всіх object-файлів та executable-файлу. 
<img width="978" height="196" alt="image" src="https://github.com/user-attachments/assets/12215de7-90bd-4ccd-84ca-538c19ea65f8" />


2.6.3 Скомпілювати С-файли програмних модулів командою make. 
<img width="978" height="213" alt="image" src="https://github.com/user-attachments/assets/7daea564-22b5-43aa-87c3-b10bd1a648b4" />

2.6.4 Виконати команду make з метою install. 
Перевірити наявність executable-файлу у відповідному каталозі. 
<img width="498" height="117" alt="image" src="https://github.com/user-attachments/assets/fd099c7f-fff8-4b32-a07f-04315653e0cd" />

2.6.5 Повторно скомпілювати С-файли програмних модулів командою make. Надати висновки щодо повідомлення команди. 
<img width="444" height="65" alt="image" src="https://github.com/user-attachments/assets/c25d51a9-d623-4e47-953d-ad5f593bc598" />


2.7 Огляд етапів побудови С-програми GNU-компілятором GCC 
Припустимо, що є файл «назва таблиці.c», створений у розділі 2.2.1.  
Виконати наступні завдання. 
2.7.1 Виконати prepocessing-етап для вказаного файлу, зберігши результат у файлі «назва таблиці.i». 
 <img width="978" height="32" alt="image" src="https://github.com/user-attachments/assets/22330eff-514f-42d6-bbc0-caa86c8ffd33" />

2.7.2 Виконати compilation-етап для файлу «назва таблиці.i», зберігши результат у файлі «назва таблиці.s». 
 <img width="731" height="34" alt="image" src="https://github.com/user-attachments/assets/1f1e2246-9ace-4474-9719-cc81dd914103" />

2.7.3 Повторити compilation-етап для файлу «назва таблиці.i» з оптимізацію програмного коду, зберігши результат у файлі «назва таблиці_opt.s», та визначити відсоток зменшення кількості рядків після оптимізації.
<img width="813" height="37" alt="image" src="https://github.com/user-attachments/assets/19df64c6-503b-493b-9101-a2b14604bd5c" />
<img width="597" height="102" alt="image" src="https://github.com/user-attachments/assets/3e90b5b3-36c4-42da-b892-631fcb29e89d" />

2.7.4 Виконати assembly-етап для  файлу «назва таблиці.i» та зберегти результат у object-файлі «назва таблиці.o». 
 <img width="731" height="39" alt="image" src="https://github.com/user-attachments/assets/7569331e-f8c4-4ddc-9b8e-6c850d1b8be0" />


2.7.5 Визначити командний рядок виконання linking-етапу для файлу «назва таблиці.o». 
 <img width="978" height="31" alt="image" src="https://github.com/user-attachments/assets/152f0b2d-acf1-4745-bf7a-f315fdbd0401" />


2.7.6 Виконати linking-етап для файлу «назва таблиці.o» та зберегти результат у  executable-файлі «назва таблиці». 
<img width="978" height="35" alt="image" src="https://github.com/user-attachments/assets/103bdcc9-0320-4e10-9e74-f65a974b80e1" />
<img width="487" height="34" alt="image" src="https://github.com/user-attachments/assets/85b077a4-14af-41c4-807b-5d185b433602" />

2.7.7 Переглянути список файлів динамічних бібліотек, пов’язаних зі створеним  executable-файлом.
<img width="978" height="54" alt="image" src="https://github.com/user-attachments/assets/fc3898fc-a879-440e-9c64-b41e3e29eaff" />
<img width="978" height="256" alt="image" src="https://github.com/user-attachments/assets/9584aafc-0597-4113-8903-e764a11eca09" />



