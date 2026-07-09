namespace BeTerna.Fashion.WAIRConnector;

tableextension 5241098 FashionDocExt extends "BET FN Fashion Document"
{
    fields
    {
        field(5241082; "BET F2W Sync with WAIR"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Synchronized with WAIR';
            ToolTip = 'Specifies whether the fashion document has been synchronized with WAIR system.';
            AllowInCustomizations = AsReadWrite;
        }
    }

    keys
    {
        key(BETF2Wkey01; "BET F2W Sync with WAIR")
        {
            MaintainSiftIndex = false;
        }
    }
}