##Основи операційного керування процесами в Unix-подібних ОС


###2.2 Відновлення паролю адміністратора ОС 

2.2.1 Перезавантажити віртуальну ОС та перейти до роботи Boot Loader GRUB
<img width="434" height="121" alt="image" src="https://github.com/user-attachments/assets/5a029cf2-2691-4d77-ba5b-c8a006c7fe1f" />
<img width="730" height="159" alt="image" src="https://github.com/user-attachments/assets/f97e6a61-b264-4693-9a5f-fd1cd8a97770" />
<img width="978" height="265" alt="image" src="https://github.com/user-attachments/assets/1c6d7053-3310-4778-b05d-be68dd05b7ce" />

2.2.2 Для одного з пінктів меню «Advanced options for Ubuntu» змінити параметри конфігурації, які дозволяють запустити ОС з підключенням розділу диску в режимі запису (Read Write) в єдиному терміналі з оболонкою bash. 
<img width="978" height="51" alt="image" src="https://github.com/user-attachments/assets/fe17b1ec-9007-4f55-a221-ddf0b99c3b72" />

2.2.3 Перезавантажити GRUB та дочекатися завершення завантаження віртуальної ОС на рівні single user та безпарольного підключення до терміналу від імені користувача root. 
<img width="218" height="33" alt="image" src="https://github.com/user-attachments/assets/56392e2b-eb5d-49eb-97af-7bc9741f6c2e" />

2.2.4 У командному рядку виконати команду passwd зміни пароля користувача root на будь-який пароль. 
<img width="477" height="110" alt="image" src="https://github.com/user-attachments/assets/943cfc01-70b5-49ec-bb3a-f10afaae2d21" />

2.2.5 Виконати команду внесення всіх змін на диск та перезавантажити ОС. 
<img width="315" height="55" alt="image" src="https://github.com/user-attachments/assets/415e8d67-2dc1-41c4-839c-819112695731" />

2.2.6 Перевірити успішність підключення до ОС від імені користувача root 
<img width="470" height="138" alt="image" src="https://github.com/user-attachments/assets/ef1e2386-5b6b-4a18-8646-978ac0e0b839" />


###2.3 Перегляд таблиці процесів

Знаходячись у віртуальній ОС, виконати наступні завдання. 
2.3.1 Отримати ієрархію процесів у вигляді дерева, враховуючи наступне: 
 імена користувачів, які запустили процеси; 
 PID процесів. 
<img width="978" height="873" alt="image" src="https://github.com/user-attachments/assets/aeb86f82-2aa7-4ee0-8686-b785327ba045" />
<img width="642" height="465" alt="image" src="https://github.com/user-attachments/assets/99a97f7f-00a7-44b5-9971-804d4716c384" />

2.3.2 Отримати на екран назви запущених процесів ОС, враховуючи, що, ймовірно, вони можуть бути процесами-даймонами  (за необхідністю використати утиліту grep). 
<img width="403" height="164" alt="image" src="https://github.com/user-attachments/assets/6bc735d4-29c6-4a9f-b94d-8768f0fd4729" />

2.3.3 Отримати таблицю процесів, враховуючи наступне (за необхідністю використати утиліту sed): 
 процеси запущені від імені вашого користувача; 
 таблиця процесів має розширений набір стовпчиків; 
 для першого рядка опису процесу визначити значення Virtual memory size та Resident memory size. 
<img width="849" height="58" alt="image" src="https://github.com/user-attachments/assets/ecc47b1e-634e-46eb-8dcf-1da8cfe4423d" />

2.3.4 Отримати таблицю процесів, враховуючи наступне (за необхідністю 
використати утиліту grep): 
 процес є запущеною bash-оболонкою;
 таблиця процесів містить лише стовпчики: TTY, USER, PID, STIME, CMD .
<img width="883" height="89" alt="image" src="https://github.com/user-attachments/assets/47dd0521-fd3c-43e8-b221-5b6fe3133be6" />

2.3.5 Отримати таблицю процесів, враховуючи наступне (за необхідністю 
використати утиліту grep):
 процеси знаходяться у стані сну;
 процеси не мають псевдотерміналу. 
таблиця процесів містить лише стовпчики: PID, CMD.
<img width="863" height="64" alt="image" src="https://github.com/user-attachments/assets/23e5550e-45d4-4edc-8fe1-163820c2553c" />

2.3.6 Використовуючи команду TOP, отримати список процесів, відсортованих за % використання оперативної пам’яті. 
<img width="978" height="1000" alt="image" src="https://github.com/user-attachments/assets/58fa0626-032a-4e95-bd5f-5c72eeca5fba" />

2.3.7  Встановити у віртуальній ОС утиліту HTOP. 
<img width="978" height="415" alt="image" src="https://github.com/user-attachments/assets/657c9319-c91b-4482-94cf-2d830f92bdda" />

2.3.8 Представити перегляд процесів з використанням дерева виклику (Tree), 
використовуючи утиліту HTOP.
<img width="978" height="640" alt="image" src="https://github.com/user-attachments/assets/81c56785-8ec2-441c-ac69-13d63d46f96d" />

###2.4 Керування станами процесів 

Знаходячись у віртуальній ОС, виконати наступні завдання. 
2.4.1 У поточному (1-му) псевдотерміналі виконати команду ping localhost у 
фоновому режимі. 
<img width="978" height="159" alt="image" src="https://github.com/user-attachments/assets/95ac5f19-83fe-4b6b-b8ab-240c1895b56e" />

2.4.2 Запустити 2-й псевдотермінал роботи із віртуальною ОС.  
<img width="743" height="426" alt="image" src="https://github.com/user-attachments/assets/b12c8ecb-383f-4c79-8fe6-79cfcfabbb7c" />
<img width="894" height="213" alt="image" src="https://github.com/user-attachments/assets/de6b77c5-88a1-417b-bcf0-17aa0714ad41" />

2.4.3 У 2-му псевдотерміналі: 
 для команди ping отримати таблицю її процесу (стовпчики PID, STAT, CMD); 
<img width="659" height="94" alt="image" src="https://github.com/user-attachments/assets/de391b71-3548-495c-895a-777534f0210d" />

 призупинити виконання процесу команди ping;
<img width="511" height="28" alt="image" src="https://github.com/user-attachments/assets/0c27b11a-dfd7-4fd9-9a6d-6552468c5561" />


 переглянути процес призупиненої команди, враховуючи background-режим; 
<img width="410" height="61" alt="image" src="https://github.com/user-attachments/assets/07742eb0-d34b-44d6-88c7-afc1960392e4" />

 отримати таблицю процесу команди ping; 
<img width="700" height="95" alt="image" src="https://github.com/user-attachments/assets/5775319d-bfbb-43f8-ac37-d131f011b6fd" />

 відновити виконання призупиненого процесу ping. 
<img width="961" height="147" alt="image" src="https://github.com/user-attachments/assets/7233cc02-7807-4589-8a3e-5a75e36df340" />

 остаточно завершити роботу процесу команди ping. 
<img width="498" height="32" alt="image" src="https://github.com/user-attachments/assets/afb1fdc1-0472-4225-b87c-788d4702ffac" />
<img width="439" height="30" alt="image" src="https://github.com/user-attachments/assets/5e2b1175-2435-4c3a-9b9c-0b8fc863bacd" />

2.4.4 У 1-му псевдотерміналі запустити команду ping localhost у режимі «background without hanging up».
<img width="699" height="103" alt="image" src="https://github.com/user-attachments/assets/7bc90e28-515c-49f7-b6d3-f9c3627e12bd" />

У другому псевдотерміналі для команди ping отримати таблицю її процесу 
(стовпчики PID, PPID, TTY, STAT, CMD) для вашого поточного користувача. 
<img width="752" height="71" alt="image" src="https://github.com/user-attachments/assets/15ae0d14-86a6-487c-a5a3-b9339ed7c8d2" />

2.4.5 Закрити перший псевдотермінал. 
<img width="412" height="81" alt="image" src="https://github.com/user-attachments/assets/a50aea85-23e6-47fa-a5d9-33cf385a625d" />

У 2-му псевдотерміналі для команди ping отримати таблицю її процесу (стовпчики 
PID, PPID, TTY, STAT, CMD) для вашого поточного користувача.
<img width="751" height="71" alt="image" src="https://github.com/user-attachments/assets/e601b7b8-3e56-46dc-abd5-b3cd071f5ba4" />

2.4.6 Завершити роботу процесу команди ping.
<img width="496" height="32" alt="image" src="https://github.com/user-attachments/assets/48a400f5-43cd-45e9-9d29-5e3d178d7772" />
<img width="438" height="37" alt="image" src="https://github.com/user-attachments/assets/4ae6a1f1-1d71-4f2e-acb9-e198b7556fb8" />


###2.5 Керування пріоритетами виконання процесів 

Знаходячись у віртуальній ОС, виконати наступні завдання. 
2.5.1 У 1-му псевдотерміналі послідовно запустити три рази команду ping localhost 
у фоновому режимі, враховуючи наступне: 
 команду необхідно виконати від імені користувача root; 
 команда повинна посилати мережеві запити кожні 0.0001*n секунди, де n – номер вашого варіанту; 
  рекомендується приховувати всі повідомлення команди перенаправляючи їх до пристрою /dev/null. 
<img width="736" height="187" alt="image" src="https://github.com/user-attachments/assets/11c4081c-dffd-45a8-80cd-e26d90a6249d" />

2.5.2 У 2-му псевдотерміналі переглянути таблицю процесів, пов’язаних із запущеними у попередньому завданні, враховуючи набір стовпчиків PID, PPID, TTY, STAT, NI,% CPU, CMD.  
<img width="839" height="118" alt="image" src="https://github.com/user-attachments/assets/9c525dc1-129e-4f2a-afe3-fe376b1de371" />

2.5.3 У 2-му псевдотерміналі для одного із процесів встановити максимальне значення пріоритету. 
<img width="886" height="72" alt="image" src="https://github.com/user-attachments/assets/1cc4ac92-4aa0-489c-9ab7-79f85ad653cb" />

2.5.4 У 2-му псевдотерміналі для інших двох процесів встановити мінімальне значення пріоритету.
<img width="889" height="136" alt="image" src="https://github.com/user-attachments/assets/3cf3cf07-c50c-4882-8a7e-f25d8e3577a0" />

2.5.5 У 2-му псевдотерміналі переглянути таблицю процесів для трьох процесів.
<img width="839" height="113" alt="image" src="https://github.com/user-attachments/assets/236eba6b-4440-45b7-b8df-bbe524b72b22" />

2.5.6 У 2-му псевдотерміналі переглянути таблицю для трьох процесів через команду htop. Порівняти отримані значення %CPU зі значеннями, які були отримані у попередньому пункті завдання та надати висновки за результатом порівняння. 
<img width="886" height="446" alt="image" src="https://github.com/user-attachments/assets/78bb3aaf-56de-4904-a806-f35baaab0cfc" />

2.5.7 У 2-му псевдотерміналі призупинити роботу процесу, який має максимальний пріоритет. 
<img width="555" height="37" alt="image" src="https://github.com/user-attachments/assets/2d080a25-aeb5-4ba6-93fd-5482d81a23ad" />

2.5.8 У 1-му псевдотерміналі отримати список завдань, які запущені у background режимі з поточного екземпляра bash-оболонки.
<img width="695" height="100" alt="image" src="https://github.com/user-attachments/assets/b6e77300-df87-468a-9822-a4a622005fa3" />

2.5.9 У 1-му псевдотерміналі повернути призупинене завдання до foreground режиму. 
<img width="408" height="61" alt="image" src="https://github.com/user-attachments/assets/fc9b02c2-8283-4ab2-8fe0-2729ad38ffbe" />

2.5.10 У 2-му псевдотерміналі завершити роботу трьох процесів.
<img width="664" height="30" alt="image" src="https://github.com/user-attachments/assets/b84f33ee-a10a-4d50-a6cb-0d0bd90f6716" />






