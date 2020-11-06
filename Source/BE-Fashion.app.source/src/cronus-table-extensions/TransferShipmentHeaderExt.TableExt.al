/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232577 "Transfer Shipment Header Ext" extends "Transfer Shipment Header"
{
    // Fashion BC (neue Felder 5407541..5407543)
    // Fashion WHS
    // 
    // BEDAV CZ 22.04.15 Geschäftsbuchungsgruppe
    // BEDAV SF 30.05.16 Source Felder auf Köpfe
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna KWE 09.12.2019 OnDelete um IsTransShipDeletionAllowed erweitert

    fields
    {
        field(5232651; "Creation From User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created From User';
            Description = 'FN WHS, USC Code20 => Code50';
        }
        field(5232652; "Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
            Description = 'FN WHS';
        }
        field(5232653; "Creation Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Time';
            Description = 'FN WHS';
        }
        field(5232663; "Transfer-from Zone Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-from Zone Code';
            Description = 'FN WHS';
            TableRelation = Zone.Code WHERE("Location Code" = FIELD("Transfer-from Code"));
        }
        field(5232664; "Transfer-to Zone Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-to Zone Code';
            Description = 'FN WHS';
            TableRelation = Zone.Code WHERE("Location Code" = FIELD("Transfer-to Code"));
        }
        field(5232667; "Gen. Bus. Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Gen. Bus. Posting Group';
            Description = 'FN BEDAV CZ 22.04.15, beterna USC 13.03.2018 Code10 => Code20';
        }
        field(5407541; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'FN BE.Commerce';
            Editable = false;
        }
        field(5407542; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Description = 'FN BE.Commerce';
            Editable = false;
        }
        field(5407543; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Description = 'FN BE.Commerce';
            Editable = false;
        }
    }

    trigger OnBeforeDelete()
    var
        PostTransDelete: Codeunit "PostTrans-Delete";
    begin
        PostTransDelete.IsTransShipDeletionAllowed("Posting Date");
    end;
}
