/// <summary>
/// Records every shipping agent label request.
/// 
/// Modules: [shipping-agent-label] 
/// </summary>
table 5079233 "BET FN Shipping Agt Lbl Entry"
{
    Caption = 'Shipping Agent Label Entry';
    // DrillDownPageID = "BET FN Shipping Agt Lbl Entry";
    // LookupPageID = "BET FN Shipping Agt Lbl Entry";
    DataPerCompany = true;
    DataClassification = CustomerContent;
    ObsoleteState = Removed;
    ObsoleteReason = 'Removed';
    ObsoleteTag = '23.0';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            Editable = false;
            AutoIncrement = true;
        }
        field(2; "Shipping Agent"; Enum "BET FN Shipping Agent")
        {
            Caption = 'Shipping Agent';
        }
        field(3; Request; Blob)
        {
            Caption = 'Request';
            Compressed = true;
        }
        field(4; Response; Blob)
        {
            Caption = 'Response';
            Compressed = true;
        }
        field(5; "HTTP Status Code"; Integer)
        {
            Caption = 'HTTP Status Code';
        }
        field(6; Successful; Boolean)
        {
            Caption = 'Successful';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }
}

