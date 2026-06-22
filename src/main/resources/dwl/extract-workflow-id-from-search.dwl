%dw 2.0
output application/json
---
if (!isEmpty(payload.searchResults) and sizeOf(payload.searchResults) > 0)
	payload.searchResults[0].id as String
else
	""
