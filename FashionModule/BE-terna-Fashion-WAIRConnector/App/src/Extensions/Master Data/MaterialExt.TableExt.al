namespace BeTerna.Fashion.WAIRConnector;

tableextension 5241094 MaterialExt extends "BET FN Material"
{
    fields
    {
        field(5241082; "BET F2W Sync with WAIR"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Synchronized with WAIR';
            ToolTip = 'Specifies whether the material has been synchronized with WAIR system.';
            AllowInCustomizations = AsReadWrite;
            ObsoleteState = Pending;
            ObsoleteReason = '#51287 Pending removal - Deprecated in WAIR API (will be removed in [31.1])';
            ObsoleteTag = '29.1';
        }
    }

    keys
    {
#pragma warning disable AL0432
        key(BETF2Wkey01; "BET F2W Sync with WAIR")
#pragma warning restore AL0432
        {
            MaintainSiftIndex = false;
        }
    }
}