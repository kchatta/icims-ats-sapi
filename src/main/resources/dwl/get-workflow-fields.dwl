%dw 2.0
output application/java
---
if (!isEmpty(vars.fields)) 
	"?fields=" ++ vars.fields 
else 
	"?fields=associatedprofile,source,baseprofile,status," ++ p('icims.fields.workflowReferralResumeSentDate') ++ "," ++ p('icims.fields.workflowInterviewDate') ++ "," ++ p('icims.fields.workflowEmployerFeedbackDate') ++ "," ++ p('icims.fields.workflowHireDate') ++ "," ++ p('icims.fields.workflowSalary') ++ "," ++ p('icims.fields.workflowHoursPerWeek') ++ "," ++ p('icims.fields.workflowCandidateFeedback')
