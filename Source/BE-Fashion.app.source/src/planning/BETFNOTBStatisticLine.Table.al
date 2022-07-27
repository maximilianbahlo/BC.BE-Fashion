/// <summary>
/// [planning]
/// Modules: 
/// </summary>
table 5138635 "BET FN OTB Statistic Line"
{
    Caption = 'OTB Statistic Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; Level1; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Level1';
        }
        field(2; Level2; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Level2';
        }
        field(3; Level3; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Level3';
        }
        field(4; Level4; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Level4';
        }
        field(6; Season; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        field(8; "Order Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Date';
        }
        field(9; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(11; "Limit Plan Purchase"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Limit Plan Purchase';
        }
        field(12; "Limit Plan Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Limit Plan Quantity';
        }
        field(13; "Limit Plan Sale"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Limit Plan Sale';
        }
        field(14; "Limit Plan Calc."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Limit Plan Calc.';
        }
        field(21; "Limit Act. Purchase"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Limit Act. Purchase';
        }
        field(22; "Limit Act. Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Limit Act. Quantity';
        }
        field(23; "Limit Act. Sale"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Limit Act. Sale';
        }
        field(24; "Limit Act. Calc."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Limit Act. Calc.';
        }
        field(31; "Limit Rest Purchase"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Limit Rest Purchase';
        }
        field(32; "Limit Rest Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Limit Rest Quantity';
        }
        field(33; "Limit Rest Sale"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Limit Rest Sale';
        }
        field(34; "Limit Rest Calc."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Limit Rest Calc.';
        }
        field(41; "This Order Purchase"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'This Order Purchase';
        }
        field(42; "This Order Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'This Order Quantity';
        }
        field(43; "This Order Sale"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'This Order Sale';
        }
        field(44; "This Order Calc."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'This Order Calc.';
        }
    }

    keys
    {
        key(Key1; Level1, Level2, Level3, Level4, "Order Date")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

