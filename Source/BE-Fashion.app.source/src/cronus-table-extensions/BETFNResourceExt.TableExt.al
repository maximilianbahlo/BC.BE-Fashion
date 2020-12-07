/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232696 "BET FN Resource Ext" extends Resource
{
    // Fashion EDI
    // BEDAV BL 09.05.2016 : neues Feld "EDI Charge Sign Code" - Steuerung Zu/Abschlagskennzeichen in EDI INVOIC
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018

    fields
    {
        field(5079200; "BET FN VAT Bus Posting Gr Pr"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Bus. Posting Gr. (Price)';
            Description = 'FN, beterna USC 13.03.2018 Code10 => Code20';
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
            Description = 'FN';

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
        field(5079202; "BET FN EDI Charge Sign Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Charge Sign Code';
            Description = 'BEDAV BL FN 09.05.2016';
            TableRelation = "BET FN EDI Charge Sign";
        }
    }
}
