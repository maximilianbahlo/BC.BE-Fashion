/// <summary>
/// [ident]
/// Modules: 
/// </summary>
table 5079245 "BET FN Label Type"
{

    Caption = 'Label Type';
    DataCaptionFields = "Code";
    DrillDownPageId = "BET FN Label Type";
    LookupPageId = "BET FN Label Type";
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
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; Process; Option)
        {
            Caption = 'Process';
            OptionCaption = 'Self printing,Text output';
            OptionMembers = "Self printing","Text output";
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(4; "Weighting Base"; Decimal)
        {
            Caption = 'Weighting Base';
            ObsoleteState = Removed;
            ObsoleteReason = '#23920 field will be replaced in the future';
            ObsoleteTag = '21.5';
        }
        field(5; "Label Type Process"; Enum "BET FN Label Type Process")
        {
            Caption = 'Process';
            ToolTip = 'Specifies the Process.';
            trigger OnValidate()
            begin
                if "Label Type Process" = "Label Type Process"::"Text output" then
                    TestField("Report ID", 0);
            end;
        }
        #region [label-print-job]
        field(6; "Report ID"; Integer)
        {
            Caption = 'Report ID';
            TableRelation = AllObjWithCaption."Object ID" where("Object Type" = const(Report));
            ToolTip = 'Specifies the report id that is used to print the label.';
            trigger OnValidate()
            var
                ReportIdCannotBeSpecifiedForProcessErr: Label 'Report ID cannot be specified when Process is %1.', Comment = '%1';
            begin
                if ("Report ID" <> 0) and ("Label Type Process" = "Label Type Process"::"Text output") then
                    Error(ReportIdCannotBeSpecifiedForProcessErr, Format("Label Type Process"));
            end;
        }
        field(7; "Report Caption"; Text[250])
        {
            CalcFormula = lookup(AllObjWithCaption."Object Caption" where("Object Type" = const(Report),
                                                                           "Object ID" = field("Report ID")));
            Caption = 'Report Caption';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the report caption.';
        }
        #endregion [label-print-job]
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
}

