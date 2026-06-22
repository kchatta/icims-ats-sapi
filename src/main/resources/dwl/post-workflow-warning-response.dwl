%dw 2.0
output application/json
---
{
	transactionId: vars.correlationId,
	success: true,
	message: "Resource created successfully",
	workflowId: vars.workflowId,
	timestamp: now()
} ++ (if (!isEmpty((vars.icimsResponse.errors) default [])) { errors: vars.icimsResponse.errors } else {})
  ++ (if (!isEmpty((vars.icimsResponse.warnings) default [])) { warnings: vars.icimsResponse.warnings } else {})
