%dw 2.0
output application/json
---
{
	filters: [
		{
			name: "person.email",
			value: [vars.emailParam]
		}
	],
	operator: "&"
}
