namespace BeTerna.Fashion.WAIRConnector;

tableextension 5241099 "Keep In Stock Qties Ext" extends "BET FN Keep In Stock Qties"
{
    fields
    {
        field(5241082; "BET F2W Created from WAIR"; Boolean)
        {
            DataClassification = CustomerContent;
            AllowInCustomizations = AsReadOnly;
            Caption = 'Created from WAIR';
            ToolTip = 'Specifies whether the record was created from WAIR system.';
            ObsoleteState = Pending;
            ObsoleteReason = '#49369 Pending removal - Use "Source Type" field in FN (will be removed in 30.0)';
            ObsoleteTag = '28.0';
        }
        field(5241083; "BET F2W WAIR Source Doc No."; Code[20])
        {
            DataClassification = CustomerContent;
            AllowInCustomizations = AsReadOnly;
            Caption = 'WAIR Source Document No.';
            ToolTip = 'Specifies the source document number from WAIR system.';
            TableRelation = "WR Stock Target Header"."No.";
            ObsoleteState = Pending;
            ObsoleteReason = '#49369 Pending removal - Use "Source No." field in FN (will be removed in 30.0)';
            ObsoleteTag = '28.0';
        }
        field(5241084; "BET F2W Sync with WAIR"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Synchronized with WAIR';
            ToolTip = 'Specifies whether the keep in stock quantity has been synchronized with WAIR system.';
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