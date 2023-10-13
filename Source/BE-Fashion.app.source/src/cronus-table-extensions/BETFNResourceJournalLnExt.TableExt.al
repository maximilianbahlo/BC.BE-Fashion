/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232693 "BET FN Resource Journal Ln Ext" extends "Res. Journal Line"
{
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna CLI 08.10.2018 #1200 Feld 5079201 Total Price Gross: Korrektur Ermittlung Steuer

    fields
    {
        field(5079200; "BET FN Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(5079201; "BET FN Total Price Gross"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Price Gross';

            trigger OnValidate()
            var
                VATPostingSetup_LT: Record "VAT Posting Setup";
                Res_LT: Record Resource;
            begin
                TestField(Quantity);
                GetGLSetup_BETFN();
                "BET FN Unit Price Gross" := Round("BET FN Total Price Gross" / Quantity, GLSetup_GT."Unit-Amount Rounding Precision");

                Res_LT.Get("Resource No.");
                // beterna CLI 08.10.18 ...
                // statt:  VATPostingSetup_LT.Get(Res."VAT Bus. Posting Gr. (Price)",Res."VAT Prod. Posting Group");
                TestField("BET FN VAT Bus Posting Gr Pr");
                VATPostingSetup_LT.Get("BET FN VAT Bus Posting Gr Pr", Res_LT."VAT Prod. Posting Group");
                // ... beterna CLI 08.10.18
                "Unit Price" := Round("BET FN Unit Price Gross" / (1 + VATPostingSetup_LT."VAT %" / 100), GLSetup_GT."Unit-Amount Rounding Precision");
                "Total Price" := Round("BET FN Total Price Gross" / (1 + VATPostingSetup_LT."VAT %" / 100), GLSetup_GT."Unit-Amount Rounding Precision");
            end;
        }
        field(5079202; "BET FN VAT Bus Posting Gr Pr"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Bus. Posting Gr. (Price)';
            TableRelation = "VAT Business Posting Group";
        }
        field(5079203; "BET FN Salesperson Purchr Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Salespers./Purch. Code';
            TableRelation = "Salesperson/Purchaser";

            trigger OnValidate()
            var
                DimensionManagement: Codeunit DimensionManagement;
                DimSource: List of [Dictionary of [Integer, Code[20]]];
            begin
                DimensionManagement.AddDimSource(DimSource, Database::"Salesperson/Purchaser", "BET FN Salesperson Purchr Code", true);
                DimensionManagement.AddDimSource(DimSource, Database::Resource, "Resource No.");
                DimensionManagement.AddDimSource(DimSource, Database::"Resource Group", "Resource Group No.");
                CreateDim(DimSource);
            end;
        }
        field(5079335; "BET FN Sale Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Time';
        }
        field(5079336; "BET FN Cash Register No"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cash Register No.';
        }
        field(5079371; "BET FN Mistake Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Code';
        }
        field(5079372; "BET FN Unit Price Gross"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Unit Price Gross';

            trigger OnValidate()
            var
                VATPostingSetup_LT: Record "VAT Posting Setup";
                Res_LT: Record Resource;
            begin
                GetGLSetup_BETFN();
                Res_LT.Get("Resource No.");
                VATPostingSetup_LT.Get(Res_LT."BET FN VAT Bus Posting Gr Pr", Res_LT."VAT Prod. Posting Group");
                "Unit Price" := Round("BET FN Unit Price Gross" / (1 + VATPostingSetup_LT."VAT %" / 100), GLSetup_GT."Unit-Amount Rounding Precision");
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
