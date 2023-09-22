/// <summary>
/// [planning]
/// Modules: 
/// </summary>
table 5138650 "BET FN Planning Value Cube"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Index 1"; Code[20])
        {
            DataClassification = CustomerContent;
            NotBlank = false;
        }
        field(2; "Index 2"; Code[20])
        {
            DataClassification = CustomerContent;
            NotBlank = false;
        }
        field(3; "Index 3"; Code[20])
        {
            DataClassification = CustomerContent;
            NotBlank = false;
        }
        field(4; "Index 4"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(5; "Index 5"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(6; "Index 6"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(11; Date; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Date';
        }
        field(12; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            AutoIncrement = true;
            Caption = 'Cube Entry No.';
            Description = 'PK';
        }
        field(101; "Planning Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Planning Document No.';
            NotBlank = true;
            TableRelation = "BET FN Planning Document";
        }
        field(206; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            OptionCaption = 'Plan,Actual';
            OptionMembers = Plan,Actual;
        }
        field(302; "Fixed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Fixed';
        }
        field(310; "First Month"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'First Month';
        }
        field(311; "Last Month"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Month';
        }
        field(321; "Time-Stamp"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Time-Stamp';
            Editable = false;
        }
        field(2010; "Plan Sales Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Amount';
            DecimalPlaces = 0 : 5;
        }
        field(2011; "Plan Sales Amount Net"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Amount Net';
        }
        field(2020; "Plan Sal. Am. Discount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sal. Am. Discount';
            DecimalPlaces = 0 : 5;
        }
        field(2021; "Plan Discount Net"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Discount Net';
        }
        field(2030; "Plan Sales Init. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Init. Inv.';
        }
        field(2035; "Plan Sales Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Closing Inv.';
        }
        field(2040; "Plan Gross Sales Pr. Reduction"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Gross Sales Pr. Reduction';
        }
        field(2050; "Plan Sales Am. Purchase"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Am. Purchase';
        }
        field(2051; "Plan Sales Am. Purch. 1"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Am. Purchase 1';
        }
        field(2052; "Plan Sales Am. Purch. 2"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Am. Purchase 2';
        }
        field(2053; "Plan Sales Am. Purch. 3"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Am. Purchase 3';
        }
        field(2054; "Plan Sales Am. Purch. 4"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Am. Purchase 4';
        }
        field(2055; "Plan Sales Am. Purch. 5"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Am. Purchase 5';
        }
        field(2110; "Plan Qty. Sale"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Sale';
        }
        field(2130; "Plan Qty. Init. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Init. Inv.';
        }
        field(2135; "Plan Qty. Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Closing Inv.';
        }
        field(2150; "Plan Qty. Purchase"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Purchase';
        }
        field(2210; "Plan Cost of Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost of Sales';
        }
        field(2230; "Plan Cost Init. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Init. Inv.';
        }
        field(2235; "Plan Cost Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Closing Inv.';
        }
        field(2250; "Plan Cost Am. Purchase"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Val. Purchase';
        }
        field(2251; "Plan Cost Am. Purch. 1"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Amount Purchase 1';
        }
        field(2252; "Plan Cost Am. Purch. 2"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Amount Purchase 2';
        }
        field(2253; "Plan Cost Am. Purch. 3"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Amount Purchase 3';
        }
        field(2254; "Plan Cost Am. Purch. 4"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Amount Purchase 4';
        }
        field(2255; "Plan Cost Am. Purch. 5"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Amount Purchase 5';
        }
        field(2260; "Plan Sales Order Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Order Amount';
        }
        field(2261; "Plan Sales Order Qty."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Order Quantity';
        }
        field(2514; "Plan Purch. Limit 1"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Purch. Limit 1';
            Description = 'BEDAV ASH 130123: für Aufteilung EK-Limit';
        }
        field(2515; "Plan Purch. Limit 2"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Purch. Limit 2';
            Description = 'BEDAV ASH 130123: für Aufteilung EK-Limit';
        }
        field(2516; "Plan Purch. Limit 3"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Purch. Limit 3';
            Description = 'BEDAV ASH 130123: für Aufteilung EK-Limit';
        }
        field(2517; "Plan Purch. Limit 4"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Purch. Limit 4';
            Description = 'BEDAV ASH 130123: für Aufteilung EK-Limit';
        }
        field(2518; "Plan Purch. Limit 5"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Purch. Limit 5';
            Description = 'BEDAV ASH 130123: für Aufteilung EK-Limit';
        }
        field(5000; "Free Purchase Limit"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Open To Buy';
            Description = 'Kontrollbeleg';
        }
        field(6000; "Plan Target Sales Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sales Amount';
            Description = 'Kontrollbeleg: Planvorgabe aus Ursprungsplanung (anderer Beleg)';
        }
        field(6001; "Plan Target Sales Am. Net"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sales Am. Net';
            Description = 'Kontrollbeleg: Planvorgabe aus Ursprungsplanung (anderer Beleg)';
        }
        field(6002; "Plan Target Discount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Discount';
            Description = 'Kontrollbeleg: Planvorgabe aus Ursprungsplanung (anderer Beleg)';
        }
        field(6003; "Plan Target Discount Net"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Discount Net';
            Description = 'Kontrollbeleg: Planvorgabe aus Ursprungsplanung (anderer Beleg)';
        }
        field(6004; "Plan Target Sales Init. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sales Init. Inv.';
            Description = 'Kontrollbeleg: Planvorgabe aus Ursprungsplanung (anderer Beleg)';
        }
        field(6005; "Plan Target Sales Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sales Closing Inv.';
            Description = 'Kontrollbeleg: Planvorgabe aus Ursprungsplanung (anderer Beleg)';
        }
        field(6006; "Plan Target G.S.P. Reduction"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target G.S.P. Reduction';
            Description = 'Kontrollbeleg: Planvorgabe aus Ursprungsplanung (anderer Beleg)';
        }
        field(6007; "Plan Target Sal. Am. Purch."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sal. Am. Purch.';
            Description = 'Kontrollbeleg: Planvorgabe aus Ursprungsplanung (anderer Beleg)';
        }
        field(6010; "Plan Target Qty. Sale"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Qty. Turnover';
            Description = 'Kontrollbeleg: Planvorgabe aus Ursprungsplanung (anderer Beleg)';
        }
        field(6011; "Plan Target Qty. Init. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Qty. Init. Inv.';
            Description = 'Kontrollbeleg: Planvorgabe aus Ursprungsplanung (anderer Beleg)';
        }
        field(6012; "Plan Target Qty. Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Qty. Closing Inv.';
            Description = 'Kontrollbeleg: Planvorgabe aus Ursprungsplanung (anderer Beleg)';
        }
        field(6013; "Plan Target Qty. Purchase"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Qty. Purchase';
            Description = 'Kontrollbeleg: Planvorgabe aus Ursprungsplanung (anderer Beleg)';
        }
        field(6020; "Plan Target Cost of Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Cost of Sales';
            Description = 'Kontrollbeleg: Planvorgabe aus Ursprungsplanung (anderer Beleg)';
        }
        field(6021; "Plan Target Cost Init. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Cost Init. Inv.';
            Description = 'Kontrollbeleg: Planvorgabe aus Ursprungsplanung (anderer Beleg)';
        }
        field(6022; "Plan Target Cost Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Cost Closing Inv.';
            Description = 'Kontrollbeleg: Planvorgabe aus Ursprungsplanung (anderer Beleg)';
        }
        field(6023; "Plan Target Cost Am. Purch."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Cost Val. Purch.';
            Description = 'Kontrollbeleg: Planvorgabe aus Ursprungsplanung (anderer Beleg)';
        }
        field(6024; "Plan Target Purch. Limit 1"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Purch. Limit 1';
            Description = 'Kontrollbeleg: Planvorgabe aus Ursprungsplanung (anderer Beleg)';
        }
        field(6025; "Plan Target Purch. Limit 2"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Purch. Limit 2';
            Description = 'Kontrollbeleg: Planvorgabe aus Ursprungsplanung (anderer Beleg)';
        }
        field(6026; "Plan Target Purch. Limit 3"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Purch. Limit 3';
            Description = 'Kontrollbeleg: Planvorgabe aus Ursprungsplanung (anderer Beleg)';
        }
        field(6027; "Plan Target Purch. Limit 4"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Purch. Limit 4';
            Description = 'Kontrollbeleg: Planvorgabe aus Ursprungsplanung (anderer Beleg)';
        }
        field(6028; "Plan Target Purch. Limit 5"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Purch. Limit 5';
            Description = 'Kontrollbeleg: Planvorgabe aus Ursprungsplanung (anderer Beleg)';
        }
        field(10000; "Proj. Sales Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Proj. Sales Closing Inv.';
            Description = 'Kontrollbeleg: Hochrechnung';
        }
        field(10001; "Proj. Cost Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Proj. Cost Closing Inv.';
            Description = 'Kontrollbeleg: Hochrechnung';
        }
        field(10002; "Proj. Qty. Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Proj. Qty. Closing Inv.';
            Description = 'Kontrollbeleg: Hochrechnung';
        }
        field(10003; "Proj. Sales Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Proj. Sales Amount';
            Description = 'Kontrollbeleg: Hochrechnung';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
        key(Key2; "Planning Document No.", "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date, "Time-Stamp")
        {
            MaintainSIFTIndex = false;
        }
        key(Key3; "Planning Document No.", "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date)
        {
            SQLIndex = "Planning Document No.", "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date;
            SumIndexFields = "Plan Sales Amount", "Plan Sal. Am. Discount", "Plan Sales Init. Inv.", "Plan Gross Sales Pr. Reduction", "Plan Sales Am. Purchase", "Plan Qty. Sale";
        }
        key(Key4; "Planning Document No.", "Index 2", "Index 1", "Index 3", "Index 4", "Index 5", "Index 6", Date)
        {
            SQLIndex = "Planning Document No.", "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date;
            SumIndexFields = "Plan Qty. Init. Inv.", "Plan Qty. Purchase", "Plan Cost of Sales", "Plan Cost Init. Inv.", "Plan Cost Am. Purchase", "Proj. Sales Closing Inv.", "Proj. Cost Closing Inv.", "Proj. Qty. Closing Inv.", "Proj. Sales Amount";
        }
        key(Key5; "Planning Document No.", "Time-Stamp")
        {
            MaintainSIFTIndex = false;
        }
        key(Key6; "Planning Document No.", Date, "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6")
        {
            SumIndexFields = "Plan Target Cost Am. Purch.", "Plan Target Cost of Sales", "Plan Target Cost Closing Inv.", "Free Purchase Limit", "Plan Cost Closing Inv.", "Plan Target Sal. Am. Purch.";
        }
        key(Key7; "Planning Document No.", "Index 1", Date, "Index 2", "Index 3", "Index 4", "Index 5", "Index 6")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "Plan Target Sales Amount", "Plan Target Sales Am. Net", "Plan Target Discount", "Plan Target Discount Net", "Plan Target G.S.P. Reduction", "Plan Target Qty. Purchase", "Plan Target Qty. Sale", "Plan Target Cost Init. Inv.";
        }
        key(Key8; "Planning Document No.", "Index 2", Date, "Index 1", "Index 3", "Index 4", "Index 5", "Index 6")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "Plan Target Sales Init. Inv.", "Plan Target Qty. Init. Inv.", "Plan Sales Closing Inv.", "Plan Qty. Closing Inv.";
        }
        key(Key9; "Planning Document No.", "Fixed", "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date)
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "Plan Sales Amount", "Plan Sales Init. Inv.", "Plan Sales Am. Purchase", "Plan Qty. Sale", "Plan Qty. Init. Inv.", "Plan Qty. Purchase";
        }
        key(Key10; "Planning Document No.", "Index 1", "Fixed", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date)
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "Plan Sal. Am. Discount", "Plan Gross Sales Pr. Reduction", "Plan Cost Am. Purchase", "Plan Cost Init. Inv.", "Plan Cost of Sales";
        }
        key(Key11; "Planning Document No.", "Fixed", "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date, "Time-Stamp")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "Plan Purch. Limit 1", "Plan Purch. Limit 2", "Plan Purch. Limit 3", "Plan Purch. Limit 4", "Plan Purch. Limit 5";
        }
        key(Key12; "Planning Document No.", "Line Type", Date)
        {
            MaintainSIFTIndex = false;
        }
        key(Key13; "Planning Document No.")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }
}

