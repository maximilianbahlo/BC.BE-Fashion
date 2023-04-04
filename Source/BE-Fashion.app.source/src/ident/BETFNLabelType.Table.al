/// <summary>
/// [ident]
/// Modules: 
/// </summary>
table 5079245 "BET FN Label Type"
{
    // BEDAV USC 30.04.2013 beim PrimaryKey-Feld Property NotBlank auf YES gesetzt

    Caption = 'Label Type';
    DataCaptionFields = "Code";
    DrillDownPageID = "BET FN Label Type";
    LookupPageID = "BET FN Label Type";
    DataClassification = CustomerContent;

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
        field(3; Process; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Process';
            OptionCaption = 'Self printing,Text output';
            OptionMembers = "Self printing","Text output";
            ObsoleteState = Pending;
            ObsoleteReason = 'v20 #18475 field will be replaced by new field Label Type Process';
            ObsoleteTag = '20.2';
        }
        field(4; "Weighting Base"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Weighting Base';
            ObsoleteState = Pending;
            ObsoleteReason = '#23920 field will be replaced in the future';
            ObsoleteTag = '21.5';
        }
        field(5; "Label Type Process"; Enum "BET FN Label Type Process")
        {
            DataClassification = CustomerContent;
            Caption = 'Process';
        }
        #region [label-print-job]
        field(6; "Report ID"; Integer)
        {
            Caption = 'Report ID';
            TableRelation = AllObjWithCaption."Object ID" WHERE("Object Type" = CONST(Report));
        }
        field(7; "Report Caption"; Text[250])
        {
            CalcFormula = Lookup(AllObjWithCaption."Object Caption" WHERE("Object Type" = CONST(Report),
                                                                           "Object ID" = FIELD("Report ID")));
            Caption = 'Report Caption';
            Editable = false;
            FieldClass = FlowField;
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

