/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407843 "Average Cost Calc. O. Ext." extends "Average Cost Calc. Overview"
{
    // Fashion FL 16.03.16 CostTracing Felder

    fields
    {
        field(5079200; "Traced Cost Amount (Expected)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Traced Cost Amount (Expected)';
            Description = 'FN CostTracing';
        }
        field(5079201; "Traced Cost Amount (Actual)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Traced Cost Amount (Actual)';
            Description = 'FN CostTracing';
        }
        field(5079202; "Traced Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Traced Quantity';
            DecimalPlaces = 0 : 5;
            Description = 'FN CostTracing';
        }
        field(5079203; "Traced Ind. Cost Amt. (Exp.)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Traced Ind. Cost Amt. (Exp.)';
            Description = 'FN CostTracing';
        }
        field(5079204; "Traced Ind. Cost Amt. (Act.)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Traced Ind. Cost Amt. (Act.)';
            Description = 'FN CostTracing';
        }
    }
}
