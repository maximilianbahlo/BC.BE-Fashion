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
            ObsoleteState = Pending;
            ObsoleteTag = '28.4';
            ObsoleteReason = 'Replaced by field 19 "SeasonType" of type Enum "BET FN Season Type".';
            ToolTip = 'Specifies the Season Type.';

            trigger OnValidate()
            begin
                case "Season Type" of
                    "Season Type"::"Complete Year":
                        "SeasonType" := "BET FN Season Type"::"All Year";
                    "Season Type"::Summer:
                        "SeasonType" := "BET FN Season Type"::Summer;
                    "Season Type"::Winter:
                        "SeasonType" := "BET FN Season Type"::Winter;
                end;
            end;
        }
        #region [inventory-valuation]
        field(10; "Aging Sequence"; Integer)
        {
            Caption = 'Aging Sequence';
            MinValue = 0;
            ToolTip = 'Specifies the Aging Sequence.';
        }
        #endregion [inventory-valuation]
        field(19; "SeasonType"; Enum "BET FN Season Type")
        {
            Caption = 'Season Type';
            ToolTip = 'Specifies the Season Type.';

            trigger OnValidate()
            begin
#pragma warning disable AL0432
                case "SeasonType" of
                    "BET FN Season Type"::"All Year":
                        "Season Type" := "Season Type"::"Complete Year";
                    "BET FN Season Type"::Summer:
                        "Season Type" := "Season Type"::Summer;
                    "BET FN Season Type"::Winter:
                        "Season Type" := "Season Type"::Winter;
                end;
#pragma warning restore AL0432
            end;
        }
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
#pragma warning disable AL0432
        key(Key3; "Season Type")
        {
        }
#pragma warning restore AL0432
        key(Key4; "SeasonType")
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
