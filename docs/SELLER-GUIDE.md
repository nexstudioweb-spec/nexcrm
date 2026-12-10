# NexMoney: Seller Guide (for Nex Studio)

How to put NexMoney online and give clients access.

## Put it online (Render)

1. On render.com, choose **New → Blueprint** and connect the GitHub repository. Render reads `render.yaml` and creates the web service and its PostgreSQL database.
2. Fill in the values Render asks for:
   - `APP_KEY`: exactly 32 random letters and numbers. Save it somewhere safe and never change it.
   - `APP_URL`: the site address, for example `https://nexmoney.onrender.com`.
   - `SITE_OWNER`: your email.
   - Email settings (see below).
3. Deploy. Open the site and register: the first account becomes the admin (you).
4. Paid Render database plans include daily backups. Free databases are deleted after a trial period, so use a paid plan for clients.

## Email (password resets and invites)

Using Gmail:

1. Turn on 2-step verification on the Gmail account.
2. Create an **app password** at myaccount.google.com → Security → App passwords.
3. Set `MAIL_HOST=smtp.gmail.com`, `MAIL_USERNAME` = the Gmail address, `MAIL_PASSWORD` = the app password, `MAIL_FROM` = the same address.

For many clients, a sending service (Brevo, Mailgun, Amazon SES) is more reliable than Gmail.

## Add a client

1. Log in as admin and go to **Options → System settings → User administration**.
2. Type the client's email under **Invite new user** and click **Invite user**.
3. The invite link appears in the list. It is also emailed if email is set up. You can send it on WhatsApp too.
4. The client opens the link and registers. Each client sees only their own data.

Registration is closed to the public: people can only join with an invite.

## Remove a client

**User administration** → the client's row → **Delete**. This removes their data permanently.

## Licence rules (AGPL-3.0)

NexMoney is based on Firefly III, which is licensed under AGPL-3.0:

- Keep the `LICENSE` and `COPYING` files and the Firefly III credits.
- Give clients access to the source code on request, including your changes. The public GitHub repository covers this.
- Charge for setup, hosting, support and training, which is what clients pay for.

## Run it on the laptop

Double-click `start-nexmoney.bat`, keep the window open, and open http://localhost:8000.
