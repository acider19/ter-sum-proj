# Итоговый проект модуля "Облачная инфраструктура. Terraform".

*Автор*: **Муравский Артем**

Проект разворачивает инфраструктуру в Yandex Cloud для запуска web-приложения в Docker на виртуальной машине с подключением к Managed MySQL.

[Техническое задание](TZ.md)

## Что создается

- VPC и subnet.
- Security Group с портами `22`, `80`, `443`.
- VM с Docker и Docker Compose.
- Yandex Managed Service for MySQL.
- MySQL database и user.
- Yandex Container Registry.
- LockBox secret для пароля БД.
- Object Storage backend для Terraform state.

## Репозиторий приложения

Приложение находится в отдельном репозитории:

```text
https://github.com/acider19/shvirtd-example-python/tree/ter-sum-proj
```

Ручной деплой приложения описан там:

```text
https://github.com/acider19/shvirtd-example-python/blob/ter-sum-proj/DEPLOY.md
```

## Структура проекта

```text
.
├── backend/        # отдельный проект Terraform для создания удаленного backend под state основного проекта
├── lockbox/        # отдельный проект Terraform для создания LockBox секрета для доступа к БД
├── modules/        # модули Terraform
├── img/            # скриншоты
├── backend.tf
├── cloud-init.yaml
├── main.tf
├── providers.tf
├── variables.tf
└── README.md
```

## Подготовка

Нужны:

- установленный Terraform;
- установленный и настроенный Yandex Cloud CLI;
- установленный Docker;
- SSH key;
- service account key для Terraform provider.

## Порядок запуска инфраструктуры

### 1. Backend

Первичная настройка удаленного Terraform state:

```bash
cd /path/to/ter-sum-proj/backend
terraform init
terraform apply
```

После создания bucket скопировать backend config в `backend.tf` основного проекта.

### 2. LockBox

Создать secret с паролем БД:

```bash
cd /path/to/ter-sum-proj/lockbox
terraform init
terraform apply
```

Основной проект читает пароль из LockBox через `data.yandex_lockbox_secret_version_entry`.

Сервисному аккаунту, от имени которого запускается основной Terraform-проект, должны быть заранее выданы права на чтение содержимого секрета: `lockbox.payloadViewer`.

### 3. Основная инфраструктура

```bash
cd /path/to/ter-sum-proj
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

## Docker image

Docker image собирается отдельно от Terraform:

```bash
cd /path/to/shvirtd-example-python

docker build --platform linux/amd64 \
  -f Dockerfile.python \
  -t cr.yandex/<registry_id>/python_server:latest .

docker push cr.yandex/<registry_id>/python_server:latest
```

Подробности в инструкции приложения:

```text
https://github.com/acider19/shvirtd-example-python/blob/ter-sum-proj/DEPLOY.md
```

## Проверка

Проверить контейнеры на VM:

```bash
ssh student@<vm_public_ip> 'cd ~/app && docker compose -f compose.cloud.yaml ps'
```

Проверить приложение:

```bash
curl http://<vm_public_ip>
curl http://<vm_public_ip>/requests
```

Ожидаемо:

- `/` возвращает текущее время и IP;
- `/requests` возвращает записи из MySQL.

## Скриншоты

### VM

![vm](img/vm.png)

### Security Group

![security-group](img/security-group.png)

![security-group2](img/security-group2.png)

### Managed MySQL

![mdb](img/mdb.png)

### Database и User

![mdb-user-db](img/mdb-user-db.png)

![mdb-user-db2](img/mdb-user-db2.png)

### Container Registry

![registry](img/registry.png)

### LockBox

![lockbox](img/lockbox.png)

### Terraform Backend

![terraform-backend](img/terraform-backend.png)

### Docker Compose на VM

![docker-ps](img/docker-ps.png)

### Приложение

![app](img/app.png)

### Записи в БД

![requests](img/requests.png)

## Перспективные направления для улучшения

- автоматизировать деплой приложения на VM
- добавить CI/CD для сборки и push Docker image
- убрать ручное заполнение `.env` на VM
- написать скрипт для полного автоматического деплоя инфраструктуры и приложения
