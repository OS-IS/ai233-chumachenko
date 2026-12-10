##Основи керування файлами у файловій системі Unix-подібних ОС



###2.2 Аналіз типів файлів

2.2.1 Запустити на локальному комп’ютері ще один термінал Git Bash та перейти до Git-репозиторію із файлами WebAR-застосунку лабораторної роботи №2. 
<img width="837" height="198" alt="image" src="https://github.com/user-attachments/assets/ff0baad7-8409-4129-a366-31709c22df62" />


2.2.2 Скопіювати 5-ть файлів на віддалений Linux-сервер до каталогу «Laboratory-work-7» Git-репозиторія, враховуючи наступні типи по одному файлу: 
 текстовий файл, наприклад README.md; 
<img width="886" height="127" alt="image" src="https://github.com/user-attachments/assets/93854fa6-d5a0-4c73-a618-84e52b0c3338" />

 текстовий html-файл, наприклад, index.html; 
<img width="886" height="118" alt="image" src="https://github.com/user-attachments/assets/6376b748-ec4d-47af-b04b-013a40aa8be8" />


 бінарний pdf-файл з вашим WebAR-буклетом; 	
<img width="886" height="133" alt="image" src="https://github.com/user-attachments/assets/086a830e-db15-4097-a85b-b0cc79de6e4b" />

 будь-який бінарний файл-зображення; 
<img width="889" height="128" alt="image" src="https://github.com/user-attachments/assets/8dcbf81a-46f3-4033-9429-394dbc396821" />

 будь-який бінарний аудіо-файл.
<img width="888" height="128" alt="image" src="https://github.com/user-attachments/assets/687f66ff-5d01-4398-a700-124733090fa6" />

2.2.3 Знаходячись на віддаленому Linux-серверу, перейти до каталогу «Laboratory work-7», в якому вже знаходяться 5-ть скопійованих раніше файлів. 
<img width="777" height="58" alt="image" src="https://github.com/user-attachments/assets/32d77eb3-22ea-4657-be3f-6e9cefc4cd88" />

2.2.4 Для кожного із вказаних файлів виконайте команду визначення їх типів. 
<img width="891" height="291" alt="image" src="https://github.com/user-attachments/assets/b785201d-4c95-47b4-b186-e2c9ea9803c1" />

2.2.5 Для кожного із вказаних файлів виконайте команду перегляду мета-опису файлу у вигляді дескриптору файлу. 
<img width="924" height="997" alt="image" src="https://github.com/user-attachments/assets/20a461a7-7dc0-4142-9580-2d3d00a471f2" />

2.2.6 Для html-файлу створити два жорсткі зв`язки з назвами транслітація_вашого_прізвища + hard_link_1, транслітація_вашого_прізвища +  hard_link_2, наприклад, Blazhko_hard_link_1 та Blazhko_hard_link_2 
<img width="888" height="92" alt="image" src="https://github.com/user-attachments/assets/b77f1259-86df-458c-8bcd-4b253f8a305c" />

2.2.7 Для html-файлу створити файл символічного зв`язку з назвою транслітація_вашого_прізвища + sym_link_1, наприклад, Blazhko_sym_link_1 
<img width="930" height="51" alt="image" src="https://github.com/user-attachments/assets/bdee5133-680f-47c2-bf17-7c9ea4a5c1ee" />

2.2.8 Вивести на екран у псевдо табличному форматі дані про створені файлизв`язки, в якому серед стовпчиків буде стовпчик зі значеннями inode та стовпчик зі значеннями кількості зв’язків.
<img width="940" height="249" alt="image" src="https://github.com/user-attachments/assets/77f2d218-b4d8-4dd7-a4d0-a0064e1f32c6" />


###2.3 Керування правами доступу до файлів 


Знаходячись у каталозі «Laboratory-work-7» на віддаленому Linux-серверу, виконати наступні завдання. 
2.3.1 Переглянути повноваження доступу до створених файлів жорсткого та символічного зв`язків. 
<img width="945" height="99" alt="image" src="https://github.com/user-attachments/assets/1e96ccbe-e742-4d90-af02-cc2e3912951e" />
<img width="945" height="77" alt="image" src="https://github.com/user-attachments/assets/4467df45-1481-4597-8a82-f83d3aed7ffc" />

2.3.2 Надати символьні повноваження доступу до файлу з назвою транслітація_вашого_прізвища + hard_link_1: 
 варіант взяти зі стовпчика «Повноваження доступу 1» таблиці 6; 
 у таблиці вказано лише повноваження, які необхідно встановити, та не вказано повноваження, які необхідно зняти; 
 тип файлу не повинен протирічити визначеним повноваженням, наприклад, якщо використовується звичайний текстовий файл, тоді він не може мати повноваження на виконання; 
<img width="888" height="56" alt="image" src="https://github.com/user-attachments/assets/ab63fe2d-4a82-467d-88d1-47a210d157a7" />

2.3.3 Перевірити обмеження повноважень доступу до файлу з попереднього пункту завдання, виконавши відповідні команди роботи з файлом, наприклад, якщо заборонено читання, тоді переглянути файл, або, якщо заборонено редагування, тоді виконати редагування файлу. 
<img width="978" height="51" alt="image" src="https://github.com/user-attachments/assets/0428d2a3-f7ec-48d3-81ea-1be37a107d20" />
Власнику та группі заборонено виконання файлу:
<img width="978" height="51" alt="image" src="https://github.com/user-attachments/assets/e4c1aeb7-5212-40f6-801d-4b7acaa2e4e1" />

2.3.4 Надати числові десяткові повноваження доступу до файлу з назвою транслітація_вашого_прізвища + hard_link_2: 
 варіант взяти зі стовпчика «Повноваження доступу 2» таблиці 6;
 у таблиці вказано лише повноваження, які необхідно встановити, та не вказано повноваження, які необхідно зняти; 
 тип файлу не повинен протирічити визначеним правам, наприклад, якщо 
використовується звичайний текстовий файл, тоді він не може мати повноваження на виконання; 
<img width="978" height="28" alt="image" src="https://github.com/user-attachments/assets/0b82d570-6d01-4904-99f3-22d5bc51794e" />
<img width="978" height="47" alt="image" src="https://github.com/user-attachments/assets/ecc286e6-6d81-4138-89db-884fe1cfab8a" />

2.3.5 Перевірити обмеження повноважень доступу до файлу з попереднього пункту завдання, виконавши відповідні команди роботи з файлом, наприклад, якщо заборонено читання, тоді переглянути файлу або, якщо заборонено редагування, тоді виконати редагування файлу. 
Власнику та группі заборонено виконання файлу:
<img width="978" height="53" alt="image" src="https://github.com/user-attachments/assets/361a0178-6a88-4b43-b3c7-065647e9bf79" />

Власнику та группі дозволено читання файлу:
<img width="978" height="248" alt="image" src="https://github.com/user-attachments/assets/da015c70-e3d9-4432-a5cf-512e482e8191" />

2.3.6 Повторити попереднє завдання але вже для файлу символічного зв’язку, перевіривши можливість такої зміни, після чого проаналізувати, що сталося з повноваженнями для файлу-зв’язку та файлу, на який цей зв’язок посилається. 
<img width="978" height="354" alt="image" src="https://github.com/user-attachments/assets/8f597ba0-5f40-482f-a0e0-b59cd48a275d" />

2.3.7 Створити новий каталог з назвою «Dark Directory» та скопіювати до каталогу  один текстовий файл.
<img width="978" height="37" alt="image" src="https://github.com/user-attachments/assets/36ee5cc5-5cd3-4b1f-ab94-88b202c41485" />
<img width="978" height="30" alt="image" src="https://github.com/user-attachments/assets/b0a4430f-9708-425f-9b13-dad20b0cb97d" />

2.3.8 Перетворити каталог «Dark Directory» на «темний» каталог, виконавши відповідні команди зміни повноважень доступу до цього каталогу. 
<img width="978" height="32" alt="image" src="https://github.com/user-attachments/assets/11f38e9d-22d3-4780-9bb8-06628e2d69bb" />

2.3.9 Отримати на екран список файлів «темного» каталогу. Для «темного» каталогу ця операція повинна завершитися помилкою. 
<img width="969" height="56" alt="image" src="https://github.com/user-attachments/assets/978c733c-bd0a-4951-8b56-3ab6b2a72ed8" />

2.3.10  Отримати на екран опис одного файлу темного каталогу за відомою вам назвою цього файлу. Для «темного» каталогу ця операція має бути успішною. 
<img width="978" height="52" alt="image" src="https://github.com/user-attachments/assets/795c1c82-fec5-4ac5-b501-25dceece753a" />

2.3.11 Скопіювати до «темного» каталогу  ще один текстовий файл. Для «темного» каталогу ця операція має бути успішною.
<img width="978" height="47" alt="image" src="https://github.com/user-attachments/assets/06352f0b-35c1-430c-a7f7-065bbabb8911" />


###2.4 Огляд віртуальної файлової системи  


2.4.1 Виконати sed-команду або ланцюжок конвеєра команд grep та sed, який : 
 отримує рядок з файлу віртуальної файлової системи Procfs у відповідності із варіантом, представленим у стовпчику «Параметр пам`яті або процесору»  таблиці 7; 
 виводить на екран коротке україномовне повідомлення з урахуванням параметру, 
наприклад, для параметру MemTotal виводиться повідомлення «Доступний обсяг пам`яті»; 
 виводить на екран значення параметру після україномовного повідомлення.
<img width="978" height="41" alt="image" src="https://github.com/user-attachments/assets/64663868-ac80-4ddd-8d6b-c1329ff64858" />

<img width="978" height="35" alt="image" src="https://github.com/user-attachments/assets/76c596f2-58db-47a1-bd45-ff4111e81989" />


###2.5 Керування обмеженням використання ресурсів ОС 

2.5.1 Встановити з’єднання із віртуальною машиною, яка створена у розділі 2.1., через SSH-команду від імені користувача, створеного під час інсталяції віртуальної ОС. 
<img width="749" height="447" alt="image" src="https://github.com/user-attachments/assets/d18c2e1a-2ec0-445d-9c9b-c594f9a46624" />

2.5.2 Перевірити роботу команди ulimit за всіма прикладами з таблиці 5 (підрозділ 1.7), показавши на екрані: 
 приклад кожної команди; 
 приклад операції, яка порушує обмеження; 
 приклад повідомлення про помилку щодо порушення обмеження.
Після виконання кожного приклада рекомендується закрити псевдотермінал та повторно зєднатися із віртуальною ОС.
<img width="497" height="33" alt="image" src="https://github.com/user-attachments/assets/62b903a4-697b-479a-bc71-2b364ba695da" />
<img width="835" height="53" alt="image" src="https://github.com/user-attachments/assets/5b14808b-13a6-47db-9366-495342702e08" />
<img width="978" height="86" alt="image" src="https://github.com/user-attachments/assets/4fb9a51b-b108-4712-a329-841352a78de8" />
<img width="494" height="167" alt="image" src="https://github.com/user-attachments/assets/a0beaa53-3bc2-401c-8dbc-a0b6d841bb7a" />
<img width="483" height="73" alt="image" src="https://github.com/user-attachments/assets/ebb329c9-1b57-4fd5-bf64-54a310f945fe" />



