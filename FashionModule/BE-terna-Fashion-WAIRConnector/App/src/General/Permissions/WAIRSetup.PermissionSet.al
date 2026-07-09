namespace BeTerna.Fashion.WAIRConnector;

permissionset 5241083 "WAIR, Setup"
{
    Access = Public;
    Assignable = true;
    Caption = 'Fashion WAIR Connector, Setup', MaxLength = 30;
    IncludedPermissionSets =
        "WAIR, Edit";
    Permissions =
        codeunit "Fashion-WAIR Wizard" = X,
        page "Fashion-WAIR Wizard" = X,
        tabledata "Fashion-WAIR Setup" = IMD,
        tabledata "WAIR Discount Reason" = IMD,
        tabledata "WAIR Merch. Category Level" = IMD;
}