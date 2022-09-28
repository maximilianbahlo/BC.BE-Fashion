/// <summary>
/// Records every shipping agent label request.
/// 
/// Modules: [shipping-agent-label] 
/// </summary>
table 5079233 "BET FN Shipping Agt Lbl Entry"
{
    Caption = 'Shipping Agent Label Entry';
    DrillDownPageID = "BET FN Shipping Agt Lbl Entry";
    LookupPageID = "BET FN Shipping Agt Lbl Entry";
    DataPerCompany = true;
    DataClassification = CustomerContent;
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal';
    ObsoleteTag = '20.2';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
            Editable = false;
            AutoIncrement = true;
        }
        field(2; "Shipping Agent"; Enum "BET FN Shipping Agent")
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent';
        }
        field(3; Request; Blob)
        {
            DataClassification = CustomerContent;
            Caption = 'Request';
            Compressed = true;
        }
        field(4; Response; Blob)
        {
            DataClassification = CustomerContent;
            Caption = 'Response';
            Compressed = true;
        }
        field(5; "HTTP Status Code"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'HTTP Status Code';
        }
        field(6; Successful; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Successful';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }
}

