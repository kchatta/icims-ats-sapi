%dw 2.0
output application/json
---
{
	transactionId: vars.correlationId,
	success: false,
	found: false,
	message: "Recruiting Workflow not found",
	timestamp: now(),
	errors: (payload.errors default [])
}
