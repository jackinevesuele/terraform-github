# Terraform и GitHub. Практическая работа № 13

В репозитории сохранена итоговая конфигурация после очистки. В управлении Terraform остался [devops-terraform-lab](https://github.com/jackinevesuele/devops-terraform-lab). Временные webhook и правило main удалены.

## Проверка с одного аккаунта

[PR № 1](https://github.com/jackinevesuele/devops-terraform-lab/pull/1) содержит две редакции README. Для 1897f8c и 2dd6c49 GitHub ответил HTTP 422 при попытке автора одобрить свой PR. В обоих случаях было ноль одобрений. PR закрыт без слияния. Сброс одобрения другого участника в этом опыте не проверялся.

[Конфигурация до очистки](https://github.com/jackinevesuele/terraform-github/tree/ea3ca50cfa8c7f53a4636f1bb203e967089d075f) включает HCL для защиты и webhook. Ресурс участника имел count = 0. Для существующего правила требования к ревью обновлялись через Mastercard/restapi 3.0.0.

## Проверка проекта

Использованы Terraform 1.13.5 и integrations/github 6.7.5. Версия 6.7.2 вернула InternalValidate. Для локального зеркала проверяйте SHA-256 дистрибутива.

1. В рабочем каталоге с сохранённым state задайте github_owner в локальном terraform.tfvars по примеру. Передайте GITHUB_TOKEN через окружение.
2. Выполните terraform init, terraform fmt -check и terraform validate.
3. Проверьте terraform state list и terraform plan -detailed-exitcode. Код 0 означает совпадение конфигурации с GitHub.
4. Выполните unset GITHUB_TOKEN. Не добавляйте в Git планы, переменные и state.

В новой копии без state сначала проверьте наличие репозитория и при необходимости используйте terraform import github_repository.lab devops-terraform-lab.
