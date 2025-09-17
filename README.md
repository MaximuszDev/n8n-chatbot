# N8N Modular Chatbot

## Описание
Этот проект демонстрирует модульного чат-бота на базе [n8n](https://n8n.io) с интеграцией AI (LLM).
Бот построен с модульной архитектурой и поддерживает:

- Идентичность и стиль общения (persona + тональность)
- Персонализацию (обращение по имени)
- Учёт местоположения
- Цены и услуги (MySQL)
- Правила ценообразования
- Обработку фото (AI Vision API)
- Память (Redis)
- Специальные ответы (FAQ)
- Начальное сообщение
- Маршрутизацию (Intent classification)

## Архитектура
Главный workflow `chatbot_main.json`:
1. Webhook принимает сообщение
2. Парсинг входных данных
3. Проверка памяти (Redis)
4. Классификация намерений (OpenAI)
5. Маршрутизация в нужный модуль (pricing, photo, memory, faq)
6. Формирование ответа

## Запуск
```bash
docker-compose up -d
```

Импортируйте workflow файлы из папки `workflows` в n8n.

Пример запроса:
```bash
curl -X POST http://localhost:5678/webhook/chatbot \
  -H "Content-Type: application/json" \
  -d '{"session_id":"s1","user_id":"u1","message":"Сколько стоит уборка кухни?","metadata":{"geo":"Almaty","name":"Иван"}}'
```

Пример ответа:
```json
{
  "reply": "Иван, уборка кухни в Алматы будет стоить 1650₸ с учётом регионального коэффициента. Хотите оформить заказ?",
  "actions": [{"type":"book","params":{"service":"kitchen_cleaning"}}]
}
```
