/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407659 "BET FN Results Dly Sales Cmpsn"
{

    Caption = 'Results Daily Sales Comparison';
    DataClassification = CustomerContent;
    Access = Public;

    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Rec ID"; Integer)
        {
            Caption = 'Rec ID';
        }
        field(2; "Request ID"; Integer)
        {
            Caption = 'Request ID';
        }
        field(3; "Location Code"; Code[20])
        {
            Caption = 'Location Code';
        }
        field(4; "Date CY"; Date)
        {
            Caption = 'Start Date CY';
        }
        field(10; "Net Sales Amount CY"; Decimal)
        {
            Caption = 'Net Sales Amount CY';
        }
        field(11; "Net Sales Amount PY"; Decimal)
        {
            Caption = 'Net Sales Amount PY';
        }
        field(12; "Sales Gross Profit CY"; Decimal)
        {
            Caption = 'Sales Gross Profit CY';
        }
        field(13; "Sales Gross Profit PY"; Decimal)
        {
            Caption = 'Sales Gross Profit PY';
        }
    }

    keys
    {
        key(Key1; "Rec ID")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}