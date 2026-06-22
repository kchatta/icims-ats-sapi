%dw 2.0
output application/x-www-form-urlencoded
---
{
	grant_type: "client_credentials",
	client_id: p('icims.oauth.clientId'),
	client_secret: p('secure::icims.oauth.clientSecret'),
	audience: p('icims.oauth.audience')
}
