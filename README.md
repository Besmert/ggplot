# Модуль 1: База данных для работы с партнерами

## Структура БД
- **PartnerTypes** - типы партнеров
- **Partners** - информация о партнерах
- **Products** - продукция компании
- **ProductSales** - история продаж

## Связи
- Partners → PartnerTypes (многие к одному)
- ProductSales → Partners (многие к одному)
- ProductSales → Products (многие к одному)

## Файлы
- `database.sql` - скрипт создания
- `partners.db` - база данных SQLite
- `diagram.pdf` - ER-диаграмма