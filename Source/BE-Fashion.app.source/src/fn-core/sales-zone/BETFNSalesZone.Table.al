/// <summary>
/// [sales-zone]
/// Modules: 
/// </summary>
table 5079388 "BET FN Sales Zone"
{
    // BEDAV USC 30.04.2013 beim PrimaryKey-Feld Property NotBlank auf YES gesetzt

    Caption = 'Sales Zone';
    DrillDownPageID = "BET FN Sales Zone";
    LookupPageID = "BET FN Sales Zone";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            Description = 'BEDAV USC 30.04.2013 Property NotBlank YES';
            NotBlank = true;
        }
        field(2; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "Area Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Area Type';
            OptionCaption = 'Area,Corner,Shop';
            OptionMembers = "Area",Corner,Shop;
        }
        field(5; Brand; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
            Description = 'USC 30.11.11 Text => Code';
            TableRelation = "BET FN Brand";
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

            CalcFormula = Sum("BET FN Sales Area".Area WHERE("Area Code" = FIELD(Code),
                                                       "Location Code" = FIELD("Location Filter"),
                                                       "Start Date" = FIELD("Date Filter")));
            Caption = 'Sales Area';
            Editable = false;
            FieldClass = FlowField;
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

