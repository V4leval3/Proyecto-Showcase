// Stripe publishable key for frontend (test)
// Prefer Vite environment variable `VITE_STRIPE_PUBLIC_KEY`. If missing, fall back to the hardcoded test key.
export const STRIPE_PUBLISHABLE_KEY = import.meta.env.VITE_STRIPE_PUBLIC_KEY || 'pk_test_51SZE8z0O6jtgklFz8a8b06o9pOp9fHT5lBJ7N1cKrVmsJllpBLR9DssG0onQgnrhANJQoO8xMlArnQRQoBzOhis400aUHu70We';
