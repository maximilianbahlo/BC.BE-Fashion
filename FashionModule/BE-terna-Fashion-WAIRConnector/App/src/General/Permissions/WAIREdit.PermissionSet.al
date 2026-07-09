namespace BeTerna.Fashion.WAIRConnector;

permissionset 5241082 "WAIR, Edit"
{
    Assignable = true;
    Access = Public;
    Caption = 'Fashion WAIR Connector, Edit', MaxLength = 30;
    IncludedPermissionSets =
        "WAIR, Read";
    Permissions =
        tabledata "Fashion-WAIR Cue" = IMD,
        tabledata "Fashion-WAIR Setup" = m,
        tabledata "WAIR Event Log" = im,
        tabledata "WR Stock Target Header" = iMd,
        tabledata "WR Stock Target Line" = iMd,
        tabledata "WR Transfer Header" = iMd,
        tabledata "WR Transfer Line" = iMd;
}
