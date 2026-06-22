%dw 2.0
output application/json
---
{
	transactionId: vars.correlationId,
	success: false,
	message: "Resource creation failed",
	timestamp: now(),
	(workflowId: vars.workflowId) if (!isEmpty(vars.workflowId default ""))
} ++ (if (!isEmpty((payload.errors) default [])) { errors: payload.errors } else {})
  ++ (if (!isEmpty((payload.warnings) default [])) { warnings: payload.warnings } else {})
