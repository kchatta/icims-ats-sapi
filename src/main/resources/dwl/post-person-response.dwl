%dw 2.0
output application/json
---
{
	transactionId: vars.correlationId,
	success: true,
	message: "Resource created successfully",
	systemId: vars.systemId,
	timestamp: now()
}
