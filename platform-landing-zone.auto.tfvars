/*
--- Built-in Replacements ---
This file contains built-in replacements to avoid repeating the same hard-coded values.
Replacements are denoted by the dollar-dollar curly braces token (e.g. $${starter_location_01}). The following details each built-in replacements that you can use:
`starter_location_01`: This is the primary Azure location sourced from the `starter_locations` variable. This can be used to set the location of resources.
`starter_location_02` to `starter_location_##`: These are the secondary Azure locations sourced from the `starter_locations` variable. This can be used to set the location of resources.
`starter_location_01_availability_zones` to `starter_location_##_availability_zones`: These are the availability zones for the Azure locations sourced from the `starter_locations` variable. This can be used to set the availability zones of resources.
`starter_location_01_virtual_network_gateway_sku_express_route` to `starter_location_##_virtual_network_gateway_sku_express_route`: These are the default SKUs for the Express Route virtual network gateways based on the Azure locations sourced from the `starter_locations` variable. This can be used to set the SKU of the virtual network gateways.
`starter_location_01_virtual_network_gateway_sku_vpn` to `starter_location_##_virtual_network_gateway_sku_vpn`: These are the default SKUs for the VPN virtual network gateways based on the Azure locations sourced from the `starter_locations` variable. This can be used to set the SKU of the virtual network gateways.
`root_parent_management_group_id`: This is the id of the management group that the ALZ hierarchy will be nested under.
`subscription_id_identity`: The subscription ID of the subscription to deploy the identity resources to, sourced from the variable `subscription_ids`.
`subscription_id_connectivity`: The subscription ID of the subscription to deploy the connectivity resources to, sourced from the variable `subscription_ids`.
`subscription_id_management`: The subscription ID of the subscription to deploy the management resources to, sourced from the variable `subscription_ids`.
`subscription_id_security`: The subscription ID of the subscription to deploy the security resources to, sourced from the variable `subscription_ids`.
*/

/*
--- Custom Replacements ---
You can define custom replacements to use throughout the configuration.
*/
custom_replacements = {
  /*
  --- Custom Name Replacements ---
  You can define custom names and other strings to use throughout the configuration.
  You can only use the built in replacements in this section.
  NOTE: You cannot refer to another custom name in this variable.
  */
  names = {
    # Defender email security contact
    defender_email_security_contact = "joelluris@gmail.com"

    # Resource group names
    management_resource_group_name               = "rg-management-$${starter_location_01}"
    management_runner_resource_group_name        = "rg-mgmt-platform-$${starter_location_01}"
    identity_resource_group_name                 = "rg-identity-$${starter_location_01}"
    connectivity_hub_primary_resource_group_name = "rg-hub-$${starter_location_01}"
    dns_resource_group_name                      = "rg-hub-dns-$${starter_location_01}"
    ddos_resource_group_name                     = "rg-hub-ddos-$${starter_location_01}"
    asc_export_resource_group_name               = "rg-asc-export-$${starter_location_01}"

    # Resource names management
    log_analytics_workspace_name             = "law-management-$${starter_location_01}"
    management_runner_virtual_network_name   = "vnet-mgmt-platform-$${starter_location_01}"
    management_runner_subnet_name            = "snet-mgmt-platform-$${starter_location_01}"
    management_private_endpoints_subnet_name = "snet-mgmt-platform-pe-$${starter_location_01}"
    management_runner_nsg_name               = "nsg-mgmt-platform-$${starter_location_01}"
    ddos_protection_plan_name                = "ddos-$${starter_location_01}"
    ama_user_assigned_managed_identity_name  = "uami-management-ama-$${starter_location_01}"
    dcr_change_tracking_name                 = "dcr-change-tracking"
    dcr_defender_sql_name                    = "dcr-defender-sql"
    dcr_vm_insights_name                     = "dcr-vm-insights"

    # Resource provisioning global connectivity
    ddos_protection_plan_enabled = false

    # Resource provisioning primary connectivity
    primary_firewall_enabled                                             = false
    primary_firewall_management_ip_enabled                               = false
    primary_virtual_network_gateway_express_route_enabled                = false
    primary_virtual_network_gateway_express_route_hobo_public_ip_enabled = false
    primary_virtual_network_gateway_vpn_enabled                          = false
    primary_private_dns_zones_enabled                                    = true
    primary_private_dns_auto_registration_zone_enabled                   = true
    primary_private_dns_resolver_enabled                                 = false
    primary_bastion_enabled                                              = false
    management_runner_peering_use_remote_gateways                        = false
    management_runner_peering_allow_gateway_transit                      = false

    # Resource names primary connectivity
    primary_virtual_network_name                                 = "vnet-hub-$${starter_location_01}"
    primary_firewall_name                                        = "fw-hub-$${starter_location_01}"
    primary_firewall_policy_name                                 = "fwp-hub-$${starter_location_01}"
    primary_firewall_public_ip_name                              = "pip-fw-hub-$${starter_location_01}"
    primary_firewall_management_public_ip_name                   = "pip-fw-hub-mgmt-$${starter_location_01}"
    primary_route_table_firewall_name                            = "rt-hub-fw-$${starter_location_01}"
    primary_route_table_user_subnets_name                        = "rt-hub-std-$${starter_location_01}"
    primary_virtual_network_gateway_express_route_name           = "vgw-hub-er-$${starter_location_01}"
    primary_virtual_network_gateway_express_route_public_ip_name = "pip-vgw-hub-er-$${starter_location_01}"
    primary_virtual_network_gateway_vpn_name                     = "vgw-hub-vpn-$${starter_location_01}"
    primary_virtual_network_gateway_vpn_public_ip_name_1         = "pip-vgw-hub-vpn-$${starter_location_01}-001"
    primary_virtual_network_gateway_vpn_public_ip_name_2         = "pip-vgw-hub-vpn-$${starter_location_01}-002"
    primary_private_dns_resolver_name                            = "pdr-hub-dns-$${starter_location_01}"
    primary_bastion_host_name                                    = "bas-hub-$${starter_location_01}"
    primary_bastion_host_public_ip_name                          = "pip-bastion-hub-$${starter_location_01}"

    # Private DNS Zones primary
    primary_auto_registration_zone_name = "$${starter_location_01}.azure.local"

    # IP Ranges Primary
    # Regional Address Space: 172.0.0.0/16
    management_runner_virtual_network_address_space    = "172.16.0.0/24"
    management_runner_subnet_address_prefix            = "172.16.0.0/26"
    management_private_endpoints_subnet_address_prefix = "172.16.0.64/27"
    primary_hub_address_space                          = "172.0.0.0/16"
    primary_hub_virtual_network_address_space          = "172.0.0.0/22"
    primary_firewall_subnet_address_prefix             = "172.0.0.0/26"
    primary_firewall_management_subnet_address_prefix  = "172.0.0.192/26"
    primary_bastion_subnet_address_prefix              = "172.0.0.64/26"
    primary_gateway_subnet_address_prefix              = "172.0.0.128/27"
    primary_private_dns_resolver_subnet_address_prefix = "172.0.0.160/28"
    primary_application_gateway_subnet_address_prefix  = "172.0.1.0/26"
  }

  /*
  --- Custom Resource Group Identifier Replacements ---
  You can define custom resource group identifiers to use throughout the configuration.
  You can only use the templated variables and custom names in this section.
  NOTE: You cannot refer to another custom resource group identifier in this variable.
  */
  resource_group_identifiers = {
    management_resource_group_id           = "/subscriptions/$${subscription_id_management}/resourcegroups/$${management_resource_group_name}"
    identity_resource_group_id             = "/subscriptions/$${subscription_id_identity}/resourcegroups/$${identity_resource_group_name}"
    ddos_protection_plan_resource_group_id = "/subscriptions/$${subscription_id_connectivity}/resourcegroups/$${ddos_resource_group_name}"
    primary_connectivity_resource_group_id = "/subscriptions/$${subscription_id_connectivity}/resourceGroups/$${connectivity_hub_primary_resource_group_name}"
    dns_resource_group_id                  = "/subscriptions/$${subscription_id_connectivity}/resourceGroups/$${dns_resource_group_name}"
  }

  /*
  --- Custom Resource Identifier Replacements ---
  You can define custom resource identifiers to use throughout the configuration.
  You can only use the templated variables, custom names and customer resource group identifiers in this variable.
  NOTE: You cannot refer to another custom resource identifier in this variable.
  */
  resource_identifiers = {
    ama_change_tracking_data_collection_rule_id = "$${management_resource_group_id}/providers/Microsoft.Insights/dataCollectionRules/$${dcr_change_tracking_name}"
    ama_mdfc_sql_data_collection_rule_id        = "$${management_resource_group_id}/providers/Microsoft.Insights/dataCollectionRules/$${dcr_defender_sql_name}"
    ama_vm_insights_data_collection_rule_id     = "$${management_resource_group_id}/providers/Microsoft.Insights/dataCollectionRules/$${dcr_vm_insights_name}"
    ama_user_assigned_managed_identity_id       = "$${management_resource_group_id}/providers/Microsoft.ManagedIdentity/userAssignedIdentities/$${ama_user_assigned_managed_identity_name}"
    log_analytics_workspace_id                  = "$${management_resource_group_id}/providers/Microsoft.OperationalInsights/workspaces/$${log_analytics_workspace_name}"
    ddos_protection_plan_id                     = "$${ddos_protection_plan_resource_group_id}/providers/Microsoft.Network/ddosProtectionPlans/$${ddos_protection_plan_name}"
  }
}

enable_telemetry = true

/*
--- Tags ---
This variable can be used to apply tags to all resources that support it. Some resources allow overriding these tags.
*/
tags = {
  deployed_by = "terraform"
  source      = "Azure Landing Zones Accelerator"
}

/*
--- Management Resources ---
You can use this section to customize the management resources that will be deployed.
*/
management_resource_settings = {
  enabled                      = true
  location                     = "$${starter_location_01}"
  log_analytics_workspace_name = "$${log_analytics_workspace_name}"
  resource_group_name          = "$${management_resource_group_name}"
  user_assigned_managed_identities = {
    ama = {
      name = "$${ama_user_assigned_managed_identity_name}"
    }
  }
  data_collection_rules = {
    change_tracking = {
      name = "$${dcr_change_tracking_name}"
    }
    defender_sql = {
      name = "$${dcr_defender_sql_name}"
    }
    vm_insights = {
      name = "$${dcr_vm_insights_name}"
    }
  }
}

/*
--- Management Groups and Policy ---
You can use this section to customize the management groups and policies that will be deployed.
You can further configure management groups and policy by supplying a `lib` folder. This is detailed in the Accelerator documentation.
*/
management_group_settings = {
  enable_telemetry = true
  # This is the name of the architecture that will be used to deploy the management resources.
  # It refers to the alz_custom.alz_architecture_definition.yaml file in the lib folder.
  # Do not change this value unless you have created another architecture definition
  # with the name value specified below.

  #   architecture_name  = "alz_custom"
  architecture_name  = "JLuris Enterprise"
  location           = "$${starter_location_01}"
  parent_resource_id = "$${root_parent_management_group_id}"
  policy_default_values = {
    ama_change_tracking_data_collection_rule_id = "$${ama_change_tracking_data_collection_rule_id}"
    ama_mdfc_sql_data_collection_rule_id        = "$${ama_mdfc_sql_data_collection_rule_id}"
    ama_vm_insights_data_collection_rule_id     = "$${ama_vm_insights_data_collection_rule_id}"
    ama_user_assigned_managed_identity_id       = "$${ama_user_assigned_managed_identity_id}"
    ama_user_assigned_managed_identity_name     = "$${ama_user_assigned_managed_identity_name}"
    log_analytics_workspace_id                  = "$${log_analytics_workspace_id}"
    ddos_protection_plan_id                     = "$${ddos_protection_plan_id}"
    private_dns_zone_subscription_id            = "$${subscription_id_connectivity}"
    private_dns_zone_region                     = "$${starter_location_01}"
    private_dns_zone_resource_group_name        = "$${dns_resource_group_name}"
  }
  subscription_placement = {
    identity = {
      subscription_id       = "$${subscription_id_identity}"
      management_group_name = "identity"
    }
    connectivity = {
      subscription_id       = "$${subscription_id_connectivity}"
      management_group_name = "connectivity"
    }
    management = {
      subscription_id       = "$${subscription_id_management}"
      management_group_name = "management"
    }
    security = {
      subscription_id       = "$${subscription_id_security}"
      management_group_name = "security"
    }
  }
  policy_assignments_to_modify = {
    alz = {
      policy_assignments = {
        Deploy-MDFC-Config-H224 = {
          parameters = {
            ascExportResourceGroupName                  = "$${asc_export_resource_group_name}"
            ascExportResourceGroupLocation              = "$${starter_location_01}"
            emailSecurityContact                        = "$${defender_email_security_contact}"
            enableAscForServers                         = "DeployIfNotExists"
            enableAscForServersVulnerabilityAssessments = "DeployIfNotExists"
            enableAscForSql                             = "DeployIfNotExists"
            enableAscForAppServices                     = "DeployIfNotExists"
            enableAscForStorage                         = "DeployIfNotExists"
            enableAscForContainers                      = "DeployIfNotExists"
            enableAscForKeyVault                        = "DeployIfNotExists"
            enableAscForSqlOnVm                         = "DeployIfNotExists"
            enableAscForArm                             = "DeployIfNotExists"
            enableAscForOssDb                           = "DeployIfNotExists"
            enableAscForCosmosDbs                       = "DeployIfNotExists"
            enableAscForCspm                            = "DeployIfNotExists"
          }
        }
      }
    }
    # corp = {
    #   policy_assignments = {
    #     Deploy-Private-DNS-Zones = {
    #       azureStorageBlobPrivateDnsZoneId = "/subscriptions/$${subscription_id_connectivity}/resourceGroups/$${dns_resource_group_name}/providers/Microsoft.Network/privateDnsZones/privatelink.blob.core.windows.net"
    #       azureKeyVaultPrivateDnsZoneId    = "/subscriptions/$${subscription_id_connectivity}/resourceGroups/$${dns_resource_group_name}/providers/Microsoft.Network/privateDnsZones/privatelink.vaultcore.azure.net"

    #     }
    #   }
    # }
  }
  /*
  # Example of how to add management group role assignments
  management_group_role_assignments = {
    root_owner_role_assignment = {
      management_group_name      = "root"
      role_definition_id_or_name = "Owner"
      principal_id               = "00000000-0000-0000-0000-000000000000"
    }
  }
  */
}

/*
--- Connectivity - Hub and Spoke Virtual Network ---
You can use this section to customize the hub virtual networking that will be deployed.
*/
connectivity_type = "hub_and_spoke_vnet"

connectivity_resource_groups = {
  ddos = {
    name     = "$${ddos_resource_group_name}"
    location = "$${starter_location_01}"
    settings = {
      enabled = "$${ddos_protection_plan_enabled}"
    }
  }
  vnet_primary = {
    name     = "$${connectivity_hub_primary_resource_group_name}"
    location = "$${starter_location_01}"
    settings = {
      enabled = true
    }
  }
  dns = {
    name     = "$${dns_resource_group_name}"
    location = "$${starter_location_01}"
    settings = {
      enabled = "$${primary_private_dns_zones_enabled}"
    }
  }
}

hub_and_spoke_vnet_settings = {
  enabled_resources = {
    ddos_protection_plan = "$${ddos_protection_plan_enabled}"
  }
  ddos_protection_plan = {
    name                = "$${ddos_protection_plan_name}"
    resource_group_name = "$${ddos_resource_group_name}"
    location            = "$${starter_location_01}"
  }
}

# Layout for Azure/avm-ptn-alz-connectivity-hub-and-spoke-vnet 0.17.x (inputs flattened in 0.13, enabled flags moved in 0.14).
# IMPORTANT: every enabled_resources flag defaults to TRUE in the module. Keep them all set explicitly.
hub_and_spoke_vnet_virtual_networks = {
  primary = {
    location          = "$${starter_location_01}"
    default_parent_id = "$${primary_connectivity_resource_group_id}"
    enabled_resources = {
      firewall                              = "$${primary_firewall_enabled}"
      firewall_policy                       = "$${primary_firewall_enabled}"
      bastion                               = "$${primary_bastion_enabled}"
      virtual_network_gateway_express_route = "$${primary_virtual_network_gateway_express_route_enabled}"
      virtual_network_gateway_vpn           = "$${primary_virtual_network_gateway_vpn_enabled}"
      private_dns_zones                     = "$${primary_private_dns_zones_enabled}"
      private_dns_resolver                  = "$${primary_private_dns_resolver_enabled}"
      nat_gateway                           = false
    }
    hub_virtual_network = {
      name                          = "$${primary_virtual_network_name}"
      address_space                 = ["$${primary_hub_virtual_network_address_space}"]
      routing_address_space         = ["$${primary_hub_address_space}"]
      route_table_name_firewall     = "$${primary_route_table_firewall_name}"
      route_table_name_user_subnets = "$${primary_route_table_user_subnets_name}"
      subnets = {
        firewall_subnet = {
          name             = "AzureFirewallSubnet"
          address_prefixes = ["$${primary_firewall_subnet_address_prefix}"]
        }
        firewall_management_subnet = {
          name             = "AzureFirewallManagementSubnet"
          address_prefixes = ["$${primary_firewall_management_subnet_address_prefix}"]
        }
        gateway_subnet = {
          name             = "GatewaySubnet"
          address_prefixes = ["$${primary_gateway_subnet_address_prefix}"]
        }
        bastion_subnet = {
          name             = "AzureBastionSubnet"
          address_prefixes = ["$${primary_bastion_subnet_address_prefix}"]
        }
        private_dns_resolver_subnet = {
          name             = "PrivateDnsResolverSubnet"
          address_prefixes = ["$${primary_private_dns_resolver_subnet_address_prefix}"]
        }
        application_gateway_subnet = {
          name             = "ApplicationGatewaySubnet"
          address_prefixes = ["$${primary_application_gateway_subnet_address_prefix}"]
        }
      }
    }
    firewall = {
      subnet_address_prefix            = "$${primary_firewall_subnet_address_prefix}"
      management_subnet_address_prefix = "$${primary_firewall_management_subnet_address_prefix}"
      name                             = "$${primary_firewall_name}"
      sku_name                         = "AZFW_VNet"
      sku_tier                         = "Standard"
      zones                            = "$${starter_location_01_availability_zones}"
      management_ip_enabled            = "$${primary_firewall_management_ip_enabled}"
      default_ip_configuration = {
        public_ip_config = {
          name  = "$${primary_firewall_public_ip_name}"
          zones = "$${starter_location_01_availability_zones}"
        }
      }
      management_ip_configuration = {
        public_ip_config = {
          name  = "$${primary_firewall_management_public_ip_name}"
          zones = "$${starter_location_01_availability_zones}"
        }
      }
    }
    firewall_policy = {
      name = "$${primary_firewall_policy_name}"
    }
    virtual_network_gateways = {
      subnet_address_prefix = "$${primary_gateway_subnet_address_prefix}"
      express_route = {
        name                                  = "$${primary_virtual_network_gateway_express_route_name}"
        sku                                   = "$${starter_location_01_virtual_network_gateway_sku_express_route}"
        hosted_on_behalf_of_public_ip_enabled = "$${primary_virtual_network_gateway_express_route_hobo_public_ip_enabled}"
        ip_configurations = {
          default = {
            public_ip = {
              name  = "$${primary_virtual_network_gateway_express_route_public_ip_name}"
              zones = "$${starter_location_01_availability_zones}"
            }
          }
        }
      }
      vpn = {
        name = "$${primary_virtual_network_gateway_vpn_name}"
        sku  = "$${starter_location_01_virtual_network_gateway_sku_vpn}"
        ip_configurations = {
          active_active_1 = {
            public_ip = {
              name  = "$${primary_virtual_network_gateway_vpn_public_ip_name_1}"
              zones = "$${starter_location_01_availability_zones}"
            }
          }
          active_active_2 = {
            public_ip = {
              name  = "$${primary_virtual_network_gateway_vpn_public_ip_name_2}"
              zones = "$${starter_location_01_availability_zones}"
            }
          }
        }
      }
    }
    # https://registry.terraform.io/modules/Azure/avm-ptn-network-private-link-private-dns-zones/azurerm/latest
    # Zone keys below are part of Terraform state addresses: renaming a key recreates that zone.
    private_dns_zones = {
      parent_id = "$${dns_resource_group_id}"
      private_link_private_dns_zones_regex_filter = {
        enabled = false
      }
      private_link_private_dns_zones = {
        "azure_storage_blob" = {
          zone_name = "privatelink.blob.core.windows.net"
        }
        # "azure_storage_queue" = {
        #   zone_name = "privatelink.queue.core.windows.net"
        # }
        # "azure_storage_table" = {
        #   zone_name = "privatelink.table.core.windows.net"
        # }
        "azure_key_vault" = {
          zone_name = "privatelink.vaultcore.azure.net"
        }
        # "azure_aks_mgmt_uks" = {
        #   zone_name = "privatelink.{regionName}.azmk8s.io"
        # }
        # "azure_backup" = {
        #   zone_name = "privatelink.{regionCode}.backup.windowsazure.com"
        # }
        # "azure_data_explorer" = {
        #   zone_name = "privatelink.{regionName}.kusto.windows.net"
        # }
        # "azure_cosmos_db_mongo" = {
        #   zone_name = "privatelink.mongo.cosmos.azure.com"
        # }
        # "azure_automation" = {
        #   zone_name = "privatelink.azure-automation.net"
        # }
        # "azure_postgres_sql_database" = {
        #   zone_name = "privatelink.postgres.database.azure.com"
        # }
        # "azure_app_service" = {
        #   zone_name = "privatelink.azurewebsites.net"
        # }
        # "azure_search" = {
        #   zone_name = "privatelink.search.windows.net"
        # }
        # "azure_cosmos_db_sql" = {
        #   zone_name = "privatelink.documents.azure.com"
        # }
        # "azure_ai_oai" = {
        #   zone_name = "privatelink.openai.azure.com"
        # }
        # "azure_ml" = {
        #   zone_name = "privatelink.api.azureml.ms"
        # }
        # "azure_ai_cog_svcs" = {
        #   zone_name = "privatelink.cognitiveservices.azure.com"
        # }
        # "azure_ai_services" = {
        #   zone_name = "privatelink.services.ai.azure.com"
        # }
        # "azure_api_management" = {
        #   zone_name = "privatelink.azure-api.net"
        # }
        # "azure_acr_registry" = {
        #   zone_name = "privatelink.azurecr.io"
        # }
        "custom_jlurisenterprise" = {
          zone_name = "jlurisenterprise.com"
          # Not a Private Link zone: without this the module sets resolutionPolicy on its VNet links, which Azure rejects
          # ("The ResolutionPolicy property is applicable exclusively to private link zones"). Set this on every custom zone.
          private_dns_zone_supports_private_link = false
        }
        # "azure_site_recovery" = {
        #   zone_name = "privatelink.siterecovery.windowsazure.com"
        # }
        # "azure_storage_file" = {
        #   zone_name = "privatelink.file.core.windows.net"
        # }
        "azure_aks_mgmt_uaen" = {
          zone_name = "privatelink.uaenorth.azmk8s.io"
        }
      }
      auto_registration_zone_enabled = "$${primary_private_dns_auto_registration_zone_enabled}"
      auto_registration_zone_name    = "$${primary_auto_registration_zone_name}"
    }
    private_dns_resolver = {
      subnet_address_prefix = "$${primary_private_dns_resolver_subnet_address_prefix}"
      name                  = "$${primary_private_dns_resolver_name}"
    }
    bastion = {
      subnet_address_prefix = "$${primary_bastion_subnet_address_prefix}"
      name                  = "$${primary_bastion_host_name}"
      zones                 = "$${starter_location_01_availability_zones}"
      bastion_public_ip = {
        name  = "$${primary_bastion_host_public_ip_name}"
        zones = "$${starter_location_01_availability_zones}"
      }
    }
  }
}

# test