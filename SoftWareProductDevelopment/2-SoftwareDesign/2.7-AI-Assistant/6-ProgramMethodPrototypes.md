# Прототипи методів програмних класів ПП SafeEngineer-Sleep-Respect

| Клас | Прототип методу | Опис методу | FR |
|---|---|---|---|
| `WorkType` | `+{static} listWorkTypes(): List<WorkType>` | надає перелік видів робіт, для яких існує пояснення правил безпеки праці | FR1.1 |
| `Engineer` | `+selectWorkType(workType: WorkType): void` | інженер обирає вид робіт з переліку видів робіт | FR1.2 |
| `Explanation` | `+{static} provideExplanation(workType: WorkType): Explanation` | надає пояснення правил безпеки праці (правила, ілюстрації, нормативний документ) для обраного виду робіт | FR1.3 |
| `UnderstandingTest` | `+provideQuestions(): List<Question>` | надає контрольні запитання тесту з варіантами відповіді | FR1.4 |
| `UnderstandingTest` | `+acceptAnswers(engineer: Engineer, chosenOptions: List<AnswerOption>): TestResult` | приймає обрані інженером варіанти відповіді та створює результат тесту | FR1.5 |
| `TestResult` | `+evaluateResult(): boolean` | обчислює кількість правильних відповідей і встановлює ознаку «позитивний» (не менше 90 %) | FR1.6 |
| `Engineer` | `+listAssignedTasks(): List<EngineeringTask>` | надає перелік інженерних задач, у яких інженер є виконавцем, впорядкований за терміном виконання | FR2.1 |
| `Engineer` | `+selectTask(task: EngineeringTask): void` | інженер обирає інженерну задачу з переліку інженерних задач | FR2.2 |
| `EngineeringTask` | `+provideTaskDescription(): EngineeringTask` | надає опис інженерної задачі (характеристики задачі та пояснення правил для її виду робіт) | FR2.3 |
| `EngineeringTask` | `+requestStart(engineer: Engineer): void` | приймає запит інженера на початок виконання інженерної задачі | FR2.4 |
| `Engineer` | `+calculateSleepDuration(): int` | обчислює тривалість сну інженера за останні 24 години в хвилинах | FR2.5 |
| `SleepWarning` | `+{static} createWarning(task: EngineeringTask, sleepDuration: int): SleepWarning` | створює попередження про недосипання, якщо тривалість сну менша за 360 хвилин | FR2.5 |
| `EngineeringTask` | `+changeStatusToInProgress(testResult: TestResult): void` | встановлює стан задачі «виконується», якщо результат тесту для виду робіт задачі позитивний | FR2.6 |
| `EngineeringTask` | `+acceptReport(report: TaskReport): void` | приймає опис результату виконання інженерної задачі | FR2.7 |
| `TaskReport` | `+shareWithColleagues(): List<User>` | надає опис результату колегам інженера для оцінювання інженерного внеску | FR2.8 |
| `Department` | `+listColleagues(engineer: Engineer): List<User>` | визначає колег інженера – користувачів того самого підрозділу | FR2.8 |
