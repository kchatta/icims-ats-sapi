%dw 2.0
output application/json
---
{
	transactionId: vars.correlationId,
	success: true,
	found: true,
	timestamp: now(),
	message: {
		jobId: payload.jobid default "",
		folderId: (payload.folder).id default "",
		folderValue: (payload.folder).value default "",
		hiringManagerId: ((payload.hiringmanager).id as String default ""),
		hiringManagerValue: (payload.hiringmanager).value default "",
		jobTitle: payload.jobtitle default "",
		jobLocationId: ((payload.joblocation).id as String default ""),
		jobLocationValue: (payload.joblocation).value default "",
		institutionRecruiter: (payload.hiringmanager).value default "",
		jsfJobTitle: ((payload[p('icims.fields.jobEcJsfJobTitle')]).value default ""),
		department: (payload.department).value default "",
		vacancyNumber: payload.jobid default "",
		requisitionNumbers: payload[p('icims.fields.jobRequisitionNumbers')] default "",
		requisitionJobTitle: ((payload[p('icims.fields.jobRequisitionJobTitle')]) default ""),
		numberOfOpenings: (payload.numberofpositions as String default ""),
		employmentType: ((payload[p('icims.fields.jobEmploymentType')]).value default ""),
		workSchedule: ((payload.positiontype).value default ""),
		workShift: ((payload[p('icims.fields.jobWorkShift')]).value default ""),
		workDays: ((payload[p('icims.fields.jobWorkDays')]) default ""),
		hoursPerWeek: payload[p('icims.fields.jobHoursPerWeek')] default "",
		collectiveBargaining: ((payload[p('icims.fields.jobCollectiveBargaining')]) default ""),
		minSalary: (payload.minimumsalary.amountstring as String default ""),
		maxSalary: (payload.maximumsalary.amountstring as String default ""),
		talentAcquisitionSpecialist: (payload.recruiter).value default ""
	}
}
