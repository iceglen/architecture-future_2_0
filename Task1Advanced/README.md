# TaskAdvanced1 — Модульная инфраструктура для нескольких сред

## Описание

Переиспользуемый Terraform-модуль `vm_module` для создания виртуальных машин в Yandex Cloud с подключаемым диском. Модуль параметризован — все значения передаются через переменные, что позволяет использовать его для разных окружений (dev, stage, prod) без изменения кода модуля.

## Структура проекта

```
TaskAdvanced1/
├── modules/
│   └── vm/
│       ├── main.tf          # Ресурсы: ВМ + подключаемый диск
│       ├── variables.tf     # Входные параметры модуля
│       └── outputs.tf       # Выходные значения (id, ip, имя и т.д.)
├── envs/
│   ├── dev/
│   │   ├── main.tf          # Вызов модуля для dev
│   │   ├── variables.tf     # Переменные окружения
│   │   ├── outputs.tf       # Проброс выходов модуля
│   │   ├── providers.tf     # Настройка провайдера
│   │   └── terraform.tfvars # Параметры для dev
│   ├── stage/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   ├── providers.tf
│   │   └── terraform.tfvars # Параметры для stage
│   └── prod/
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       ├── providers.tf
│       └── terraform.tfvars # Параметры для prod
└── README.md
```

## Параметры модуля (inputs)

| Параметр | Тип | По умолчанию | Описание |
|---|---|---|---|
| `vm_name` | `string` | — | Имя виртуальной машины |
| `platform_id` | `string` | `"standard-v3"` | Идентификатор платформы |
| `zone` | `string` | `"ru-central1-a"` | Зона доступности |
| `cores` | `number` | — | Количество ядер CPU |
| `memory` | `number` | — | Объём RAM (ГБ) |
| `core_fraction` | `number` | `100` | Гарантированная доля vCPU (%) |
| `boot_disk_image_id` | `string` | — | ID образа для загрузочного диска |
| `boot_disk_size` | `number` | `10` | Размер загрузочного диска (ГБ) |
| `boot_disk_type` | `string` | `"network-hdd"` | Тип загрузочного диска |
| `secondary_disk_size` | `number` | — | Размер подключаемого диска (ГБ) |
| `secondary_disk_type` | `string` | `"network-hdd"` | Тип подключаемого диска |
| `subnet_id` | `string` | — | ID подсети для подключения ВМ |
| `nat` | `bool` | `false` | Назначить публичный IP через NAT |
| `ssh_key` | `string` | — | Публичный SSH-ключ |
| `username` | `string` | `"ubuntu"` | Имя пользователя для SSH |
| `preemptible` | `bool` | `false` | Прерываемая ВМ |
| `allow_stopping_for_update` | `bool` | `true` | Разрешить остановку ВМ для обновления |
| `environment` | `string` | — | Имя окружения (dev, stage, prod) |
| `labels` | `map(string)` | `{}` | Метки для ресурсов |

## Выходные значения (outputs)

| Выход | Описание |
|---|---|
| `vm_id` | ID созданной ВМ |
| `vm_name` | Имя созданной ВМ |
| `vm_fqdn` | FQDN созданной ВМ |
| `internal_ip` | Внутренний IP-адрес ВМ |
| `external_ip` | Внешний (NAT) IP-адрес ВМ |
| `secondary_disk_id` | ID подключённого диска |
| `secondary_disk_name` | Имя подключённого диска |

## Конфигурация окружений

| Параметр | dev | stage | prod |
|---|---|---|---|
| Ядра CPU | 2 | 4 | 8 |
| RAM (ГБ) | 2 | 8 | 16 |
| Доля vCPU (%) | 20 | 50 | 100 |
| Загрузочный диск (ГБ) | 10 | 20 | 30 |
| Тип загрузочного диска | network-hdd | network-ssd | network-ssd |
| Доп. диск (ГБ) | 10 | 30 | 50 |
| Тип доп. диска | network-hdd | network-ssd | network-ssd |
| Зона | ru-central1-a | ru-central1-b | ru-central1-c |
| Прерываемая ВМ | Да | Нет | Нет |

## Как запустить

### Предварительные требования

1. Установите [Terraform](https://developer.hashicorp.com/terraform/downloads) (>= 1.0.0).
2. Настройте доступ к Yandex Cloud (OAuth-токен или сервисный аккаунт).
3. Отредактируйте `terraform.tfvars` в нужном окружении, подставив реальные значения:
   - `cloud_id`, `folder_id` — ID вашего облака и каталога;
   - `boot_disk_image_id` — ID образа ОС (например, Ubuntu 22.04);
   - `subnet_id` — ID существующей подсети;
   - `ssh_key` — ваш публичный SSH-ключ.

### Запуск для конкретного окружения

```bash
# Перейдите в директорию нужного окружения
cd envs/dev

# Инициализация
terraform init

# Просмотр плана
terraform plan -var-file=terraform.tfvars

# Применение
terraform apply -var-file=terraform.tfvars

# Удаление ресурсов
terraform destroy -var-file=terraform.tfvars
```

Для stage и prod — аналогично, замените `dev` на `stage` или `prod`:

```bash
cd envs/stage
terraform init
terraform plan -var-file=terraform.tfvars
terraform apply -var-file=terraform.tfvars
```

```bash
cd envs/prod
terraform init
terraform plan -var-file=terraform.tfvars
terraform apply -var-file=terraform.tfvars
```

## Примечания

- Модуль **не содержит захардкоженных значений** — всё передаётся через переменные.
- Каждое окружение имеет **изолированное состояние** Terraform (отдельный state-файл).
- Для продакшена рекомендуется настроить **remote backend** (например, Yandex Object Storage).
- Значения в `terraform.tfvars` — **примеры**. Перед использованием замените плейсхолдеры на реальные ID ресурсов.
