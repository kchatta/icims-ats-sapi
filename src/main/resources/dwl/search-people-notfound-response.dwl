%dw 2.0
output application/json
---
{
	transactionId: vars.correlationId,
	success: true,
	found: false
}
