/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079222 "BET FN Vendor Oversizes"
{
    Caption = 'Vendor Oversizes';
    DataCaptionFields = "Vendor No.", "Size Run";
    DrillDownPageID = "BET FN Vendor Oversizes";
    LookupPageID = "BET FN Vendor Oversizes";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }
        field(2; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Total";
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
        key(Key1; "Vendor No.", "Size Run", Size)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

