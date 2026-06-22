%dw 2.0
output application/json
---
{
	transactionId: vars.correlationId,
	success: true,
	timestamp: now(),
	message: {
		externalId: payload.externalid default "",
		firstName: payload.firstname default "",
		lastName: payload.lastname default "",
		email: payload.email default "",
		folder: payload.folder.value default "",
		homeStreet1: payload.addresses[0].addressstreet1 default "",
		homeStreet2: payload.addresses[0].addressstreet2 default "",
		homeCity: payload.addresses[0].addresscity default "",
		homeState: payload.addresses[0].addressstate.abbrev default "",
		homeZip: payload.addresses[0].addresszip default "",
		homeCounty: payload.addresses[0].addresscounty default "",
		homeCountry: payload.addresses[0].addresscountry.value default "",
		mobilePhone: payload.phones[0].phonenumber default "",
		starParticipantId: payload[p('icims.fields.starParticipantId')] default "",
		CPTProgram: payload[p('icims.fields.cptProgram')].value default "",
		primaryJobTitle: payload[p('icims.fields.primaryJobTitle')].value default "",
		expectedCompletionDate: payload[p('icims.fields.expectedCompletionDate')] default "",
		programOutcomeDate: payload[p('icims.fields.programOutcomeDate')] default "",
		programStatus: payload[p('icims.fields.programStatus')].value default "",
		referralSource: payload[p('icims.fields.referralSource')].value default "",
		licenseDate: payload[p('icims.fields.licenseDate')] default "",
		licenseNumber: payload[p('icims.fields.licenseNumber')] default "",
		"1199MemberOrCommunityParticipant": payload[p('icims.fields.1199MemberOrCommunityParticipant')].value default ""
}
}