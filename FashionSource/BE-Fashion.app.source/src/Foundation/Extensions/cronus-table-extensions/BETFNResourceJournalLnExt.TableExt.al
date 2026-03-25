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
                BETFNResourceJnlLnFuncs: Codeunit "BET FN Resource Jnl Ln Funcs";
            begin
                BETFNResourceJnlLnFuncs.CalculateTotalPriceGross_FN(Rec, GLSetupRead_G, GLSetup_GT);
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
                BETFNResourceJnlLnFuncs: Codeunit "BET FN Resource Jnl Ln Funcs";
            begin
                BETFNResourceJnlLnFuncs.CalculateNetUnitPriceGross_FN(Rec, GLSetupRead_G, GLSetup_GT);
            end;
        }
    }

    var
        GLSetup_GT: Record "General Ledger Setup";
        GLSetupRead_G: Boolean;
}
