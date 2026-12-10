##Основи використання скриптової мови інтерпретатору оболонки командного рядку Unix-подібних ОС.

###2.1 Перегляд інформації про процеси  
2.1.1 Створити C-програму з назвою за шаблоном «ваше прізвище_process_info.c», 
наприклад, blazhko_process_info.c яка виводить на екран таку інформацію: 
 ідентифікатор групи процесів, до якої належить процес; 
 ідентифікатор процесу, що викликав цю функцію; 
 ідентифікатор parent-процесу; 
 ідентифікатор користувача процесу, який викликав цю функцію; 
 ідентифікатор групи користувача процесу, який викликав цю функцію. 
Скомпілювати створену С-програму та перевірити її роботу. 
<img width="627" height="294" alt="image" src="https://github.com/user-attachments/assets/dc59ba8b-9942-46de-9ed2-e0adacfc2a53" />
<img width="885" height="55" alt="image" src="https://github.com/user-attachments/assets/6c79f55b-9909-427f-afd7-85d03a402ed5" />
<img width="887" height="163" alt="image" src="https://github.com/user-attachments/assets/c76d2570-f0c2-450a-8312-76ddcb9d7eea" />

2.1.2 Запустити дві копії програми у двох режимах за прикладами з рисунку 4: 
 паралельне виконання двох процесів; 
<img width="887" height="409" alt="image" src="https://github.com/user-attachments/assets/c797ebb1-5047-4104-8f50-66a923858715" />
Висновки:
1. Обидва процеси мають різні PGID (5966 та 5967).
2. Це означає, що вони були запущені незалежно, і кожен процес сам є лідером власної групи.


 конвеєрне виконання двох процесів.
<img width="883" height="164" alt="image" src="https://github.com/user-attachments/assets/14925c3c-d2ab-4c2d-a5e9-13bedb44cfbe" />
Висновки:
1. Усі процеси, які входять до конвеєра, отримують однаковий PGID (5970).
2. Це підтверджує, що оболонка об’єднала їх у спільну групу процесів для керування конвеєром.


###2.2 Створення child-процесу 
2.2.1 Створити C-програму, яка породжує процес та замінює образ процесу на команду у відповідності із варіантом з таблиці 3. Назва програми повинна співпадати з назвою команди з таблиці 3, але з додатком у вигляді транслітерації вашого прізвища, наприклад, touch_blazhko.c 
Перед включенням відповідної команди з таблиці 3 до програмного коду перевірте правильність її роботи зі звичайного командного рядку, щоб зрозуміти, що вона повинна виводити на екран. 
У програмі необхідно виконати наступне: 
1) child-процес повинен вивести на екран повідомлення типу «the child of Students` Surname executes: команда», наприклад, «the child of Blazhko executes: echo»; 
2) заміна програмного образу child-процесу через функцію execv з урахуванням аргументів команди, приклади яких наведено у стовпчику таблиці 3 (функція повинна забезпечити виконання відповідної команди з урахуванням двох аргументів, значення яких буде розміщено у двох елементах масиву); 
3) щоб повідомлення child-процесу не з’являлося пізніше виконання функції execv через окремі затримки у процесах рекомендується перед функцією execv додати функцію затримки, наприклад, sleep(1).
<img width="901" height="688" alt="image" src="https://github.com/user-attachments/assets/fcc7b3f5-0ee2-469f-b0a9-458d2b11a832" />

2.2.2 Скомпілювати програму та перевірити її роботу.  
Програма повинна виконуватися без помилок.
<img width="978" height="54" alt="image" src="https://github.com/user-attachments/assets/8579d386-de8e-42bd-a63a-4ad07cb44566" />
<img width="948" height="184" alt="image" src="https://github.com/user-attachments/assets/37e4d988-4ddb-4265-a78f-dcbaae4c74df" />

###2.3 Обмін сигналами між процесами 
2.3.1 Створити C-програму з назвою «ваше прізвище_get_signal», в якій процес очікує отримання сигналу SIGUSR2 та виводить повідомлення типу «Process of Students` Surname got signal» після отримання сигналу, де  замість слова Students` Surname в повідомленні повинно бути ваше прізвище в транслітерації.  
2.3.2 Скомпілювати програму та запустити її. 
2.3.3 Використовуючи інший псевдотермінал, створити C-програму з назвою «ваше прізвище_set_signal», яка надсилає сигнал SIGUSR2 процесу, запущеному в попередньому пункті завдання. 
2.3.4 Скомпілювати другу створену С-програму та запустити її в іншому псевдотерміналі, проаналізувавши повідомлення, які в першому псевдотерміналі виводить перша програма. 
Завершити процес, запущений в попередньому пункті завдання. 

Перший псевдо термінал(chumachenko_get_signal.c):
<img width="693" height="649" alt="image" src="https://github.com/user-attachments/assets/9f72b17a-1bcd-4895-9724-bff2f8c9065b" />
<img width="978" height="56" alt="image" src="https://github.com/user-attachments/assets/c598d2f4-5b05-4d52-b1fb-fb69bfbdc303" />
<img width="978" height="84" alt="image" src="https://github.com/user-attachments/assets/9620f807-7dea-456f-b713-ee12b31dab1d" />
<img width="459" height="35" alt="image" src="https://github.com/user-attachments/assets/bcb9d984-7106-4880-9a02-a2befb9aead0" />

Другий псевдо термінал(chumachenko_set_signal.c):
<img width="602" height="473" alt="image" src="https://github.com/user-attachments/assets/73083fee-87d2-413a-95f5-0daf2f69c7b5" />
<img width="888" height="56" alt="image" src="https://github.com/user-attachments/assets/d61f6804-9f47-450b-b73d-c633e252dfd8" />
<img width="684" height="51" alt="image" src="https://github.com/user-attachments/assets/82ae6da7-ffe3-4d86-ac6b-7087afc91b8b" />
<img width="506" height="39" alt="image" src="https://github.com/user-attachments/assets/b1d4feae-a8e1-4152-bc82-28800c86219d" />

###2.4 Створення процесу-сироти 
2.4.1 Створити C-програму з назвою «ваше прізвище_orphan», в якій parent-процес несподівано завершується раніше child-процесу. Parent-процес повинен очікувати завершення n+1 секунд.
Child-процес повинен в циклі (2*n+1) разів із затримкою в 1 секунду виводити повідомлення, наприклад, «Parent of Students` Surname», за шаблоном як в попередньому завданні, і додатково виводити PPID parent-процесу.  Значення n – номер вашого варіанту. 
<img width="757" height="717" alt="image" src="https://github.com/user-attachments/assets/780d41fe-96fc-4b57-a0e9-c04b042f73a4" />

2.4.2 Скомпілювати програму та перевірити її роботу. 
<img width="978" height="54" alt="image" src="https://github.com/user-attachments/assets/6454f564-4201-4e47-998b-213991a9aba7" />
<img width="978" height="56" alt="image" src="https://github.com/user-attachments/assets/00da5464-fc3b-49b8-bff8-2fb6cf3b1344" />
Переглянути вміст таблиці процесів зі станами процесів та зробити висновки. 
<img width="978" height="815" alt="image" src="https://github.com/user-attachments/assets/e2007b67-f5ad-4e16-93bf-bd53dd879278" />


###2.5 Створення zombie-процесу 
2.5.1 Створити C-програму з назвою «ваше прізвище_zombie.c», в якій child-процес несподівано завершується раніше parent-процесу, перетворюється на zombie-процес, виводячи в результаті повідомлення, наприклад, «I am Zombie-process of Students` Surname», за шаблоном як в попередньому завданні. 
<img width="871" height="602" alt="image" src="https://github.com/user-attachments/assets/cdae3e3a-0cad-4dc3-98bc-8c1640d6f681" />

2.5.2 Скомпілювати програму та запустити її у фоновому режимі. 
<img width="978" height="54" alt="image" src="https://github.com/user-attachments/assets/65c5f596-8db4-4452-99f6-89196d8008cd" />

Переглянути вміст таблиці процесів зі станами процесів та зробити висновки. 

Перший псевдо термінал:
<img width="978" height="163" alt="image" src="https://github.com/user-attachments/assets/ceb37470-3c7c-4e2b-a09b-67cbc8e3c4b6" />

Другий псевдо термінал:
<img width="890" height="72" alt="image" src="https://github.com/user-attachments/assets/33439f6d-8f74-4d63-9b4f-f8a82a670617" />

###2.6 Попередження створення zombie-процесу 
2.6.1 Створити C-програму з назвою «ваше прізвище_zombie_stop.c», в якій child процес також як в попередньому завданні може перетворитися на zombie-процес, але ця подія вже повинна контролюватися parent-процесом. Child-процес повинен виводити повідомлення, наприклад, «Child of Students` Surname is finished», за шаблоном як в попередньому завданні. Parent-процес повинен очікувати (3*n) секунд.  
Значення n – номер вашого варіанту. 
<img width="972" height="982" alt="image" src="https://github.com/user-attachments/assets/1d8449f5-570c-4ff1-80d3-08b43b094b6e" />

2.6.2 Скомпілювати програму та запустити її у фоновому режимі.  
Переглянути вміст таблиці процесів зі станами процесів та зробити висновки. 

У першому псевдо терміналі:
<img width="978" height="321" alt="image" src="https://github.com/user-attachments/assets/e0969a5a-4b1c-4c6e-bada-d6f74c3b15d6" />

У другому псевдо терміналі:
<img width="888" height="74" alt="image" src="https://github.com/user-attachments/assets/89db1a43-2583-4c24-acaf-8771ba4cd9c9" />


