## Основи керування файлами у файловій системі Unix-подібних ОС

### Основи керування віртуальними ОС

2.1.9 Встановити з’єднання з віртуальною ОС через SSH-протокол.
![image](https://github.com/user-attachments/assets/c8b60a73-739b-4b28-a699-ae9d8babc3da)

2.2 Створення віртуальної машини через інтерфейс командного рядку
2.2.7 Зберегти всі команди керування віртуальною машиною, які було виконано у попередніх пунктах, у файлі CreateVMSurname.sh:
![image](https://github.com/user-attachments/assets/ed21451e-607c-4c02-b36e-4677c58bedbc)
![image](https://github.com/user-attachments/assets/d072dd04-652c-4612-8a43-7639b614433a)

2.3.9 Змінити пароль вашого облікового запису користувача ОС Linux.
![image](https://github.com/user-attachments/assets/070306da-2389-4217-b67e-9f4c5871f17d)

2.3.10 Завершити роботу у віддаленому псевдотерміналі через команду exit
![image](https://github.com/user-attachments/assets/0d6ed6d8-f99d-474c-b230-970a2a240fd3)

2.3.11 Знаходячись на локальному комп’ютері, виконати генерацію SSH-ключів за алгоритмом ED25519.
![image](https://github.com/user-attachments/assets/00741d3e-1ef7-44da-9026-20f4976dfa00)
![image](https://github.com/user-attachments/assets/80d90ae7-e1c2-41e4-b1bc-01c79d522f4e)

2.3.12 Виконати команду з налаштування встановлення з’єднання із терміналом ОС Linux без необхідності введення паролю користувача.
![image](https://github.com/user-attachments/assets/bd5f1ce3-2131-41b4-926e-95d3964ff755)

2.3.13 Виконати повторне з’єднання з віддаленим псевдотерміналом ОС Linux без необхідності введення паролю користувача. (необхідність введення паролю залишилась; не виходить виправити)
![image](https://github.com/user-attachments/assets/558dbce6-54e4-4c27-88a6-124c8bfe420c)

2.3.14 Завершити роботу у віддаленому псевдотерміналі.
![image](https://github.com/user-attachments/assets/6dc4e0ce-a81a-4674-9e2e-8fb374668aca)

2.3.15 Вимкнути режим безпарольного SSH-з’єднання з віддаленим сервером.
![image](https://github.com/user-attachments/assets/321a60d6-5042-48a3-8c36-8d6e047ee98d)

2.4 Створення групи користувача та облікового запису користувача ОС Linux

2.4.1 Встановити SSH-з’єднання із віртуальною![image](https://github.com/user-attachments/assets/5b422cf3-7cfa-493d-b2f2-9613d69659d4)
 ОС Linux, яка створена у розділі 2.1.

2.4.2 Створити групу користувача, назва якої співпадає з назвою вашої студентської групи транслітерацією, наприклад, AI211;
![image](https://github.com/user-attachments/assets/647a6d98-8628-4e23-aa22-be4074e629bf)
![image](https://github.com/user-attachments/assets/96e23b25-ddd4-43bc-9930-7b3680b250ab)
![image](https://github.com/user-attachments/assets/ce127ef9-5356-4747-ad41-7037de117292)

2.4.3 З використанням не інтерактивної команди створити обліковий запис
користувача з урахуванням того, що:
 ім`я користувача співпадає з об’єднаними вашим прізвищем та іменем
транслітерацією, наприклад, blazhko_oleksandr;
 каталог користувача = ім’я користувача;
 шлях до оболонки командного рядку = /bin/bash
 користувач входить до раніше створеної групи.
![image](https://github.com/user-attachments/assets/0b5c0a5d-0d6d-4ad8-907c-a6a10320de01)

2.4.4. Запустити другий псевдотермінал Git Bash та ще раз з’єднатися з віртуальною ОС Linux під іменем створеного користувача. Розташувати на екрані два псевдотермінали поряд одним з одним: один термінал з основним користувачем, другий термінал зі створеним користувачем.
![image](https://github.com/user-attachments/assets/99fe58f0-9029-4986-9b9c-9fbe4debed42)

2.4.5. У другому псевдотерміналі отримати на екран з файлу /etc/password один рядок з описом облікового запису створеного користувача, а з файлу /etc/group – рядок з описом створеної групи, використовуючи команду grep.
![image](https://github.com/user-attachments/assets/3137e38e-e5bc-46ae-bbee-c65ed8cf0b7b)

2.4.6. У другому псевдотерміналі отримати на екран список активних псевдотерміналів користувача, який працює у першому псевдотерміналі.
![image](https://github.com/user-attachments/assets/7602ffff-7809-4914-8039-b3d2da82889a)

2.4.7. У другому псевдотерміналі виконати команду передачі повідомлення до першого псевдотерміналу, вказавшу рядок з вашим прізвищем та ім’ям, після чого завершити роботу з командою внесення.
![image](https://github.com/user-attachments/assets/ac8c7d68-7d15-475c-ba6e-72eb59963825)
![image](https://github.com/user-attachments/assets/68ea8253-f090-4b59-b219-0640b4d62963)
![image](https://github.com/user-attachments/assets/a0c56ed8-1805-4b4e-916c-fa41758ee195)
![image](https://github.com/user-attachments/assets/c6f5f602-25b6-42eb-aed3-29f97afb225a)

2.4.8. Повторити попереднє завдання, використовуючи перенаправлення потоків.
![image](https://github.com/user-attachments/assets/4cbca3db-a422-4d0e-ae10-efbbf8ba21c4)
![image](https://github.com/user-attachments/assets/d4902282-e71d-45cc-a89b-6b5599eac5e9)

2.4.9. У першому псевдотерміналі виконати команду блокування повідомлень та повторити попереднє завдання.
![image](https://github.com/user-attachments/assets/8d846218-f332-4076-bcbe-a55d56fcc39a)
![image](https://github.com/user-attachments/assets/d1597a17-398e-407b-8467-63a04d27b758)

2.4.10. У першому псевдотерміналі видалити обліковий запис користувача, створений у пункті 2.3.3
![image](https://github.com/user-attachments/assets/53cc5f02-199a-41a2-b54e-b324b4712d88)

2.4.11. У першому псевдотерміналі видалити групу, створену у пункті 2.3.2.
![image](https://github.com/user-attachments/assets/00877bd1-2459-40f7-8f65-844bddda11a2)
