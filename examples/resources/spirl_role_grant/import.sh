#!/bin/bash

# Import an existing role grant into Terraform state. The last argument is the
# grant ID, which starts with "rg-". A realm role assignment ID, which starts
# with "rra-", also works. It is the `id` attribute of the grant.
terraform import spirl_role_grant.td_admin rg-0123456789
