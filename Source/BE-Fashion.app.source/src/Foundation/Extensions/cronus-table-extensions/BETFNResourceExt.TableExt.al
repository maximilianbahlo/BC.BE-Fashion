/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232696 "BET FN Resource Ext" extends Resource
{
    // Fashion [edi]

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
                GLSetup_LT: Record "General Ledger Setup";
                VATPostingSetup_LT: Record "VAT Posting Setup";
            begin
                GLSetup_LT.Get();
                VATPostingSetup_LT.Get("BET FN VAT Bus Posting Gr Pr", "VAT Prod. Posting Group");
                "Unit Price" := Round("BET FN Unit Price Gross" / (1 + VATPostingSetup_LT."VAT %" / 100), GLSetup_LT."Unit-Amount Rounding Precision");
                Validate("Price/Profit Calculation");
            end;
        }
        #region [edi]
        field(5079202; "BET FN EDI Charge Sign Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Charge Sign Code';
            TableRelation = "BET FN EDI Charge Sign";
            ToolTip = 'Specifies the EDI Charge Sign Code.';
        }
        #endregion [edi]
    }
}
