/// <summary>
/// Permissions for every setup table. 
/// Regex: ^((table)\s.*(Setup"))$
/// </summary>
permissionset 5079200 "BET FN Admin"
{
    Caption = 'FN Admin', MaxLength = 30;
    Access = Public;
    Assignable = true;
    IncludedPermissionSets = "FN Intercomp - Setup",
                            "FN EDI - Setup",
                            "FN CRM - Setup",
                            "FN Dim - Setup",
                            "FN PDM - Setup",
                            "FN Core - Setup",
                            "FN Inventory - Setup",
                            "FN Manufact - Setup",
                            "FN Planning - Setup",
                            "FN Whse - Setup",
                            "FN Sales - Setup",
                            "FN Consi - Setup",
                            "FN Pricing - Setup",
                            "FN Purchase - Setup";
}