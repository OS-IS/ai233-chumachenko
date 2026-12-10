##«Основи використання скриптової мови інтерпретатору оболонки командного рядку Unix-подібних ОС»


###2.1 Створення скрипт-файлів з перегляду даних віртуальної файлової системи 
###2.1.1 Створити скрипт-файл на скриптовій мові програмування Bash з назвою за шаблоном Прізвище транслітерацією + osparam, наприклад, blazhkoosparam.sh, який виводить на екран лише окремі дані про параметри поточного стану ОС з віртуальної файлової системи Procfs (подробиці у лабораторній роботі №7) у відповідності із варіантом, представленим у стовпчику «Параметр пам`яті або процесору»  таблиці 3. 
<img width="893" height="93" alt="image" src="https://github.com/user-attachments/assets/35fb6bd3-5eea-4fae-bd0c-87e769b4a7d1" />

Під час виконання скрипт-файл повинен: 
1) перевірити присутність у командному рядку не менше одного параметру і, якщо переметри відсутні, вивести на екран повідомлення «для команди треба вказати параметр»; 
<img width="716" height="256" alt="image" src="https://github.com/user-attachments/assets/3b4cc88c-d5af-4ca5-8c2a-309164a23179" />
<img width="704" height="245" alt="image" src="https://github.com/user-attachments/assets/042ab414-4d8b-453b-abbe-1322a556e15c" />
<img width="978" height="92" alt="image" src="https://github.com/user-attachments/assets/cd0155be-6fee-4bad-af96-f3eba3170816" />

2) отримати назву параметру через параметр командного рядку, наприклад, blazhkooosparam.sh par1, де par1 – назва параметру;
<img width="728" height="276" alt="image" src="https://github.com/user-attachments/assets/f11dfabd-926f-4839-9f16-0e6e40253403" />
<img width="978" height="73" alt="image" src="https://github.com/user-attachments/assets/56bc4e17-43e4-4db6-906c-b5a2fe9f57ee" />

3) знайти значення параметру у відповідному за варіантом файлі;
<img width="563" height="302" alt="image" src="https://github.com/user-attachments/assets/ad350ed5-75ea-4a5d-a41d-27af41a3538a" />
<img width="888" height="82" alt="image" src="https://github.com/user-attachments/assets/6b12d956-3ff0-4a87-8908-a3675afa61fe" />

4) якщо параметр не знайдено, повідомити про помилку, наприклад: «параметр не знайдено»;
<img width="563" height="451" alt="image" src="https://github.com/user-attachments/assets/cabccb70-505e-42f3-ad93-b629af7a068f" />

5) якщо параметр знайдено, вивести на екран значення параметру;
<img width="580" height="514" alt="image" src="https://github.com/user-attachments/assets/fc033ec5-9572-48c4-b986-cd1706f2fdb2" />
<img width="890" height="78" alt="image" src="https://github.com/user-attachments/assets/6c00e346-54a1-4c9b-bfde-35ca62d25006" />

6) якщо в командному рядку додається ще один параметр з назвою info, наприклад, blazhkoosparam.sh par1 info, тоді додатково вивести на екран опис призначення параметру українською мовою. 
<img width="863" height="901" alt="image" src="https://github.com/user-attachments/assets/96225220-b223-426a-a9ee-9c8f60746e97" />
<img width="887" height="95" alt="image" src="https://github.com/user-attachments/assets/c1b7530c-4d2d-4577-866a-f50f9c57b437" />

###2.1.2 Для перевірки правильності роботи скрипт-файлу необхідно його протестувати: 
 з одним параметром; 
<img width="890" height="70" alt="image" src="https://github.com/user-attachments/assets/509a4f02-795a-4b2f-ac4b-357b10ceca75" />
 із двома параметрами.
<img width="885" height="99" alt="image" src="https://github.com/user-attachments/assets/74da8425-3213-49c4-8c62-0b730bd77b1d" />

###2.2 Створення скрипт-файлів з інтерактивного керування об’єктами 
###2.2.1 Створити скрипт-файл на скриптовій мові програмування Bash, який виконує дії  у відповідності з варіантом, представленим у стовпчику «Назва скрипт-файлу» таблиці 3: 

 my_delete_group – видалити групу (команда groupdel група); 
Під час створення скрипт-файлу у його назві підрядок my_ треба замінити на ваше прізвище транслітерацією, наприклад, blazhko_create_empty_file.sh
<img width="978" height="56" alt="image" src="https://github.com/user-attachments/assets/36404981-1fc5-4aef-85fd-e925fb4b79e7" />

Для всіх варіантів передбачається наступний опис кроків алгоритму роботи програми: 
1) запропонувати користувачу у інтерактивному режимі ввести назву об’єкту, використовуючи українське запрошення; 
<img width="492" height="95" alt="image" src="https://github.com/user-attachments/assets/942c640a-5ea7-42dd-ab7e-3216cdbaa3d9" />

2) перевірити у файловій підсистемі присутність об’єкту з такою назвою (для команд видалення або зміни) або відсутність об’єкту з такою назвою (для команд створення), використовуючи відповідні команди та файли; 
<img width="588" height="133" alt="image" src="https://github.com/user-attachments/assets/a91dec41-9215-433c-824b-e49abaed3aa1" />

3) якщо об’єкт відсутній (для команд видалення/зміни) або присутній (для команд створення), вивести на екран відповідне повідомлення про помилку та завершити роботу; 
<img width="609" height="135" alt="image" src="https://github.com/user-attachments/assets/607aa3e5-c820-487b-ac40-d68ff8b9b81c" />

4) якщо назва об’єкту не відповідає вказаному обмеженню (стовпчики «Обмеження на довжину» та «Обмеження на зміст назви» таблиці 3), тоді вивести на екран відповідне повідомлення про помилку та завершити роботу програми; 
<img width="752" height="251" alt="image" src="https://github.com/user-attachments/assets/ef3547d6-abe6-4b09-aecf-910aea2389d6" />

5) якщо назва об’єкту відповідає вказаному обмеженню (стовпчики «Обмеження на довжину» та «Обмеження на зміст назви» таблиці 3), виконати відповідну команду керування об’єктом. 
<img width="614" height="126" alt="image" src="https://github.com/user-attachments/assets/1ff0ae21-cf1b-4cba-a7bf-642d1b3820c2" />


###2.2.2 Для перевірки правильності роботи скрипт-файлу необхідно його протестувати: 
 для команд видалення або зміни: 
o попередньо створити  об’єкт; 
<img width="970" height="38" alt="image" src="https://github.com/user-attachments/assets/53d4d7ce-9a60-4d60-a56b-15bda7eacda1" />
<img width="975" height="37" alt="image" src="https://github.com/user-attachments/assets/17663733-4ef4-416c-8f31-482eeb9639b3" />
<img width="971" height="32" alt="image" src="https://github.com/user-attachments/assets/3ae3fc33-3a7e-4993-b4e9-49920310a66b" />

o виконати скрипт-файл; 
<img width="978" height="93" alt="image" src="https://github.com/user-attachments/assets/4a16e72a-fd6c-40f5-923b-04cafc32e26e" />
<img width="964" height="56" alt="image" src="https://github.com/user-attachments/assets/09c25e40-751f-446c-a38d-4bb626e7c05b" />

o ще раз виконати скрипт-файл, щоб створити помилку; 
<img width="978" height="95" alt="image" src="https://github.com/user-attachments/assets/0a4c495a-fe69-4213-90ff-4bd78980b40f" />
<img width="978" height="90" alt="image" src="https://github.com/user-attachments/assets/ec9f3ef7-e84a-4155-8e5a-4b271f53436f" />
<img width="978" height="88" alt="image" src="https://github.com/user-attachments/assets/d3aeb83b-353a-493a-8648-807135fd3b55" />
<img width="978" height="92" alt="image" src="https://github.com/user-attachments/assets/b9851644-4396-4ebd-a508-711b0fb9d5a1" />


###2.3 Автоматичне створення об’єктів ОС 
###2.3.1 Створити скрипт-файл на скриптовій мові програмування Bash з назвою за шаблоном Прізвище транслітерацією + osobjectgenerator, наприклад, blazhkoosgenerator.sh, який у циклі for автоматично створить (30+n) об’єктів ОС у відповідності із варіантом таблиці 4 (n – номер варіанту): 
<img width="978" height="48" alt="image" src="https://github.com/user-attachments/assets/ff3fb9b6-247b-4fae-bad5-2444606790a8" />

 використати команду у відповідності із типом об’єкту зі стовпчика «Об’єкт ОС»; 
 початок назви об’єкту ОС містить значення зі стовпчика «Початок імені об’єкта»; 
 завершення назви об’єкту ОС містить значення генератора псевдовипадкових чисел. 
<img width="552" height="478" alt="image" src="https://github.com/user-attachments/assets/b4e29c3d-fd1b-44a2-9bf6-f2423afc78dd" />

###2.3.2 Виконати скрипт-файл та виконати команду для виводу на екран списку об’єктів.
<img width="978" height="670" alt="image" src="https://github.com/user-attachments/assets/4517892d-b4d3-4a82-8ea2-320cdcdca5de" />


###2.4 Складна обробка текстового файлу утилітою AWK 
###2.4.1 Використовуючи утиліту AWK та відповідні команди одного командного рядку, обробити потік даних у відповідності із варіантом таблиці 4: 	

 потік даних визначається у відповідності зі стовпчиком «Джерело даних»; 
 обробляється номер рядку, який відповідає вашому варіанту; 
 отримуються стовпчики у відповідності зі значень із стовпчику «Номери 
стовпчиків». 
<img width="978" height="74" alt="image" src="https://github.com/user-attachments/assets/27ca0abe-fce3-407f-8aca-2721b34a189c" />

###2.4.2 Повторити рішення попереднього завдання, описавши команди AWK в окремому скрипт-файлі, який виконати у командному рядку самостійно без утиліти AWK. 
<img width="978" height="29" alt="image" src="https://github.com/user-attachments/assets/c9289957-3066-4699-8977-d20426472315" />
<img width="204" height="161" alt="image" src="https://github.com/user-attachments/assets/be50de0f-f559-4ae7-8051-0e4f7d4ded02" />
<img width="978" height="73" alt="image" src="https://github.com/user-attachments/assets/0426e416-da96-4005-b044-536ea60b4103" />
<img width="978" height="48" alt="image" src="https://github.com/user-attachments/assets/6e5da79e-3c3b-40ba-a43e-2bfbef6dcf39" />
