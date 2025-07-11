## Pre-requisites:
Service principal created in Entra with OIDC federation to this Github repository for CI and CD. The service principal should have the following permissions:
- Network Contributor and Contributor permissions on the subscription where the new virtual network is to be created
- Network Contributor permissions on the subscription where the VWAN hub needs to be modified for vnet peering
- Storage Blob Data Owner role on the Storage account for tfstate



## VWAN hub firewall rule modification
This should be handled in the workflow for Firewall rule modification once the spoke vnet is peered to VWAN hub
