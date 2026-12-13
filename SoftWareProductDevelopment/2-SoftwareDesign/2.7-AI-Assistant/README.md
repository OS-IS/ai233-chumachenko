### Трансляція, верифікація та генерація результатів визначення вимог і проєктування ПП з використанням AI-асистентів

Усі Prompt-описи створено за шаблоном **PTCF** (Persona – Task – Context – Format). Кожне завдання виконувалося в окремому контексті AI-асистента CLI-типу: після завдання контекст очищається командою `/clear`.

| № | Тип задачі | Prompt-опис | Рекомендації | Вхідні файли | Результат |
|:-:|---|---|---|---|---|
| 1 | трансляція | [1-Prompt-UseCase-Translation.md](1-Prompt-UseCase-Translation.md) | [1-UseCase-Info.md](1-UseCase-Info.md) | `1.2.3-UseCaseDiagram/UseCaseDiagram.drawio` | [1-UseCase.puml](1-UseCase.puml) |
| 2 | верифікація | [2-Prompt-Vision-Verify.md](2-Prompt-Vision-Verify.md) | [2-Vision-Info.md](2-Vision-Info.md) | `1.2.1-SoftwareVision/README.md` | [2-Vision-Verify.md](2-Vision-Verify.md) |
| 3 | верифікація | [3-Prompt-UseCase-Verify.md](3-Prompt-UseCase-Verify.md) | [3-UseCase-Info.md](3-UseCase-Info.md) | `1.2.3-UseCaseDiagram/UseCase.puml` | [3-UseCase-Verify.md](3-UseCase-Verify.md) |
| 4 | верифікація | [4-Prompt-FR-Verify.md](4-Prompt-FR-Verify.md) | [4-FR-Info.md](4-FR-Info.md) | `1.3.1-FR/README.md`, `1.3.2-Glossary/README.md` | [4-FR-Verify.md](4-FR-Verify.md) |
| 5 | генерація | [5-Prompt-UseCase-Generation.md](5-Prompt-UseCase-Generation.md) | [5-UseCase-Info.md](5-UseCase-Info.md) | `1.2.1-SoftwareVision/README.md`, `1.2.2-NarrativeStory/README.md` | [5-UseCase-Generation.puml](5-UseCase-Generation.puml) |
| 6 | генерація | [6-Prompt-ProgramClassesProto-Generation.md](6-Prompt-ProgramClassesProto-Generation.md) | [6-ProgramClassesProto-Info.md](6-ProgramClassesProto-Info.md) | `2.1-ConceptModel/UML-ConceptClasses.puml`, `1.3.1-FR/README.md` | [6-UMLProgramClassesProto.puml](6-UMLProgramClassesProto.puml), [6-ProgramMethodPrototypes.md](6-ProgramMethodPrototypes.md) |
| 7 | верифікація | [7-Prompt-ProgramClassesProto-Verify.md](7-Prompt-ProgramClassesProto-Verify.md) | [7-ProgramClassesProto-Info.md](7-ProgramClassesProto-Info.md) | `2.1-ConceptModel/UML-ConceptClasses.puml`, `1.3.1-FR/README.md`, `6-UMLProgramClassesProto.puml` | [7-ProgramClassesProto-Verify.md](7-ProgramClassesProto-Verify.md) |

#### Основні висновки AI-асистента

- **Трансляція:** усі 7 акторів, 16 прецедентів та 24 зв'язки drawio-діаграми перенесено в PlantUML без втрат.
- **Бачення ПП:** присутні всі 7 ключових слів. Рекомендовано уточнити елементи THE та OUR і додати до THAT задачу «фіксування порушень правил безпеки праці».
- **Діаграма прецедентів:** прецеденти «Переглянути статистику порушень» і «Переглянути відгуки колег» не варто робити головними.
- **Функціональні вимоги:** виявлено 4 розбіжності з таблицею верифікації автора. Головна з них – немає вимоги, що встановлює стан задачі «виконана».
- **Прототип програмних класів:** покриває всі 14 FR. Є три некритичні зауваження: двонаправлені атрибути, метод-«геттер», методи вибору без зміни стану.
