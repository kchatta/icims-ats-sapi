%dw 2.0
output application/json
---
{
	transactionId: vars.correlationId,
	success: false,
	message: "Person Id: " ++ (vars.personId default "") ++ " Update failed due to validation errors",
	timestamp: now(),
	errors: if (!isEmpty(vars.icimsResponse)) 
		(vars.icimsResponse.warnings default []) ++ (vars.icimsResponse.errors default [])
	else 
		[]
}
