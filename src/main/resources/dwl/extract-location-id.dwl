%dw 2.0
output application/json
---
(attributes.headers.location splitBy "/")[-1] default ""
