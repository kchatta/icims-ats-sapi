%dw 2.0
output application/java
---
if (!isEmpty(vars.fields)) 
	"?fields=" ++ vars.fields 
else 
	"?fields=jobid,folder,hiringmanager,jobtitle,joblocation,department,recruiter,numberofpositions,positiontype,minimumsalary,maximumsalary," ++ p('icims.fields.jobEcJsfJobTitle') ++ "," ++ p('icims.fields.jobRequisitionNumbers') ++ "," ++ p('icims.fields.jobRequisitionJobTitle') ++ "," ++ p('icims.fields.jobEmploymentType') ++ "," ++ p('icims.fields.jobWorkShift') ++ "," ++ p('icims.fields.jobWorkDays') ++ "," ++ p('icims.fields.jobHoursPerWeek') ++ "," ++ p('icims.fields.jobCollectiveBargaining')
