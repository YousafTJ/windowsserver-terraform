resource "azurerm_log_analytics_workspace" "lab" {
  name                = "windows-siem-tf"
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
  sku                 = "PerGB2018"
  retention_in_days   = 30
}

resource "azurerm_sentinel_log_analytics_workspace_onboarding" "lab" {
  workspace_id = azurerm_log_analytics_workspace.lab.id
}

resource "azurerm_monitor_data_collection_rule" "windows" {
  name                = "windows-security-events-tf"
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name

  destinations {
    log_analytics {
      workspace_resource_id = azurerm_log_analytics_workspace.lab.id
      name                  = "windows-siem-tf"
    }
  }

  data_flow {
    streams      = ["Microsoft-SecurityEvent"]
    destinations = ["windows-siem-tf"]
  }

  data_sources {
    windows_event_log {
      name           = "windows-security-events"
      streams        = ["Microsoft-SecurityEvent"]
      x_path_queries = ["Security!*[System[(EventID=4624 or EventID=4625 or EventID=4648)]]"]
    }
  }
}

resource "azurerm_monitor_data_collection_rule_association" "windows" {
  name                    = "windows-vm-dcr-association"
  target_resource_id      = azurerm_windows_virtual_machine.dc.id
  data_collection_rule_id = azurerm_monitor_data_collection_rule.windows.id
}