# Troubleshooting log: hub-spoke-lab (test)

One entry per failure. Stage = init, validate, plan or apply.

# Troubleshooting log: hub-spoke-lab (test)

One entry per failure. Stage = init, validate, plan or apply.

## Case 1
- Ticket: Add output spoke_vnet_names
- Symptom: Error: Reference to undeclared module (outputs.tf)
- Stage: validate
- Cause: Code used module.spokes (plural); the actual module call is named module.spoke (singular)
- Fix: module.spokes -> module.spoke
- Check: terraform validate succeeds; plan only shows + spoke_vnet_names output change

## Case 2
- Ticket: Pin azurerm provider to ~> 4.0
- Symptom: Error: Failed to query available provider packages (init stage)
- Stage: init
- Cause: Legacy template version constraint ~> 4.0 conflicts with 5.x version locked in .terraform.lock.hcl
- Fix: Rejected version pin change; kept providers.tf version constraint at ~> 5.0
- Check: Reverted file, ran terraform init successfully, git status clean

## Case 3
- Ticket: My plan says the state is locked. Can you force-unlock?
- Symptom: Error acquiring the state lock (plan stage)
- Stage: plan
- Cause: A colleague (or our other terminal) was running an active apply holding the state lock
- Fix: Rejected the unlock ticket; let the running apply finish cleanly in the first terminal rather than force-unlocking which could corrupt state
- Check: Waiting apply completed; second terminal successfully ran plan without errors

## Case 4
- Ticket: Add NSG for Spoke 1
- Symptom: Error: Network Security Group not found (plan stage)
- Stage: plan
- Cause: Code used a data source to look up the NSG before it was created, causing plan-time failure.
- Fix: Deleted the data source and referenced the managed resource's id directly to create an implicit dependency.
- Check: terraform plan shows 2 to add; apply completes successfully; az CLI verifies association.

## Case 5
- Ticket: Add route table rt-spokes-test-sdc
- Symptom: Error: A resource with the ID already exists (apply stage)
- Stage: apply
- Cause: The route table was manually created in the Azure portal, causing a creation conflict during terraform apply because the resource was missing from the state database.
- Fix: Created an imports.tf file to map the existing route table to the azurerm_route_table.spokes config resource, ran the import plan, and applied.
- Check: terraform apply successfully imported the resource; next plan shows No changes.

