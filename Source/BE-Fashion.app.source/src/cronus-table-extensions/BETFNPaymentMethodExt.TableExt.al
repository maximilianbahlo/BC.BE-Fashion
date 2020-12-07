/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407867 "BET FN Payment Method Ext" extends "Payment Method"
{
    // Fashion SAL,WHS
    // 
    // BEDAV THK 10.02.16 - Verwendung prüfen vor dem Löschen
    // BEDAV FL 01.04.16 - Feld 5079201 "COD Bank Account"   --> Verwendung im Modul SAL --> Druck Paketetlabel mit Nachnahme
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna KWE 14.08.2019 - OnDelete() in COD5407648 ausgelagert

    fields
    {
        field(5079200; "BET FN Is COD"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'COD';
            Description = 'FN WHS';

            trigger OnValidate()
            begin
                if not "BET FN Is COD" then
                    "BET FN COD Bank Account" := '';
            end;
        }
        field(5079201; "BET FN COD Bank Account"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'COD Bank Account';
            Description = 'FN SAL, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Bank Account"."No.";

            trigger OnValidate()
            begin
                if "BET FN COD Bank Account" <> '' then
                    "BET FN Is COD" := true;
            end;
        }
    }
}
