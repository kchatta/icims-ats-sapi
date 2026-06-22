%dw 2.0
output application/java
---
if (!isEmpty(vars.fields)) 
	"?fields=" ++ vars.fields 
else 
	"?fields=addresses,firstname,folder,phones,email,lastname,externalid," ++ p('icims.fields.starParticipantId') ++ "," ++ p('icims.fields.cptProgram') ++ "," ++ p('icims.fields.primaryJobTitle') ++ "," ++ p('icims.fields.expectedCompletionDate') ++ "," ++ p('icims.fields.programOutcomeDate') ++ "," ++ p('icims.fields.programStatus') ++ "," ++ p('icims.fields.referralSource') ++ "," ++ p('icims.fields.licenseDate') ++ "," ++ p('icims.fields.licenseNumber') ++ "," ++ p('icims.fields.1199MemberOrCommunityParticipant')
