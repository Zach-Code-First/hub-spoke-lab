# Code-to-Azure map (test environment)

| Azure resource | Code: file and block | tfvars entry or key | Plan address |
|---|---|---|---|
| vnet-hub-test-sdc | modules/hub/main.tf, azurerm_virtual_network "this" | hub.address_space | module.hub.azurerm_virtual_network.this |
| snet-workload in vnet-spoke2-test-sdc | modules/spoke/main.tf, azurerm_subnet "this" | spokes["spoke2"].subnets | module.spoke["spoke2"].azurerm_subnet.this["workload"] |
| peer-spoke1-to-hub | modules/spoke/main.tf, azurerm_virtual_network_peering "to_hub" | spokes["spoke1"] | module.spoke["spoke1"].azurerm_virtual_network_peering.to_hub |
| peer-hub-to-spoke2 | modules/spoke/main.tf, azurerm_virtual_network_peering "from_hub" | spokes["spoke2"] | module.spoke["spoke2"].azurerm_virtual_network_peering.from_hub |
