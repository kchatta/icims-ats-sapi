%dw 2.0
output application/json
---
{
	transactionId: vars.correlationId,
	success: true,
	found: true,
	profile: {
		personId: vars.personId as Number,
		participantId: payload[p('icims.fields.participantId')] default "",
		externalId: payload.externalid default "",
		starParticipantId: payload[p('icims.fields.starParticipantId')] default "",
		email: payload.email default ""
	}
}
