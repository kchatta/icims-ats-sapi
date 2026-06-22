%dw 2.0
output application/java
---
"?fields=email,externalid," ++ p('icims.fields.participantId') ++ "," ++ p('icims.fields.starParticipantId')
