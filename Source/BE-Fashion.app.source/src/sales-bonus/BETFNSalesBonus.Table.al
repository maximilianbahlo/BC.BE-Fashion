/// <summary>
/// [sales-bonus]
/// Modules: 
/// </summary>
table 5079347 "BET FN Sales Bonus"
{
    Caption = 'Sales Bonus Codes';
    DrillDownPageID = "BET FN Sales Bonus";
    LookupPageID = "BET FN Sales Bonus";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; Amount; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount';
        }
        field(4; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            OptionCaption = 'Amount,Percent';
            OptionMembers = Amount,Percent;
            ObsoleteState = Pending;
            ObsoleteReason = 'v20 #18473 field wil be replaced by new field Sales Bonus Type';
            ObsoleteTag = '20.2';
        }
        field(5; "Sales Bonus Type"; Enum "BET FN Sales Bonus Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Bonus Type';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        SalesBonusItem_LT: Record "BET FN Sales Bonus Item";
        DeleteNotAllowedErr: Label 'Delete is not allowed, because item bonus exists for this code.';
    begin
        SalesBonusItem_LT.SetRange("Bonus Code", Code);
        if not SalesBonusItem_LT.IsEmpty() then
            Error(DeleteNotAllowedErr);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

