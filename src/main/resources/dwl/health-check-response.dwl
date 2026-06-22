%dw 2.0
output application/json
---
{
	apiName: p('api.name'),
	transactionId: vars.correlationId,
	timestamp: now(),
	status: "UP"
}
