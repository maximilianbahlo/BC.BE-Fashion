/// <summary>
/// [ident]
/// Modules: 
/// </summary>
table 5079245 "BET FN Label Type"
{
    // BEDAV USC 30.04.2013 beim PrimaryKey-Feld Property NotBlank auf YES gesetzt

    Caption = 'Label Type';
    DataCaptionFields = "Code";
    DrillDownPageId = "BET FN Label Type";
    LookupPageId = "BET FN Label Type";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            Description = 'BEDAV USC 30.04.2013 Property NotBlank auf YES gesetzt';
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
        }
        #region [label-print-job]
        field(6; "Report ID"; Integer)
        {
            Caption = 'Report ID';
            TableRelation = AllObjWithCaption."Object ID" where("Object Type" = const(Report));
            ToolTip = 'Specifies the report id that is used to print the label.';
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

