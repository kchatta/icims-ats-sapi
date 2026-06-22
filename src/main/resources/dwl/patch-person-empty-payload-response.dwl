%dw 2.0
output application/json
---
{
	transactionId: vars.correlationId,
	success: false,
	message: "No valid fields to update",
	timestamp: now()
}
