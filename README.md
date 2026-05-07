# n8n Free Deployment on Render (2025)

This setup allows you to run n8n for free on Render's free tier with persistent data via Supabase.

## 1. Prerequisites
1.  **Supabase Account**: Create a project at [supabase.com](https://supabase.com) and get your Postgres connection details (Host, DB Name, User, Password).
2.  **Render Account**: Create an account at [render.com](https://render.com).
3.  **Cron-Job.org Account**: For keeping the instance awake.

## 2. Deployment Steps
1.  Push this folder to a new **private** GitHub repository.
2.  In Render, click **New > Web Service**.
3.  Select your GitHub repo.
4.  Render will detect the `Dockerfile`.
5.  Add all variables from `.env.example` to the **Environment Variables** section in Render.
    *   **Crucial**: Set `WEBHOOK_URL` to your actual Render URL (e.g., `https://n8n-xyz.onrender.com/`).
6.  Deploy!

## 3. Keep-Alive (Avoid Sleep)
1.  Go to [cron-job.org](https://cron-job.org).
2.  Create a new job.
3.  URL: `https://your-n8n-url.onrender.com/healthz`
4.  Schedule: **Every 10 minutes**.
5.  This ensures Render doesn't spin down the instance due to "inactivity."

## 4. Resource Optimization
*   **Memory**: We use `N8N_EXECUTIONS_PROCESS=main` and `--max-old-space-size=450` to stay within Render's 512MB limit.
*   **Persistence**: All your workflows and credentials are stored safely in Supabase. If Render restarts, you lose nothing.

## 5. Security
*   Always keep `N8N_BASIC_AUTH_ACTIVE=true`.
*   Ensure your `N8N_ENCRYPTION_KEY` is a long, unique string. If you lose this key, you cannot recover your credentials from the database.
