# Результати верифікації UML-діаграми прототипу програмних класів ПП SafeEngineer-Sleep-Respect

Перевірено файли `6-UMLProgramClassesProto.puml` і `6-ProgramMethodPrototypes.md` на відповідність рекомендаціям `7-ProgramClassesProto-Info.md`, концептуальній діаграмі `2.1-ConceptModel/UML-ConceptClasses.puml` та функціональним вимогам `1.3.1-FR/README.md`.

## 1. Класи

**Виявлені невідповідності:** не виявлено.

**Коментар щодо відповідності рекомендаціям:**
- Усі 19 концептуальних класів перетворено на програмні класи з англомовними назвами, наприклад, «Інженерна задача» → `EngineeringTask`, «Попередження про недосипання» → `SleepWarning`.
- Додатково створено перелік `enum TaskStatus`. Це не штучний клас шаблону проєктування (рекомендація 4): його значення визначено в глосарії (термін 11 «стан інженерної задачі»).
- Класів шаблонів MVC, абстрактних класів чи класів-сервісів немає.

## 2. Атрибути

**Виявлені невідповідності:**
1. **Подвійні штучні атрибути для одного зв'язку.** Рекомендація 1 пропонує штучний атрибут з боку «one» **або** з боку «many». На діаграмі для кількох зв'язків створено обидва:
   - `Engineer.tasks` та `EngineeringTask.executor`;
   - `Department.members` та `User.department`;
   - `WorkType.explanation` та `Explanation.workType`;
   - `UnderstandingTest.results` та `TestResult.test`.

   Це не помилка UML: двонаправлена навігація допустима. Але виникає надлишковість, яку при реалізації треба буде синхронізувати.

**Коментар щодо відповідності рекомендаціям:**
- Усі атрибути мають тип: `string(n)` з розміром із словника атрибутів, `int`, `boolean`, `date`, `datetime`, `List<…>`.
- Атрибути класу `User` мають видимість `#`, тож класи-нащадки `Engineer`, `Manager` та `SafetyOfficer` мають до них доступ (рекомендація 2).
- Атрибути інших класів приватні (`-`), що забезпечує інкапсуляцію.
- Штучні атрибути зі складним типом названо за назвою зв'язку: `explanations` («створює»), `chosenOptions` («містить обрані»), `warnings` («стосується»).

## 3. Методи

**Виявлені невідповідності:**
1. `EngineeringTask.provideTaskDescription(): EngineeringTask` повертає об'єкт, на якому його викликано. Фактично це метод прямого читання (get), який рекомендація 5 радить не створювати. Краще повертати окрему структуру опису або перенести FR2.3 у статичний метод пошуку задачі.
2. `Engineer.selectWorkType(workType)` та `Engineer.selectTask(task)` повертають `void` і не змінюють жодного атрибута класу `Engineer`: на діаграмі немає атрибута «обраний вид робіт / обрана задача». Вони описують дію користувача (FR1.2, FR2.2), яка відбувається в інтерфейсі. Варто або додати атрибути вибору, або повертати наступний об'єкт сценарію, наприклад, `selectWorkType(...): Explanation`.

**Коментар щодо відповідності рекомендаціям:**
- Методів `get…` / `set…` немає (рекомендація 5).
- Назви методів англомовні та поєднують дію з об'єктом: `calculateSleepDuration`, `provideQuestions`, `changeStatusToInProgress`, `shareWithColleagues` (рекомендація 3).
- Методи описано лише прототипами, без деталізації реалізації.

## 4. Зв'язки

**Виявлені невідповідності:** не виявлено.

**Коментар щодо відповідності рекомендаціям:**
- Збережено всі зв'язки концептуальної діаграми з тими самими кратностями:
  - 3 узагальнення `User` → `Engineer` / `Manager` / `SafetyOfficer`;
  - 13 асоціацій;
  - 6 агрегацій, наприклад, `Explanation "1" o-- "1..10" SafetyRule`, `Question "1" o-- "2..4" AnswerOption`.
- Додано лише залежність `EngineeringTask ..> TaskStatus`, яка показує використання переліку.

## 5. Матриця відстежуваності FR → метод

| FR | Клас.метод | Висновок |
|---|---|---|
| FR1.1 | `WorkType.listWorkTypes()` | покрито |
| FR1.2 | `Engineer.selectWorkType()` | покрито (див. зауваження 3.2) |
| FR1.3 | `Explanation.provideExplanation()` | покрито |
| FR1.4 | `UnderstandingTest.provideQuestions()` | покрито |
| FR1.5 | `UnderstandingTest.acceptAnswers()` | покрито |
| FR1.6 | `TestResult.evaluateResult()` | покрито |
| FR2.1 | `Engineer.listAssignedTasks()` | покрито |
| FR2.2 | `Engineer.selectTask()` | покрито (див. зауваження 3.2) |
| FR2.3 | `EngineeringTask.provideTaskDescription()` | покрито (див. зауваження 3.1) |
| FR2.4 | `EngineeringTask.requestStart()` | покрито |
| FR2.5 | `Engineer.calculateSleepDuration()`, `SleepWarning.createWarning()` | покрито |
| FR2.6 | `EngineeringTask.changeStatusToInProgress()` | покрито |
| FR2.7 | `EngineeringTask.acceptReport()` | покрито |
| FR2.8 | `TaskReport.shareWithColleagues()`, `Department.listColleagues()` | покрито |

Усі 14 FR мають щонайменше один метод, і кожен із 16 методів пов'язаний з FR.

## 6. Загальний висновок

Діаграма відповідає рекомендаціям щодо класів, типів і видимості атрибутів, а також зберігає всі зв'язки концептуальної моделі.