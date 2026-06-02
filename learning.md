### 1. What is lint?
**Better answer:**
Lint in Flutter (or programming in general) refers to rules and checks that help developers follow good coding practices.
Lint warnings help improve code quality, readability, maintainability, and can also prevent potential bugs.
We can ignore some lint rules, but following them generally helps us write cleaner and safer code.
---
### 2. Why not use `print()` in production code?
Your current explanation is not fully correct.
**Better answer:**
Using `print()` in production code is not recommended because:
* It can expose sensitive information in logs.
* Too many print statements make debugging harder.
* `print()` does not provide structured logging like log levels (info, warning, error).
* Excessive logging may affect performance slightly.
* In production, proper logging tools are preferred instead of raw prints.
In Flutter, developers often use packages like `logger` or Dart’s `debugPrint()` during development.
> The “people with root access can see the print” part is technically possible for logs, but that’s not the main reason interviewers expect.
Also this part is incorrect:
> “print need to pass object, which is a superclass…”
That is not really related to why `print()` is avoided.


```if(kDebugMode)
                  {print("Helloworld");}
                  },
``` 
Use this code to check if the project is in debug mode if only it is in debug mode then only use print
---
### 3. What is debug mode?
Your answer is incomplete.
**Better answer:**
Flutter has 3 main modes:
* **Debug mode**
  * Used during development.
  * Supports hot reload.
  * Includes debugging tools and assertions.
  * Performance is slower because it is not optimized.
* **Release mode**
  * Used for production apps.
  * Fully optimized for performance.
  * Debugging features are removed.
* **Profile mode**
 * Used to measure app performance.
  * Similar to release mode but still allows performance profiling tools.
If someone specifically asks “What is debug mode?”, you can say:
> Debug mode is a development mode in Flutter that helps developers test and debug applications using tools like hot reload, assertions, and detailed error messages.

