/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232694 "BET FN Resource Ledger Ent Ext" extends "Res. Ledger Entry"
{
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018

    fields
    {
        field(5079200; "BET FN Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            Description = 'FN';
            TableRelation = Location;
        }
        field(5079201; "BET FN Total Price Gross"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Price Gross';
            Description = 'FN';
        }
        field(5079202; "BET FN Salesperson Purchr Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Salespers./Purch. Code';
            Description = 'FN, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
        }
        field(5079335; "BET FN Sale Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Time';
            Description = 'FN';
        }
        field(5079336; "BET FN Cash Register No"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cash Register No.';
            Description = 'FN';
        }
    }
}
