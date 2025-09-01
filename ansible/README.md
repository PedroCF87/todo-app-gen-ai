
# Ansible Playbook para GCP via gcloud SSH (Cloud IAP)

## Visão Geral
Este playbook prepara uma VM Linux no Google Cloud para rodar aplicações Node.js/Next.js em produção, com hardening, Nginx, PM2 e monitoramento via Google Ops Agent.

## Pré-requisitos
- Python 3 e Ansible instalados localmente
- Autenticação gcloud ativa (`gcloud auth login` e `gcloud config set project <seu_project_id>`)
- Permissão para usar `gcloud compute ssh` na(s) VM(s)

## Configuração
1. **Edite as variáveis** em `group_vars/all.yml` conforme seu ambiente (usuário, domínio, diretório, portas, etc).
2. **Edite o inventário** em `inventory_gcloud.yml`:
    - Ajuste `gcp_project`, `gcp_zone`, `ansible_host` e `ansible_user` para sua VM.

Exemplo:
```yaml
all:
   vars:
      ansible_connection: local
      ansible_python_interpreter: "{{ ansible_playbook_python }}"
   children:
      todo_app:
         hosts:
            your-instance-name:
               ansible_host: your-instance-name
               ansible_user: your-username
               gcp_project: your-gcp-project
               gcp_zone: us-central1-a
```

## Execução
Execute o playbook usando o inventário gcloud:
```bash
cd ansible
ansible-playbook -i inventory_gcloud.yml playbook.yml
```

**Importante:**
- Todo o provisionamento é feito via `gcloud compute ssh` (Cloud IAP). Não é necessário (nem permitido) acesso SSH tradicional.
- O playbook pode ser executado quantas vezes quiser (idempotente).

## Estrutura dos Roles
- `common`: Pacotes base, usuário/grupo, diretórios
- `security`: Hardening SSH
- `nodejs`: Node.js & PM2
- `nginx`: Reverse proxy, headers de segurança, SSL-ready
- `ops_agent`: Google Cloud Ops Agent

## Customização
- **Habilitar Nginx**: `nginx_placeholder_enabled: true` em `group_vars/all.yml`
- **Usuário/grupo/app**: Edite `app_user`, `app_group`, `app_home`
- **Node.js**: Edite `nodejs_version`
- **SSH**: Edite `ssh_permit_root_login`, `ssh_password_auth`

---

**Dúvidas ou problemas?**
Abra uma issue ou consulte os comentários nos arquivos de role.
