/// <summary>
/// [cronus-table-extensions]
/// Modules: [edi]
/// </summary>
tableextension 5232696 "BET FN Resource Ext" extends Resource
{
    fields
    {
        field(5079200; "BET FN VAT Bus Posting Gr Pr"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Bus. Posting Gr. (Price)';
            TableRelation = "VAT Business Posting Group";

            trigger OnValidate()
            begin
                Validate("Price/Profit Calculation");
            end;
        }
        field(5079201; "BET FN Unit Price Gross"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Unit Price Gross';

            trigger OnValidate()
            var
                BETFNResourceFunctions: Codeunit "BET FN Resource Functions";
            begin
                BETFNResourceFunctions.CalculateUnitPriceGross_FN(Rec);
            end;
        }
    }
}
