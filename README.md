# Rails test
This repo contains a sample Rails app as a base for the interview.

# Goal
You work in a financial company.
We want to implement a payment service. The purpose of this service is to be part of a multiple services backend architecture and process payments for 2 use-cases:
- Allow users to subscribe for premium features on the platform.
- Allow users to deposit money in order to be invested on various investment products.

# Assumptions
There is a user service handling users and authentication
You will integrate with a payment processor service. You can expect this service to work as follows:
- The service handles subscriptions (subscription object + recurring payments).
- To make a one-time payment (deposit), it works as follows:
  - You create a payment intent in the service API
  - You get an payment intent id and a token to send back to your frontend
  - All the payment flows happens in the frontend
  - You will receive webhooks with updates on the payment intent and the associated payment

# Scope
Authentication and user management is out of scope
Handling balances and investments is out of scope
Handling payment methods (credit cards, etc) is out of scope and is delegated to the payment processing partner.
Handling different currencies is out of scope
