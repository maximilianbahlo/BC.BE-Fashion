/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079223 "Item Oversizes"
{
    Caption = 'Item Oversizes';
    DataCaptionFields = "Item No.", "Size Run";
    DrillDownPageID = "Item Oversizes";
    LookupPageID = "Item Oversizes";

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
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(3; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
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

