/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079499 "BET FN Country Size Tranln"
{
    Caption = 'Sizes (Country) Assigned';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Country Size Tranln";
    DrillDownPageId = "BET FN Country Size Tranln";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            NotBlank = true;
            TableRelation = "BET FN Size Runs Total";
            ToolTip = 'Specifies the Size Run.';
        }
        field(2; Size; Code[10])
        {
            Caption = 'Size Code';
            NotBlank = true;
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(3; "Country Code"; Code[10])
        {
            Caption = 'Country Code';
            NotBlank = true;
            TableRelation = "Country/Region".Code where("BET FN Reference Size" = const(true));
            ToolTip = 'Specifies the Country Code.';
        }
        field(4; "Reference Size"; Code[10])
        {
            Caption = 'Reference Size';
            ToolTip = 'Specifies the Reference Size.';
        }
        field(5; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
    }

    keys
    {
        key(Key1; "Size Run", Size, "Country Code")
        {
            Clustered = true;
        }
        key(Key2; "Country Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'You cannot rename a %1.', Comment = '%1';
    begin
        Error(RenameNotAllowedErr, TableCaption());
    end;
}

