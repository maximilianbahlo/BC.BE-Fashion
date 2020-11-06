/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232693 "Res. Journal Line Ext" extends "Res. Journal Line"
{
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna CLI 08.10.2018 #1200 Feld 5079201 Total Price Gross: Korrektur Ermittlung Steuer

    fields
    {
        field(5079200; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            Description = 'FN';
            TableRelation = Location;
        }
        field(5079201; "Total Price Gross"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Price Gross';
            Description = 'FN';

            trigger OnValidate()
            var
                VATPostingSetup_LT: Record "VAT Posting Setup";
                Res_LT: Record Resource;
            begin
                TestField(Quantity);
                GetGLSetup_BETFN();
                "Unit Price Gross" := Round("Total Price Gross" / Quantity, GLSetup_GT."Unit-Amount Rounding Precision");

                Res_LT.Get("Resource No.");
                // beterna CLI 08.10.18 ...
                // statt:  VATPostingSetup_LT.Get(Res."VAT Bus. Posting Gr. (Price)",Res."VAT Prod. Posting Group");
                TestField("VAT Bus. Posting Gr. (Price)");
                VATPostingSetup_LT.Get("VAT Bus. Posting Gr. (Price)", Res_LT."VAT Prod. Posting Group");
                // ... beterna CLI 08.10.18
                "Unit Price" := Round("Unit Price Gross" / (1 + VATPostingSetup_LT."VAT %" / 100), GLSetup_GT."Unit-Amount Rounding Precision");
                "Total Price" := Round("Total Price Gross" / (1 + VATPostingSetup_LT."VAT %" / 100), GLSetup_GT."Unit-Amount Rounding Precision");
            end;
        }
        field(5079202; "VAT Bus. Posting Gr. (Price)"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Bus. Posting Gr. (Price)';
            Description = 'FN, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "VAT Business Posting Group";
        }
        field(5079203; "Salespers./Purch. Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Salespers./Purch. Code';
            Description = 'FN, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";

            trigger OnValidate()
            begin
                CreateDim(
                  Database::"Salesperson/Purchaser", "Salespers./Purch. Code",
                  Database::Resource, "Resource No.",
                  Database::"Resource Group", "Resource Group No.");
            end;
        }
        field(5079335; "Sale Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Time';
            Description = 'FN';
        }
        field(5079336; "Cash Register No."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cash Register No.';
            Description = 'FN';
        }
        field(5079371; "Mistake Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Code';
            Description = 'FN';
        }
        field(5079372; "Unit Price Gross"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Unit Price Gross';
            Description = 'FN';

            trigger OnValidate()
            var
                VATPostingSetup_LT: Record "VAT Posting Setup";
                Res_LT: Record Resource;
            begin
                GetGLSetup_BETFN();
                Res_LT.Get("Resource No.");
                VATPostingSetup_LT.Get(Res_LT."VAT Bus. Posting Gr. (Price)", Res_LT."VAT Prod. Posting Group");
                "Unit Price" := Round("Unit Price Gross" / (1 + VATPostingSetup_LT."VAT %" / 100), GLSetup_GT."Unit-Amount Rounding Precision");
                Validate("Unit Price");
            end;
        }
    }

    var
        GLSetup_GT: Record "General Ledger Setup";
        GLSetupRead_G: Boolean;

    local procedure GetGLSetup_BETFN()
    begin
        if not GLSetupRead_G then
            GLSetup_GT.Get();
        GLSetupRead_G := true;
    end;
}
