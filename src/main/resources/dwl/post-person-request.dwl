%dw 2.0
output application/json
---
{
	externalid: vars.createPayload.externalId,
	firstname: vars.createPayload.firstName,
	lastname: vars.createPayload.lastName,
	folder: {
		value: vars.createPayload.folder
	},
	email: vars.createPayload.email,
	(phones: [{
		phonetype: {
			value: "Mobile"
		},
		phonenumber: vars.createPayload.mobilePhone
	}]) if (!isEmpty(vars.createPayload.mobilePhone)),
	(addresses: [{
		addressstreet1: vars.createPayload.homeStreet1,
		addressstreet2: vars.createPayload.homeStreet2,
		addresscity: vars.createPayload.homeCity,
		addresstype: {
			value: "Home"
		},
		addressstate: {
			value: vars.createPayload.homeState
		},
		addresszip: vars.createPayload.homeZip,
		addresscounty: vars.createPayload.homeCounty,
		addresscountry: {
			value: vars.createPayload.homeCountry
		}
	}]),
	((p('icims.fields.cptProgram')): {
		value: vars.createPayload.CPTProgram
	}) if (!isEmpty(vars.createPayload.CPTProgram)),
	((p('icims.fields.primaryJobTitle')): {
		value: vars.createPayload.primaryJobTitle
	}) if (!isEmpty(vars.createPayload.primaryJobTitle)),
	((p('icims.fields.expectedCompletionDate')): vars.createPayload.expectedCompletionDate) if (!isEmpty(vars.createPayload.expectedCompletionDate)),
	((p('icims.fields.programOutcomeDate')): vars.createPayload.programOutcomeDate) if (!isEmpty(vars.createPayload.programOutcomeDate)),
	((p('icims.fields.programStatus')): {
		value: vars.createPayload.programStatus
	}) if (!isEmpty(vars.createPayload.programStatus)),
	((p('icims.fields.referralSource')): {
		value: vars.createPayload.referralSource
	}) if (!isEmpty(vars.createPayload.referralSource)),
	((p('icims.fields.licenseDate')): vars.createPayload.licenseDate) if (!isEmpty(vars.createPayload.licenseDate)),
	((p('icims.fields.licenseNumber')): vars.createPayload.licenseNumber) if (!isEmpty(vars.createPayload.licenseNumber)),
	((p('icims.fields.1199MemberOrCommunityParticipant')): {
		value: vars.createPayload."1199MemberOrCommunityParticipant"
	}) if (!isEmpty(vars.createPayload."1199MemberOrCommunityParticipant")),
	((p('icims.fields.starParticipantId')): vars.createPayload.starParticipantId) if (!isEmpty(vars.createPayload.starParticipantId))
}