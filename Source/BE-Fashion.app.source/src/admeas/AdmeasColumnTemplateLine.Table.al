/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
//#pragma implicitwith disable
table 5138696 "Admeas. Column Template Line"
{
    // //BEDAV AD 26.03.09 TableRelation von Caption auf "Sample Type" (ohne Prüfung) gestellt

    Caption = 'Admeas. Column Template Line';
    DrillDownPageID = "Admeas. Column Template Line";
    LookupPageID = "Admeas. Column Template Line";

    fields
    {
        field(1; "Admeas. Template Column Header"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Admeas. Template Column Header';
            NotBlank = true;
            TableRelation = "Admeas. Column Template";
        }
        field(2; Caption; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Caption Code';
            TableRelation = "Sample Type";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                SampleType_LT: Record "Sample Type";
            begin
                if SampleType_LT.Get(Caption) then
                    Description := SampleType_LT.Description;
            end;
        }
        field(3; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(4; Sequence; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sequence';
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
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }
}

//#pragma implicitwith restore

