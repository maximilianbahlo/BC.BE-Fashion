namespace BeTerna.Fashion.WAIRConnector;

tableextension 5241084 RestackingHeaderExt extends "BET FN Restacking Header"
{
    fields
    {
        field(5241082; "BET F2W Created from WAIR"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Created from WAIR';
            ToolTip = 'Specifies whether the restacking header was created from WAIR system.';
            AllowInCustomizations = AsReadWrite;
        }
        field(5241083; "BET F2W WAIR Source Doc No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'WAIR Source Document No.';
            ToolTip = 'Specifies the document number from WAIR system that is the source for this restacking document.';
            AllowInCustomizations = AsReadWrite;
        }
    }

    keys
    {
        key(BETF2Wkey01; "BET F2W Created from WAIR")
        {
            MaintainSiftIndex = false;
        }
    }
}