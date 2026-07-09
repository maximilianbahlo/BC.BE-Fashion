namespace BeTerna.Fashion.WAIRConnector;

tableextension 5241096 SizesAssignedExt extends "BET FN Sizes Assigned"
{
    fields
    {
        field(5241082; "BET F2W Sync with WAIR"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Synchronized with WAIR';
            ToolTip = 'Specifies whether the size run/size - combination has been synchronized with WAIR system.';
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