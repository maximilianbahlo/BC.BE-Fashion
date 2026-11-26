namespace BeTerna.Fashion.WAIRConnector;

permissionset 5241084 "WAIR, Read"
{
    Access = Public;
    Assignable = true;
    Caption = 'Fashion WAIR Connector, Read', MaxLength = 30;
    Permissions =
        tabledata "Fashion-WAIR Cue" = Ri,
        tabledata "Fashion-WAIR Setup" = R,
        tabledata "WAIR Discount Reason" = R,
        tabledata "WAIR Event Log" = R,
        tabledata "WAIR Merch. Category Level" = R,
        tabledata "WR Repl. Status Update Hdr" = R,
        tabledata "WR Repl. Status Update Line" = R,
        tabledata "WR Repl. Status Update Ln SKU" = R,
        tabledata "WR Stock Target Header" = R,
        tabledata "WR Stock Target Line" = R,
        tabledata "WR Transfer Header" = R,
        tabledata "WR Transfer Line" = R;
}