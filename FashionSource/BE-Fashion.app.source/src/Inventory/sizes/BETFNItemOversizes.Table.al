/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079223 "BET FN Item Oversizes"
{
    Caption = 'Item Oversizes';
    DataCaptionFields = "Item No.", "Size Run";
    DrillDownPageId = "BET FN Item Oversizes";
    LookupPageId = "BET FN Item Oversizes";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(2; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(3; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(4; "Oversize Charge %"; Decimal)
        {
            Caption = 'Oversize Charge %';
            ToolTip = 'Specifies the Oversize Charge %.';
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

