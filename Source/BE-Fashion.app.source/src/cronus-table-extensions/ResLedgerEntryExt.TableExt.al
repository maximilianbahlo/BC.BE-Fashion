/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232694 "Res. Ledger Entry Ext" extends "Res. Ledger Entry"
{
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018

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
        }
        field(5079202; "Salespers./Purch. Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Salespers./Purch. Code';
            Description = 'FN, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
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
    }
}
