/// <summary>
/// [calculation]
/// Modules: 
/// </summary>
table 5079391 "BET FN Calculation Regulation"
{
    Caption = 'Calculation Regulation';
    DataClassification = CustomerContent;
    ObsoleteState = Removed;
    ObsoleteReason = '#27509 Removed - will be removed in future updates';
    ObsoleteTag = '22.5';

    fields
    {
        field(1; "Calculation Code"; Code[10])
        {
            Caption = 'Calculation Code';
            ToolTip = 'Specifies the Calculation Code.';
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
            ToolTip = 'Specifies the Currency Code.';
        }
        field(4; "Creating Date"; Date)
        {
            Caption = 'Creating Date';
            ToolTip = 'Specifies the Creating Date.';
        }
        field(5; "Currency Exchange Rate"; Decimal)
        {
            Caption = 'Currency Exchange Rate';
            ToolTip = 'Specifies the Currency Exchange Rate.';
        }
        field(6; "Calculation Type"; Option)
        {
            Caption = 'Calculation Type';
            OptionCaption = 'Compl. Purchase,Purchase Work and Material,Purchase Work';
            OptionMembers = "Compl. Purchase","Purchase Work and Material","Purchase Work";
            ToolTip = 'Specifies the Calculation Type.';
        }
        field(100; "Cost of Material"; Decimal)
        {
            Caption = 'Cost of Material';
        }
        field(101; "Cost of Work per Minute"; Decimal)
        {
            Caption = 'Cost of Work per minute';
        }
        field(102; "Run Time (min)"; Decimal)
        {
            Caption = 'Run Time (min)';
        }
        field(110; "Cost of Work"; Decimal)
        {
            Caption = 'Cost of Work';
        }
        field(610; "Trader %"; Decimal)
        {
            Caption = 'Trader %';
            ToolTip = 'Specifies the Trader %.';
        }
        field(620; "Insurance %"; Decimal)
        {
            Caption = 'Insurance %';
            ToolTip = 'Specifies the Insurance %.';
        }
        field(630; "Foreign Transport %"; Decimal)
        {
            Caption = 'Foreign Transport %';
            ToolTip = 'Specifies the Foreign Transport %.';
        }
        field(640; "Duty %"; Decimal)
        {
            Caption = 'Duty %';
            ToolTip = 'Specifies the Duty %.';
        }
        field(650; "Quota (LCY)"; Decimal)
        {
            Caption = 'Quota (LCY)';
            ToolTip = 'Specifies the Quota (LCY).';
        }
        field(660; "National Transport %"; Decimal)
        {
            Caption = 'National Transport %';
            ToolTip = 'Specifies the National Transport %.';
        }
        field(670; "Finishing (LCY)"; Decimal)
        {
            Caption = 'Finishing (LCY)';
            ToolTip = 'Specifies the Finishing (LCY).';
        }
        field(680; "Other Costs %"; Decimal)
        {
            Caption = 'Other Costs %';
            ToolTip = 'Specifies the Other Costs %.';
        }
        field(681; "Other Costs Description"; Text[50])
        {
            Caption = 'Other Costs Description';
            ToolTip = 'Specifies the Other Costs Description.';
        }
        field(690; "Plan Profit Wholesalel %"; Decimal)
        {
            Caption = 'Plan Profit Wholesalel %';
            ToolTip = 'Specifies the Plan Profit Wholesalel %.';
        }
        field(700; "Plan Surcharge Retail %"; Decimal)
        {
            Caption = 'Plan Surcharge Retail %';
            ToolTip = 'Specifies the Plan Surcharge Retail %.';
        }
        field(710; "Plan Profit Tetail DIS %>"; Decimal)
        {
            Caption = 'Plan Profit Tetail DIS %>';
            ToolTip = 'Specifies the Plan Profit Tetail DIS %>.';
        }
        field(720; "Plan Surcharge Retail DIS %"; Decimal)
        {
            Caption = 'Plan Surcharge Retail DIS %';
            ToolTip = 'Specifies the Plan Surcharge Retail DIS %.';
        }
        field(721; "Control Profit DIS %"; Decimal)
        {
            Caption = 'Control Profit DIS %';
            ToolTip = 'Specifies the Control Profit DIS %.';
        }
        field(730; "Plan Profit DIS FOB %"; Decimal)
        {
            Caption = 'Plan Profit DIS FOB %';
        }
        field(731; "Plan Profit DIS Non EU %"; Decimal)
        {
            Caption = 'Plan Profit DIS Non EU %';
        }
        field(732; "Plan Profit DIS EU %"; Decimal)
        {
            Caption = 'Plan Profit DIS EU %';
        }
        field(740; "Price Group DIS FOB"; Code[10])
        {
            Caption = 'Price Group DIS FOB';
            TableRelation = "Customer Price Group";
        }
        field(741; "Price Group DIS Non EU"; Code[10])
        {
            Caption = 'Price Group DIS Non EU';
            TableRelation = "Customer Price Group";
        }
        field(742; "Price Group DIS EU"; Code[10])
        {
            Caption = 'Price Group DIS EU';
            TableRelation = "Customer Price Group";
        }
    }

    keys
    {
        key(Key1; "Calculation Code")
        {
            Clustered = true;
        }
    }


    procedure CalcCostOfMaterials(ItemNo_P: Code[20]) CostOfMatMW: Decimal
    begin
    end;
}

