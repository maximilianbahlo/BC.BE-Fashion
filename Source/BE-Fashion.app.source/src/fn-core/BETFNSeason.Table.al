/// <summary>
/// [fn-core]
/// Modules: [inventory-valuation]
/// </summary>
table 5079230 "BET FN Season"
{
    // BEDAV USC 30.04.2013 beim PrimaryKey-Feld Property NotBlank auf YES gesetzt
    // beterna USC 20.04.2017 Vereinheitlichung der Optionwerte und -captions von Season Type (#892)

    Caption = 'Season';
    DataCaptionFields = "Code";
    LookupPageID = "BET FN Season";

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            Description = 'BEDAV USC 30.04.2013 Property NotBlank auf YES gesetzt';
            NotBlank = true;
        }
        field(2; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "Starting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Starting Date';
        }
        field(4; "End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'End Date';
        }
        field(5; "Season To Compare"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season To Compare';
            TableRelation = "BET FN Season";
        }
        field(6; "Reduction %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Reduction %';
            DecimalPlaces = 1 : 1;
            MaxValue = 100;
            MinValue = 0;
            Description = 'beterna FD 03.12.2021 obsolete';
            ObsoleteState = Pending;
            ObsoleteReason = 'Redesign - replaced by field Aging Sequence';
        }
        field(9; "Season Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Season Type';
            OptionCaption = 'Complete Year,Summer,Winter';
            OptionMembers = "Complete Year",Summer,Winter;
        }
        #region [inventory-valuation]
        field(10; "Aging Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Aging Sequence';
            MinValue = 0;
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

