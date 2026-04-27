#vnet creation US-East 
resource "azurerm_virtual_network" "US-East" {
    name = "US-East"
    location = azurerm_resource_group.RG1.location
    resource_group_name = azurerm_resource_group.RG1.name
    address_space = ["10.20.0.0/16"]
  
}

resource "azurerm_subnet" "Subnet-Gateway" {
    name = "GatewaySubnet"
    resource_group_name = azurerm_resource_group.RG1.name
    virtual_network_name = azurerm_virtual_network.US-East.name
    address_prefixes = ["10.20.0.0/27"]
  
}

resource "azurerm_subnet" "Subnet-Sharedservices" {
    name = "SharedServicesSubnet"
    resource_group_name = azurerm_resource_group.RG1.name
    virtual_network_name = azurerm_virtual_network.US-East.name
    address_prefixes =  ["10.20.10.0/24"]
  
}

resource "azurerm_subnet" "Subnet-DatabaseSubnet" {
    name = "DatabaseSubnet"
    resource_group_name = azurerm_resource_group.RG1.name
    virtual_network_name = azurerm_virtual_network.US-East.name
    address_prefixes =  ["10.20.20.0/24"]
  
}

resource "azurerm_subnet" "Subnet-PublicServices" {
    name = "PublicWebServiceSubnet"
    resource_group_name = azurerm_resource_group.RG1.name
    virtual_network_name = azurerm_virtual_network.US-East.name
    address_prefixes =  ["10.20.30.0/24"]
  
}
  

# Western Europe Vnet
resource "azurerm_virtual_network" "Europe-West" {
    name = "Europe-West"
    location = var.WE
    resource_group_name = azurerm_resource_group.RG1.name
    address_space = ["10.30.0.0/16"]
  
}

resource "azurerm_subnet" "ManufacturingSystemSubnet" {
    name = "ManufacturingSystemSubnet"
    resource_group_name = azurerm_resource_group.RG1.name
    virtual_network_name = azurerm_virtual_network.Europe-West.name
    address_prefixes = ["10.30.10.0/24"]
}

resource "azurerm_subnet" "SensorSubnet1" {
    name = "SensorSubnet1"
    resource_group_name = azurerm_resource_group.RG1.name
    virtual_network_name = azurerm_virtual_network.Europe-West.name
    address_prefixes = ["10.30.20.0/24"]
}

resource "azurerm_subnet" "SensorSubnet2" {
    name = "SensorSubnet2"
    resource_group_name = azurerm_resource_group.RG1.name
    virtual_network_name = azurerm_virtual_network.Europe-West.name
    address_prefixes = ["10.30.21.0/24"]
  
}

resource "azurerm_subnet" "SensorSubnet3" {
    name = "SensorSubnet3"
    resource_group_name = azurerm_resource_group.RG1.name
    virtual_network_name = azurerm_virtual_network.Europe-West.name
    address_prefixes = ["10.30.21.0/24"]
  
}

resource "azurerm_virtual_network" "SouthEastAsia" {
    name = "SouthEastAsia"
    location = var.SEA
    resource_group_name = azurerm_resource_group.RG1.name
    address_space = ["10.40.0.0/16"] 
  
}

resource "azurerm_subnet" "ResearchSystemSubnet" {
    name = "ResearchSystemSubnet"
    resource_group_name = azurerm_resource_group.RG1.name
    virtual_network_name = azurerm_virtual_network.SouthEastAsia.name
    address_prefixes = ["10.40.0.0/24"]
  
}