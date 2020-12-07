/// <summary>
/// [cues]
/// Modules: 
/// </summary>
table 5232582 "BET FN PDM Cue"
{
    // BEDAV USC 13.07.16 Felder 100..106 ENTW_FN_Demo_216 (Ticket 721)

    Caption = 'PDM Cue';

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Primary Key';
        }
        field(10; "Due Date Filter"; Date)
        {

            Caption = 'Due Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(11; "Overdue Date Filter"; Date)
        {

            Caption = 'Overdue Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(12; "Date Filter"; Date)
        {

            Caption = 'Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(13; "Date Filter2"; Date)
        {

            Caption = 'Date Filter2';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(100; "Models - All"; Integer)
        {

            CalcFormula = Count(Item WHERE("BET FN Ingredient" = CONST(false),
                                            "BET FN Item Type" = CONST(Production)));
            Caption = 'All Models';
            Description = 'BEDAV USC 13.07.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "Ingredients - All"; Integer)
        {

            CalcFormula = Count(Item WHERE("BET FN Ingredient" = CONST(true)));
            Caption = 'All Ingredients';
            Description = 'BEDAV USC 13.07.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "Production BOM - All"; Integer)
        {

            CalcFormula = Count("Production BOM Header");
            Caption = 'All Production BOM';
            Description = 'BEDAV USC 13.07.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(103; "Calculations - All"; Integer)
        {

            CalcFormula = Count("BET FN Calculation Header");
            Caption = 'Calculations - All';
            Description = 'BEDAV USC 13.07.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(104; "Sample Orders"; Integer)
        {

            CalcFormula = Count("Purchase Header" WHERE("BET FN Order Type Variable" = CONST('SAMPLE')));
            Caption = 'Sample Orders';
            Description = 'BEDAV USC 13.07.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(105; "QS Documents"; Integer)
        {

            CalcFormula = Count("BET FN Quality Check Header");
            Caption = 'QS Documents';
            Description = 'BEDAV USC 13.07.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(106; "Modell Procedure Tasks open"; Integer)
        {

            CalcFormula = Count("BET FN Model Procedure Line" WHERE("Item No." = FILTER(<> ''),
                                                              Status = CONST(Finished)));
            Caption = 'Modellvorgangsaufgaben offen';
            Description = 'BEDAV USC 13.07.16';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

