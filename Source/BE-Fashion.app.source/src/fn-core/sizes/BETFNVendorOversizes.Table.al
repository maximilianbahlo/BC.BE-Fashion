/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079222 "BET FN Vendor Oversizes"
{
    Caption = 'Vendor Oversizes';
    DataCaptionFields = "Vendor No.", "Size Run";
    DrillDownPageId = "BET FN Vendor Oversizes";
    LookupPageId = "BET FN Vendor Oversizes";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }
        field(2; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Total";
        }
        field(3; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }
        field(4; "Oversize Charge %"; Decimal)
        {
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

