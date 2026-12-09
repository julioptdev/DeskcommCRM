-- manifest: **Planos podem apontar para preços já existentes na Stripe:** `stripe_price_id` identifica o preço recorrente do catálogo e `stripe_setup_price_id` uma taxa única que o Checkout cobra só na primeira assinatura. Nulos preservam o preço dinâmico usado por instalações self-hosted e por outros provedores. Os dois campos só aceitam o formato público `price_…`, nunca uma credencial.

alter table public.cobranca_planos
  add column if not exists stripe_price_id text,
  add column if not exists stripe_setup_price_id text;

alter table public.cobranca_planos
  drop constraint if exists cobranca_planos_stripe_price_id_formato,
  add constraint cobranca_planos_stripe_price_id_formato
    check (stripe_price_id is null or stripe_price_id ~ '^price_[A-Za-z0-9]+$'),
  drop constraint if exists cobranca_planos_stripe_setup_price_id_formato,
  add constraint cobranca_planos_stripe_setup_price_id_formato
    check (stripe_setup_price_id is null or stripe_setup_price_id ~ '^price_[A-Za-z0-9]+$');
