namespace BeTerna.Fashion.WAIRConnector;

tableextension 5241088 DivisionExt extends "BET FN Division"
{
    fields
    {
        field(5241082; "BET F2W Sync with WAIR"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Synchronized with WAIR';
            ToolTip = 'Specifies whether the division has been synchronized with WAIR system.';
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