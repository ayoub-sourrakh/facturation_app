# Facturation App

## Aperçu

Cette application Rails gère des clients et des factures. Elle inclut :

- un modèle `Customer` avec `name` et `email`
- un modèle `Invoice` lié à un client
- un état de facture (`draft`, `sent`, `paid`, `overdue`)
- un service pour calculer le solde impayé d'un client
- un job qui détecte les factures échues, envoie un rappel email et les marque `overdue`

## Fonctionnalités développées

### Clients

- `Customer` a une relation `has_many :invoices`
- Les clients sont stockés dans la table `customers`

### Factures

- `Invoice` appartient à `Customer`
- Champs principaux : `amount_cents`, `due_date`, `status`
- Validation : `amount_cents` doit être présent
- Enum `status` :
  - `draft`
  - `sent`
  - `paid`
  - `overdue`

### Service métier

- `CustomerOutstandingBalance` calcule la somme des factures impayées pour un client donné
- Il additionne toutes les factures dont le statut n'est pas `paid`
- Retourne `0` si le client n'existe pas ou n'a pas de factures impayées

### Rappels de factures échues

- `OverdueInvoiceReminderJob` cherche les factures dont `due_date < Date.today`
- Il exclut les factures déjà `paid` ou déjà `overdue`
- Pour chaque facture échue :
  - envoie un email via `InvoiceMailer.reminder(invoice)`
  - met à jour le statut de la facture en `overdue`

### Emails

- `InvoiceMailer` envoie un email de rappel de facture échue
- Objet du mail : `Facture échue - #{invoice.id}`
- Mail envoyé à l'adresse email du client

## Base de données

### Migrations

- `CreateCustomers` : table `customers` avec `name`, `email` et timestamps
- `CreateInvoices` : table `invoices` avec :
  - `customer_id` (référence obligatoire)
  - `amount_cents`
  - `due_date`
  - `status` (défaut `0`)
  - timestamps

## Tests

Tests présents :

- `spec/jobs/overdue_invoice_reminder_job_spec.rb`
  - vérifie que les factures échues deviennent `overdue`
  - vérifie que les factures payées ne changent pas
  - vérifie l'envoi d'email de rappel
- `spec/mailers/invoice_mailer_spec.rb`
  - vérifie l'objet et le destinataire du mail
  - vérifie que le corps contient l'ID de la facture
- `spec/services/customer_outstanding_balance_spec.rb`
  - vérifie la somme des factures impayées
  - vérifie que les factures `overdue` sont comptées
  - vérifie le comportement quand le client n'existe pas ou n'a pas de factures

## Routes et configuration

- Actuellement, les routes définies sont minimalistes :
  - `/up` pour le contrôle de santé de l'application
- Le projet contient également des routes PWA commentées pour le manifeste et le service worker

## Exécution locale

1. Installer les dépendances :
   ```bash
   bundle install
   ```
2. Créer et migrer la base de données :
   ```bash
   rails db:create db:migrate
   ```
3. Exécuter la suite de tests :
   ```bash
   bundle exec rspec
   ```
4. Lancer le serveur Rails :
   ```bash
   rails server
   ```

## Remarques

- Le projet est structuré autour d'une logique de facturation simple
- Les emails utilisent un mailer dédié pour les rappels de factures échues
- Le système de job permet de traiter les factures échues en arrière-plan
