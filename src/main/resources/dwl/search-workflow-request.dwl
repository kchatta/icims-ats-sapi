%dw 2.0
output application/json
---
{
	filters: [
		{
			name: "applicantworkflow.person.id",
			value: [vars.workflowPayload.associatedprofile]
		},
		{
			name: "applicantworkflow.job.id",
			value: [vars.workflowPayload.baseprofile]
		}
	],
	operator: "&"
}
