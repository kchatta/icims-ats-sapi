%dw 2.0
output application/json
---
{
	transactionId: vars.correlationId,
	success: false,
	message: "Person not found",
	timestamp: now(),
	errors: (payload.errors default [])
}
