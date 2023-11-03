/// <summary>
/// [cues]
/// Modules: 
/// </summary>
table 5232582 "BET FN PDM Cue"
{
    // BEDAV USC 13.07.16 Felder 100..106 ENTW_FN_Demo_216 (Ticket 721)

    Caption = 'PDM Cue';
    DataClassification = CustomerContent;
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
        field(14; "Location Filter"; Code[10])
        {
            Caption = 'Location Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(51; "Warehouse Receipts"; Integer)
        {
            CalcFormula = count("Warehouse Receipt Header" where("Location Code" = field("Location Filter")));
            Caption = 'Warehouse Receipts';
            Editable = false;
            FieldClass = FlowField;
        }
        field(62; "Not Relased QC Documents"; Integer)
        {
            CalcFormula = count("BET FN Quality Check Header" where("QM Released (Yes/No)" = const(false),
                                                              Finished = const(false)));
            Caption = 'Not Relased QC Documents';
            Description = 'BEDAV SF 30.05.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(63; "Not Finished QC Documents"; Integer)
        {
            CalcFormula = Count("BET FN Quality Check Header" where("QM Released (Yes/No)" = const(true),
                                                              Finished = const(false)));
            Caption = 'Not Finished QC Documents';
            Description = 'BEDAV SF 30.05.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "Models - All"; Integer)
        {
            CalcFormula = count(Item where("BET FN Ingredient" = const(false),
                                            "BET FN Item Type" = const(Production)));
            Caption = 'Models - All';
            Description = 'BEDAV USC 13.07.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "Ingredients - All"; Integer)
        {
            CalcFormula = count(Item where("BET FN Ingredient" = const(true)));
            Caption = 'Ingredients - All';
            Description = 'BEDAV USC 13.07.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "Production BOM - All"; Integer)
        {
            CalcFormula = count("Production BOM Header");
            Caption = 'Production BOM - All';
            Description = 'BEDAV USC 13.07.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(103; "Calculations - All"; Integer)
        {
            CalcFormula = count("BET FN Calculation Header");
            Caption = 'Calculations - All';
            Description = 'BEDAV USC 13.07.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(104; "Sample Orders"; Integer)
        {
            CalcFormula = count("Purchase Header" where("BET FN Order Type Variable" = const('SAMPLE')));
            Caption = 'Sample Orders';
            Description = 'BEDAV USC 13.07.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(105; "QC Documents All"; Integer)
        {
            CalcFormula = count("BET FN Quality Check Header");
            Caption = 'QC Documents - All';
            Description = 'BEDAV USC 13.07.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(106; "Model Procedure Tasks open"; Integer)
        {
            CalcFormula = count("BET FN Model Procedure Line" where("Item No." = filter(<> ''),
                                                              Status = const(Open),
                                                              Responsibility = field("Salesperson Filter")));
            Caption = 'Model Procedure Tasks - Open';
            Description = 'BEDAV USC 13.07.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(107; "Models - Sale"; Integer)
        {
            CalcFormula = Count(Item where("BET FN Ingredient" = const(false),
                                           "BET FN Item Type" = const(Production),
                                           "BET FN Model Status" = const(Sale)));
            Caption = 'Models - Sale';
            Editable = false;
            FieldClass = FlowField;
        }
        field(108; "Models - Preparation"; Integer)
        {
            CalcFormula = count(Item where("BET FN Ingredient" = const(false),
                                           "BET FN Item Type" = const(Production),
                                           "BET FN Model Status" = const(Preparation)));
            Caption = 'Models - Preparation';
            Editable = false;
            FieldClass = FlowField;
        }
        field(109; "Models - Production"; Integer)
        {
            CalcFormula = count(Item where("BET FN Ingredient" = const(false),
                                           "BET FN Item Type" = const(Production),
                                           "BET FN Model Status" = const(Production)));
            Caption = 'Models - Production';
            Editable = false;
            FieldClass = FlowField;
        }
        field(110; "Salesperson Filter"; Code[20])
        {
            Editable = false;
            TableRelation = "Salesperson/Purchaser".Code;
            FieldClass = FlowFilter;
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

