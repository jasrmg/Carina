# tflint rules shared by every terraform folder in the carina repository

plugin "terraform" {
    enabled = true
    preset = "recommended"
}

plugin "azurerm" {
    enabled = true
    version = "0.33.0"
    source  = "github.com/terraform-linters/tflint-ruleset-azurerm"
}