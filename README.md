# 🚀 Enterprise n8n Automation Engine (Hybrid Cloud)

Professional-grade, self-hosted deployment of **n8n** optimized for the **Render Hybrid-Cloud Architecture**. This setup leverages an external **Supabase Managed PostgreSQL** cluster for high durability and state persistence, while utilizing **Docker-orchestrated** compute on Render's globally distributed edge.

---

## 🏛️ System Architecture

```mermaid
graph TD
    User([User / Webhook Source]) -->|HTTPS/TLS 1.3| Render[Render Web Service]
    subgraph Compute
        Render -->|Docker Container| n8n[n8n core engine]
    end
    subgraph Data Persistence
        n8n -->|Direct IPv4 / Session Pooling| Supabase[(Supabase Managed DB)]
    end
    subgraph Availability Monitoring
        CronJob([cron-job.org]) -->|Health Check Ping| Render
    end
```

---

## 🛠️ Technical Specifications

| Component | Specification |
| :--- | :--- |
| **Compute Engine** | Dockerized n8n (LTS Image) |
| **Orchestration** | Render Blueprints (Infrastructure as Code) |
| **Database** | PostgreSQL 15+ (Supabase Cloud) |
| **Networking** | IPv4-Compatible Session Pooling (Port 6543) |
| **Memory Opt** | Execution Process Isolation (Main Mode) |
| **Security** | 256-bit AES Encryption for Credentials |

---

## 🔐 Security & Compliance

This deployment is hardened with the following enterprise security patterns:

1.  **Encryption at Rest**: All sensitive credentials (API keys, OAuth tokens) are encrypted in the PostgreSQL database using a unique 256-bit `N8N_ENCRYPTION_KEY`.
2.  **Encrypted In-Transit**: All communications between Render and Supabase are forced via SSL/TLS.
3.  **Basic Authentication**: Mandatory Admin-level authentication enabled via the `N8N_BASIC_AUTH` framework.
4.  **Environment Variable Isolation**: Zero sensitive data is committed to source control. All secrets are managed via the Render Protected Environment system.

---

## 🚀 Rapid Deployment Guide

### 1. Database Provisioning
Initialize a managed PostgreSQL instance on **Supabase**. Obtain the **Session Pooling** hostname and credentials from the Database settings.

### 2. Deployment Infrastructure
1.  Fork this repository to your organization.
2.  Connect the repository to **Render** as a new **Web Service**.
3.  Apply the `render.yaml` Blueprint configuration.

### 3. Environment Configuration
Configure the following mandatory variables in the Render dashboard:

| Variable | Requirement |
| :--- | :--- |
| `DB_POSTGRESDB_HOST` | Supabase Pooler Host (IPv4) |
| `N8N_ENCRYPTION_KEY` | High-entropy random string |
| `N8N_BASIC_AUTH_PASSWORD` | Enterprise-grade password |
| `WEBHOOK_URL` | Deployment-specific FQDN |

---

## 📈 Operational Maintenance

### Zero-Inactivity (Keep-Alive)
Render's free tier utilizes a sleep-mode after 15 minutes of inactivity. To ensure 99.9% availability for critical webhooks, implement a high-frequency ping:
*   **Endpoint**: `https://YOUR-INSTANCE.onrender.com/healthz`
*   **Frequency**: Every 10 minutes
*   **Provider**: Recommended [cron-job.org] or internal uptime monitoring.

### Resource Management
The engine is configured with `--max-old-space-size=450` to fit within a 512MB RAM constraint. For large-scale data processing (JSON files > 10MB), consider upgrading the Render compute plan.

---

## 📄 License
This deployment framework is licensed under the MIT License.
