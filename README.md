# Terraform и GitHub
Учебный проект управляет репозиторием devops-terraform-lab и его webhook.
Проверено в Ubuntu WSL, Terraform 1.13.5, integrations/github 6.7.5, Mastercard/restapi 3.0.0.
Версия 6.7.2 выдала InternalValidate. Для локального зеркала проверяйте SHA256 пакетов.
В исходном запуске правило main создано через github_branch_protection с enforce_admins.
Для чтения GraphQL потребовал дополнительную область доступа. В текущем состоянии
требования review существующей ветки обновляются через REST. Для нового репозитория
создайте защиту main с обязательным одобрением, включая администраторов, до настройки REST.
Пустой collaborator_login оставляет приглашение отключённым. Укажите согласованный логин,
когда проверяющий готов. По завершении опытов webhook отключён.
## Локальный запуск
1. Выполните umask 077. Создайте terraform.tfvars по примеру без публикации параметров.
2. Выполните read -rs GITHUB_TOKEN и export GITHUB_TOKEN TF_VAR_access="$GITHUB_TOKEN".
3. Выполните terraform init, terraform fmt -check, terraform validate.
4. Сохраните terraform plan -out=lab.tfplan. Изучите terraform show lab.tfplan локально.
5. Если план соответствует задаче, выполните terraform apply lab.tfplan.
6. Проверьте terraform state list, затем terraform plan -detailed-exitcode.
7. Завершите сеанс командой unset GITHUB_TOKEN TF_VAR_access.
Локальный state связывает ресурсы с их ID. Если он утрачен, сначала проверьте
существующие объекты и используйте terraform import. Не коммитьте state или планы.
У правила установлен prevent_destroy. Не удаляйте рабочую защиту до окончания проверки.
