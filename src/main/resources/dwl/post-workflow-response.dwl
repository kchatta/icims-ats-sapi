%dw 2.0
output application/json
---
{
	transactionId: vars.correlationId,
	success: true,
	message: "Resource created successfully",
	workflowId: vars.workflowId,
	timestamp: now()
}
