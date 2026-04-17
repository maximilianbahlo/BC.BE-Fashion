/// <summary>
/// [cues]
/// Modules: 
/// </summary>
table 5232582 "BET FN PDM Cue"
{

    Caption = 'PDM Cue';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            NotBlank = true;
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
            ToolTip = 'Specifies the value of the Overdue Date Filter field.';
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
        field(15; "Location Filter WHS"; Code[10])
        {
            Caption = 'Location Filter WHS';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(16; "Proc. Chain Resp Person Filter"; Code[20])
        {
            Caption = 'Process Chain Responsible Person Filter';
            Editable = false;
            FieldClass = FlowFilter;
            ObsoleteState = Pending;
            ObsoleteReason = '#1998 Pending removal - Moved to Process Chain (26,1)';
            ObsoleteTag = '26,1';
        }

        field(51; "Warehouse Receipts"; Integer)
        {
            CalcFormula = count("Warehouse Receipt Header" where("Location Code" = field("Location Filter WHS")));
            Caption = 'Warehouse Receipts';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Warehouse Receipts field.';
        }
        field(62; "Not Relased QC Documents"; Integer)
        {
            CalcFormula = count("BET FN Quality Check Header" where("QM Released (Yes/No)" = const(false),
                                                              Finished = const(false)));
            Caption = 'Not Relased QC Documents';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Not Relased QC Documents field.';
        }
        field(63; "Not Finished QC Documents"; Integer)
        {
            CalcFormula = count("BET FN Quality Check Header" where("QM Released (Yes/No)" = const(true),
                                                              Finished = const(false)));
            Caption = 'Not Finished QC Documents';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Not Finished QC Documents field.';
        }
        field(100; "Models - All"; Integer)
        {
            CalcFormula = count(Item where("BET FN Ingredient" = const(false),
                                            "BET FN Item Type" = const(Production)));
            Caption = 'Models - All';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Models -All field.';
        }
        field(101; "Ingredients - All"; Integer)
        {
            CalcFormula = count(Item where("BET FN Ingredient" = const(true)));
            Caption = 'Ingredients - All';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Ingredients - All field.';
        }
        field(102; "Production BOM - All"; Integer)
        {
            CalcFormula = count("Production BOM Header");
            Caption = 'Production BOM - All';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Production BOM - All field.';
        }
        field(103; "Calculations - All"; Integer)
        {
            CalcFormula = count("BET FN Calculation Header");
            Caption = 'Calculations - All';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Calculations - All field.';
        }
        field(104; "Sample Orders"; Integer)
        {
            CalcFormula = count("Purchase Header" where("BET FN Order Type Variable" = const('SAMPLE')));
            Caption = 'Sample Orders';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Sample Orders field.';
        }
        field(105; "QC Documents All"; Integer)
        {
            CalcFormula = count("BET FN Quality Check Header");
            Caption = 'QC Documents - All';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the QC Documents - All field.';
        }
        field(106; "Model Procedure Tasks open"; Integer)
        {
            CalcFormula = count("BET FN Model Procedure Line" where("Item No." = filter(<> ''),
                                                              Status = const(Open),
                                                              Responsibility = field("Salesperson Filter")));
            Caption = 'Model Procedure Tasks - Open';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Model Procedure Tasks - Open field.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37157 Removed to  Process Chain';
            ObsoleteTag = '26.0';

        }
        field(107; "Models - Sale"; Integer)
        {
            CalcFormula = count(Item where("BET FN Ingredient" = const(false),
                                           "BET FN Item Type" = const(Production),
                                           "BET FN Model Status" = const(Sale)));
            Caption = 'Models - Sale';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Models - Sale field.';
        }
        field(108; "Models - Preparation"; Integer)
        {
            CalcFormula = count(Item where("BET FN Ingredient" = const(false),
                                           "BET FN Item Type" = const(Production),
                                           "BET FN Model Status" = const(Preparation)));
            Caption = 'Models - Preparation';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Models - Preparation field.';
        }
        field(109; "Models - Production"; Integer)
        {
            CalcFormula = count(Item where("BET FN Ingredient" = const(false),
                                           "BET FN Item Type" = const(Production),
                                           "BET FN Model Status" = const(Production)));
            Caption = 'Models - Production';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Models - Production field.';
        }
        field(110; "Salesperson Filter"; Code[20])
        {
            Editable = false;
            TableRelation = "Salesperson/Purchaser".Code;
            FieldClass = FlowFilter;
            ToolTip = 'Specifies the value of the Salesperson Filter field.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37157 Removed to  Process Chain';
            ObsoleteTag = '26.0';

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

