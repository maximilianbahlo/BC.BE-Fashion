/// <summary>
/// [fn-core]
/// Modules: [inventory-valuation]
/// </summary>
table 5079230 "BET FN Season"
{

    Caption = 'Season';
    DataCaptionFields = "Code";
    LookupPageId = "BET FN Season";
    DrillDownPageId = "BET FN Season";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the Season_GT.Code.';
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
            ToolTip = 'Specifies the Starting Date.';
        }
        field(4; "End Date"; Date)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the Ending Date.';
        }
        field(5; "Season To Compare"; Code[10])
        {
            Caption = 'Season To Compare';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Season To Compare.';
        }
        field(9; "Season Type"; Option)
        {
            Caption = 'Season Type';
            OptionCaption = 'Complete Year,Summer,Winter';
            OptionMembers = "Complete Year",Summer,Winter;
            ToolTip = 'Specifies the Season Type.';
        }
        #region [inventory-valuation]
        field(10; "Aging Sequence"; Integer)
        {
            Caption = 'Aging Sequence';
            MinValue = 0;
            ToolTip = 'Specifies the Aging Sequence.';
        }
        #endregion [inventory-valuation]
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
        key(Key2; "Starting Date")
        {
        }
        key(Key3; "Season Type")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_LTR: RecordRef;
    begin
        RecRefToCheck_LTR.GetTable(Rec);
        FashionCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

