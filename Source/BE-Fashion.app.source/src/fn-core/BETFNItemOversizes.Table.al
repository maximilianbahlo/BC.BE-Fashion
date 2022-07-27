/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079223 "BET FN Item Oversizes"
{
    Caption = 'Item Oversizes';
    DataCaptionFields = "Item No.", "Size Run";
    DrillDownPageID = "BET FN Item Oversizes";
    LookupPageID = "BET FN Item Oversizes";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(2; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(3; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(4; "Oversize Charge %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Oversize Charge %';
        }
    }

    keys
    {
        key(Key1; "Item No.", "Size Run", Size)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

