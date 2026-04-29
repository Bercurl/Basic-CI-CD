# Basic CI/CD

Проект по настройке простого CI/CD для проекта **SimpleBashUtils**.

Цель проекта — автоматизировать сборку, тестирование и развертывание утилит `s21_cat` и `s21_grep` с помощью GitLab CI/CD.

## Описание проекта

В рамках проекта был настроен CI/CD pipeline, который выполняет следующие этапы:

1. Сборка проекта
2. Проверка кодстайла
3. Запуск интеграционных тестов
4. Ручной деплой на production-сервер
5. Дополнительно: уведомления в Telegram

## Используемые технологии

- Ubuntu Server 22.04 LTS
- GitLab
- GitLab Runner
- Bash
- Makefile
- clang-format
- SSH
- SCP
- Telegram Bot API

## Структура pipeline

Pipeline состоит из нескольких стадий:

```yaml
stages:
  - build
  - style
  - test
  - deploy