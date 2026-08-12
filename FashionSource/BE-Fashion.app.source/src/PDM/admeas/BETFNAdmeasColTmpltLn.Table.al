/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
table 5138696 "BET FN Admeas Col Tmplt Ln"
{

    Caption = 'Admeas. Column Template Line';
    DrillDownPageId = "BET FN Admeas Col Tmplt Ln";
    LookupPageId = "BET FN Admeas Col Tmplt Ln";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Sample Type" = r;

    fields
    {
        field(1; "Admeas. Template Column Header"; Code[10])
        {
            Caption = 'Admeas. Template Column Header';
            NotBlank = true;
            TableRelation = "BET FN Admeasurement Col Tmplt";
        }
        field(2; Caption; Code[10])
        {
            Caption = 'Caption Code';
            TableRelation = "BET FN Sample Type";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Caption.';
            trigger OnValidate()
            var
                BETFNSampleType: Record "BET FN Sample Type";
            begin
                if BETFNSampleType.Get(Caption) then
                    Description := BETFNSampleType.Description;
            end;
        }
        field(3; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(4; Sequence; Integer)
        {
            Caption = 'Sequence';
            ToolTip = 'Specifies the Sequence.';
        }
    }

    keys
    {
        key(Key1; "Admeas. Template Column Header", Caption)
        {
            Clustered = true;
        }
        key(Key2; "Admeas. Template Column Header", Sequence)
        {
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }
}
