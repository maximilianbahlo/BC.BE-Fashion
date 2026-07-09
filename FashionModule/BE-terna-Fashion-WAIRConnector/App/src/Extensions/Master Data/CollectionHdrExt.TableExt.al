namespace BeTerna.Fashion.WAIRConnector;

tableextension 5241091 CollectionHdrExt extends "BET FN Collection Header"
{
    fields
    {
        field(5241082; "BET F2W Sync with WAIR"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Synchronized with WAIR';
            ToolTip = 'Specifies whether the collection has been synchronized with WAIR system.';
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