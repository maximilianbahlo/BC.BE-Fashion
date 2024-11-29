/// <summary>
/// [sales-zone]
/// Modules: 
/// </summary>
table 5079388 "BET FN Sales Zone"
{
    // BEDAV USC 30.04.2013 beim PrimaryKey-Feld Property NotBlank auf YES gesetzt

    Caption = 'Sales Zone';
    DrillDownPageId = "BET FN Sales Zone";
    LookupPageId = "BET FN Sales Zone";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            Description = 'BEDAV USC 30.04.2013 Property NotBlank YES';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "Area Type"; Option)
        {
            Caption = 'Area Type';
            OptionCaption = 'Area,Corner,Shop';
            OptionMembers = "Area",Corner,Shop;
            ToolTip = 'Specifies the Area Type.';
        }
        field(5; Brand; Code[10])
        {
            Caption = 'Brand Code';
            Description = 'USC 30.11.11 Text => Code';
            TableRelation = "BET FN Brand";
            ToolTip = 'Specifies the Brand.';
        }
        field(10; "Location Filter"; Code[10])
        {

            Caption = 'Location Filter';
            FieldClass = FlowFilter;
            TableRelation = Location;
        }
        field(11; "Date Filter"; Date)
        {

            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(100; "Sales Area"; Decimal)
        {

            CalcFormula = sum("BET FN Sales Area".Area where("Area Code" = field(Code),
                                                       "Location Code" = field("Location Filter"),
                                                       "Start Date" = field("Date Filter")));
            Caption = 'Sales Area';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Sales Area.';
        }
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

    trigger OnDelete()
    begin
        SalesArea_GT.SetRange("Area Code", Code);
        SalesArea_GT.DeleteAll();
    end;

    var
        SalesArea_GT: Record "BET FN Sales Area";
}

