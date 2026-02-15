# UserAuthApp

Простое веб-приложение на `Servlet` с авторизацией через сессию и cookie.

## Быстрый запуск одной командой

Из корня проекта:

```powershell
powershell -ExecutionPolicy Bypass -File .\run.ps1
```

Скрипт автоматически:
- скачает локальные Maven и Tomcat в `.tools` (глобальная установка не нужна),
- соберет WAR,
- задеплоит приложение в Tomcat,
- запустит сервер и проверит endpoint.

Открыть в браузере:
`http://localhost:8080/UserAuthApp/login`

Тестовые пользователи:
- `user1 / pass1`
- `user2 / pass2`

## Остановка сервера

```powershell
powershell -ExecutionPolicy Bypass -File .\stop.ps1
```
