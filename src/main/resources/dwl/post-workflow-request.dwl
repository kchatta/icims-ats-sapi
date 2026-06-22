%dw 2.0
output application/json
---
{
	baseprofile: vars.workflowPayload.baseprofile,
	(source: vars.workflowPayload.source) if (!isEmpty(vars.workflowPayload.source)),
	status: {
		(id: vars.workflowPayload.status.id) if (!isEmpty(vars.workflowPayload.status.id)),
		value: vars.workflowPayload.status.value
	},
	associatedprofile: vars.workflowPayload.associatedprofile
}
