# Тестовое задание Ansible (junior DevOps)

## Структура
- `ansible.cfg`: указывает на `hosts.ini` и каталог `roles/`
- `hosts.ini`: инвентори с группой `server`
- `site.yml`: корневой плейбук, применяет роль `server`
- `roles/server`: роль, копирующая локальные файлы на удалённый сервер
  - `defaults/main.yml`: переменная `files_to_copy`
  - `tasks/main.yml`: задачи с использованием `loop`
  - `files/`: файлы, которые будут скопированы

## Как запустить
1. Отредактируйте `hosts.ini`, укажите реальный хост, пользователя и ключ SSH, например:
   `server1 ansible_host=1.2.3.4 ansible_user=ubuntu ansible_ssh_private_key_file=~/.ssh/id_rsa`
2. Запустите плейбук:

```bash
ansible-playbook site.yml
```

## Что сделано
- Роль создаёт каталог `/opt/example` и копирует несколько файлов из `roles/server/files/` на сервер, используя переменную `files_to_copy` и ключевое слово `loop`.

## Проверка Nginx+PHP (docker)
- В репозитории есть пример `var/local/sandboxes/dev/www/index.php`.
- После запуска docker‑окружения откройте `http://localhost:1243/` — вы увидите JSON с версией PHP и временем. Если отображается, значит связка `nginx -> php-fpm` работает.

## Вопросы по заданию
- Что использовано?
  - Одна роль `server`, копирование выполняется модулем `copy` в цикле `loop`.

- В чём разница между `with_items` и `loop`?
  - `loop` — современный единый механизм циклов (Ansible 2.5+), заменяет старые `with_*`. Лучше работает со сложными структурами данных. `with_items` — устаревший вариант, поддерживается для совместимости, но не рекомендуется.

- Что делать, если что‑то не работает?
  - Повысить подробность вывода: `ansible-playbook -vvv site.yml`
  - Проверить значения переменных: добавьте задачу `debug: var=files_to_copy`
  - Убедиться, что файлы лежат в `roles/server/files/`
  - Проверить подключение по SSH: `ansible server -m ping` 