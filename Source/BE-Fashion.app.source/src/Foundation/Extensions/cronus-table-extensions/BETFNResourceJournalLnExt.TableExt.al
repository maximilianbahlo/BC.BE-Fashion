/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232693 "BET FN Resource Journal Ln Ext" extends "Res. Journal Line"
{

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
                Res_LT: Record Resource;
                VATPostingSetup_LT: Record "VAT Posting Setup";
            begin
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension                
                TestField(Quantity);
                GetGLSetup_BETFN();
                "BET FN Unit Price Gross" := Round("BET FN Total Price Gross" / Quantity, GLSetup_GT."Unit-Amount Rounding Precision");

                Res_LT.Get("Resource No.");
                // statt:  VATPostingSetup_LT.Get(Res."VAT Bus. Posting Gr. (Price)",Res."VAT Prod. Posting Group");
                TestField("BET FN VAT Bus Posting Gr Pr");
                VATPostingSetup_LT.Get("BET FN VAT Bus Posting Gr Pr", Res_LT."VAT Prod. Posting Group");
                "Unit Price" := Round("BET FN Unit Price Gross" / (1 + VATPostingSetup_LT."VAT %" / 100), GLSetup_GT."Unit-Amount Rounding Precision");
                "Total Price" := Round("BET FN Total Price Gross" / (1 + VATPostingSetup_LT."VAT %" / 100), GLSetup_GT."Unit-Amount Rounding Precision");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension                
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
                Res_LT: Record Resource;
                VATPostingSetup_LT: Record "VAT Posting Setup";
            begin
                GetGLSetup_BETFN();
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                Res_LT.Get("Resource No.");
                VATPostingSetup_LT.Get(Res_LT."BET FN VAT Bus Posting Gr Pr", Res_LT."VAT Prod. Posting Group");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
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
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
            GLSetup_GT.Get();
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
        GLSetupRead_G := true;
    end;
}
