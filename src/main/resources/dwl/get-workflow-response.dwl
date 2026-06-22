%dw 2.0
output application/json
---
{
	transactionId: vars.correlationId,
	success: true,
	found: true,
	timestamp: now(),
	message: {
		associatedProfileId: (payload.associatedprofile).id default "",
		associatedProfileName: (payload.associatedprofile).value default "",
		baseProfileId: (payload.baseprofile).id default "",
		baseProfileName: (payload.baseprofile).value default "",
		statusId: (payload.status).id default "",
		statusValue: (payload.status).value default "",
		referralResumeSentDate: payload[p('icims.fields.workflowReferralResumeSentDate')] default "",
		interviewDate: payload[p('icims.fields.workflowInterviewDate')] default "",
		employerFeedbackDate: payload[p('icims.fields.workflowEmployerFeedbackDate')] default "",
		hireDate: payload[p('icims.fields.workflowHireDate')] default "",
		salary: (payload[p('icims.fields.workflowSalary')].amountstring default ""),
		hoursPerWeek: payload[p('icims.fields.workflowHoursPerWeek')] default "",
		candidateFeedback: payload[p('icims.fields.workflowCandidateFeedback')].value default "",
		source: payload.source default ""
	}
}
