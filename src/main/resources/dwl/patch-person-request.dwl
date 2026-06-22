%dw 2.0
output application/json

var isJSF = payload.isJSFRecord default false

var starParticipantField =
    if (!isEmpty(payload.starParticipantId default null))
        {
            (p('icims.fields.starParticipantId')): payload.starParticipantId
        }
    else
        {}

var jsfAllowedFields = {
	(phones: [{
		phonetype: {
			value: "Mobile"
		},
		phonenumber: payload.mobilePhone,
	}]) if (!isEmpty(payload.mobilePhone)),
	((p('icims.fields.cptProgram')): {
		value: payload.CPTProgram
	}) if (!isEmpty(payload.CPTProgram)),
	((p('icims.fields.expectedCompletionDate')): payload.expectedCompletionDate) if (!isEmpty(payload.expectedCompletionDate)),
	((p('icims.fields.programOutcomeDate')): payload.programOutcomeDate) if (!isEmpty(payload.programOutcomeDate)),
	((p('icims.fields.programStatus')): {
		value: payload.programStatus
	}) if (!isEmpty(payload.programStatus)),
	((p('icims.fields.referralSource')): {
		value: payload.referralSource
	}) if (!isEmpty(payload.referralSource)),
	((p('icims.fields.licenseDate')): payload.licenseDate) if (!isEmpty(payload.licenseDate)),
	((p('icims.fields.licenseNumber')): payload.licenseNumber) if (!isEmpty(payload.licenseNumber)),
	((p('icims.fields.1199MemberOrCommunityParticipant')): {
		value: payload."1199MemberOrCommunityParticipant"
	}) if (!isEmpty(payload."1199MemberOrCommunityParticipant"))
}

var nonJsfAdditionalFields = {
	(externalid: payload.externalId) if (!isEmpty(payload.externalId)),
	(firstname: payload.firstName) if (!isEmpty(payload.firstName)),
	(lastname: payload.lastName) if (!isEmpty(payload.lastName)),
	(email: payload.email) if (!isEmpty(payload.email)),
	(addresses: [
  {
    (addressstreet1: payload.homeStreet1) if !isEmpty(payload.homeStreet1),
    (addressstreet2: payload.homeStreet2) if !isEmpty(payload.homeStreet2),
    (addresscity: payload.homeCity) if !isEmpty(payload.homeCity),
    (addresszip: payload.homeZip) if !isEmpty(payload.homeZip),
    (addresscounty: payload.homeCounty) if !isEmpty(payload.homeCounty),
    (addressstate: { value: payload.homeState }) if !isEmpty(payload.homeState),
    (addresscountry: { value: payload.homeCountry }) if !isEmpty(payload.homeCountry),
    (addresstype: { value: "Home" }) 
        if (
            !isEmpty(payload.homeStreet) 
         or !isEmpty(payload.homeCity) 
         or !isEmpty(payload.homeZip) 
         or !isEmpty(payload.homeState) 
         or !isEmpty(payload.homeCountry)
        ),
    (entry: vars.existingData.addresses[0].entry) 
        if !isEmpty(vars.existingData.addresses[0].entry)
  }
]) 
if (
    !isEmpty(payload.homeStreet)
 or !isEmpty(payload.homeCity)
 or !isEmpty(payload.homeZip)
 or !isEmpty(payload.homeState)
 or !isEmpty(payload.homeCountry)
 or !isEmpty(payload.homeCounty)
),
	(folder: {
		value: payload.folder
	}) if (!isEmpty(payload.folder)),
	((p('icims.fields.primaryJobTitle')): {
		value: payload.primaryJobTitle
	}) if (!isEmpty(payload.primaryJobTitle))
}
---
if (isJSF)
	jsfAllowedFields ++ starParticipantField
else
	jsfAllowedFields ++ nonJsfAdditionalFields ++ starParticipantField