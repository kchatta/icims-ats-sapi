%dw 2.0
output application/json
---
{
	transactionId: vars.correlationId,
	success: true,
	message: "Resource updated successfully",
	timestamp: now()
}
