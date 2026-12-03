Business rules
• Free plan: 5 URL-shortening requests for the user's lifetime.
• Paid plans: unlimited URL creation while the subscription is active.
• Paid durations: 30 days, 6 months (180 days) and 1 year (365 days).
• After expiry, the user must renew or use any remaining lifetime free quota.
• Previously created short URLs remain associated with the user after subscription expiry.

1. Collections overview
   Collection Purpose
   users User profile, authentication details and lifetime free usage counter.
   plans Available plans, prices, durations and URL limits.
   subscriptions Each user's subscription purchases and status history.
   urls Original URLs, unique short codes and click counts.
   payments Payment transactions and payment status/history.
2. Entity definitions
   Users — one document per registered user.
   Field Type Constraint / purpose
   \_id ObjectId Primary key
   name String Required
   email String Required, unique index
   password String Required; store a secure password hash
   freeUrlsUsed Number Default 0; lifetime free URLs consumed
   createdAt Date Creation timestamp
   updatedAt Date Updated timestamp
   Plans — reusable definitions of what the service offers.
   Field Type Constraint / purpose
   \_id ObjectId Primary key
   name String Required; e.g. Free, Monthly, Half-Yearly, Yearly
   price Number Required; amount in the chosen currency
   durationInDays Number 0 for lifetime free; 30, 180 or 365 for paid plans
   urlLimit Number 5 for Free; -1 means unlimited
   isActive Boolean Default true; controls whether plan can be purchased
   createdAt Date Creation timestamp
   updatedAt Date Updated timestamp
   URL Shortener Database Schema Page 2
3. Entity definitions (continued)
   Subscriptions — one record per subscription purchase/activation; retain history.
   Field Type Constraint / purpose
   \_id ObjectId Primary key
   userId ObjectId Reference to users.\_id
   planId ObjectId Reference to plans.\_id
   status String pending, active, expired, cancelled
   startDate Date Nullable until payment succeeds / subscription starts
   endDate Date Nullable until activated; expiry timestamp
   createdAt Date Creation timestamp
   updatedAt Date Updated timestamp
   URLs — URL ownership belongs to the user, not to a subscription.
   Field Type Constraint / purpose
   \_id ObjectId Primary key
   userId ObjectId Reference to users.\_id
   originalUrl String Required; destination URL
   shortCode String Required; unique index
   clickCount Number Default 0
   expiresAt Date Optional; only if the product supports URL expiry
   createdAt Date Creation timestamp
   updatedAt Date Updated timestamp
   Payments — record each payment attempt and its result.
   Field Type Constraint / purpose
   \_id ObjectId Primary key
   userId ObjectId Reference to users.\_id
   subscriptionId ObjectId Reference to subscriptions.\_id
   amount Number Required; amount charged
   paymentGateway String e.g. Razorpay or Stripe
   transactionId String Gateway transaction/order/payment ID; unique where applicable
   status String pending, success, failed, refunded
   paidAt Date Nullable; set after successful payment
   createdAt Date Creation timestamp
4. Relationship summary
