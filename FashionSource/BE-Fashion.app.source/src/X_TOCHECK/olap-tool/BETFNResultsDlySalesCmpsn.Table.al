/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407659 "BET FN Results Dly Sales Cmpsn"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';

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
            ObsoleteState = Pending;
            ObsoleteReason = '#48489. Pending removal - Location Code has to be Code 10 (29.5)';
            ObsoleteTag = '27.5';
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
        field(14; "Loc. Code"; Code[10])
        {
            Caption = 'Location Code';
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