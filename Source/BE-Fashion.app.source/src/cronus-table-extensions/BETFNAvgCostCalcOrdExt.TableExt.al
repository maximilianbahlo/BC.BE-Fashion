/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407843 "BET FN Avg Cost Calc Ord Ext" extends "Average Cost Calc. Overview"
{
    // Fashion FL 16.03.16 CostTracing Felder

    fields
    {
        field(5079200; "BET FN Traced Cost Amount Expd"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Traced Cost Amount (Expected)';
            Description = 'FN CostTracing';
        }
        field(5079201; "BET FN Traced Cost Amount Actl"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Traced Cost Amount (Actual)';
            Description = 'FN CostTracing';
        }
        field(5079202; "BET FN Traced Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Traced Quantity';
            DecimalPlaces = 0 : 5;
            Description = 'FN CostTracing';
        }
        field(5079203; "BET FN Traced Ind Cst Amt Expd"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Traced Ind. Cost Amt. (Exp.)';
            Description = 'FN CostTracing';
        }
        field(5079204; "BET FN Traced Ind Cst Amt Actl"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Traced Ind. Cost Amt. (Act.)';
            Description = 'FN CostTracing';
        }
    }
}
