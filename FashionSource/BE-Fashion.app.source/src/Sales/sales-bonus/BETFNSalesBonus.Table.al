/// <summary>
/// [sales-bonus]
/// Modules: 
/// </summary>
table 5079347 "BET FN Sales Bonus"
{
    Caption = 'Sales Bonus Codes';
    DrillDownPageId = "BET FN Sales Bonus";
    LookupPageId = "BET FN Sales Bonus";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Sales Bonus Item" = r;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
            NotBlank = true;
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
        }
        field(3; Amount; Decimal)
        {
            Caption = 'Amount';
            ToolTip = 'Specifies the Amount.';
        }
        field(4; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Amount,Percent';
            OptionMembers = Amount,Percent;
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(5; "Sales Bonus Type"; Enum "BET FN Sales Bonus Type")
        {
            Caption = 'Sales Bonus Type';
            ToolTip = 'Specifies the Sales Bonus Type.';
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

