/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232577 "BET FN Transfer Shpt Hdr Ext" extends "Transfer Shipment Header"
{
    // neue Felder 5407541..5407543
    // Fashion WHS
    // 
    // BEDAV CZ 22.04.15 Geschäftsbuchungsgruppe
    // BEDAV SF 30.05.16 Source Felder auf Köpfe
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna KWE 09.12.2019 OnDelete um IsTransShipDeletionAllowed erweitert

    fields
    {
        field(5232651; "BET FN Creation From User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created From User';
            ObsoleteState = Pending;
            ObsoleteReason = '#30564 Pending removal - field will be replaced with System field';
            ObsoleteTag = '23.4';
        }
        field(5232652; "BET FN Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
            ObsoleteState = Pending;
            ObsoleteReason = '#30564 Pending removal - field will be replaced with System field';
            ObsoleteTag = '23.4';
        }
        field(5232653; "BET FN Creation Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Time';
            ObsoleteState = Pending;
            ObsoleteReason = '#30564 Pending removal - field will be replaced with System field';
            ObsoleteTag = '23.4';
        }
        field(5232663; "BET FN Transfer From Zone Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-from Zone Code';
            TableRelation = Zone.Code where("Location Code" = field("Transfer-from Code"));
        }
        field(5232664; "BET FN Transfer To Zone Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-to Zone Code';
            TableRelation = Zone.Code where("Location Code" = field("Transfer-to Code"));
        }
        field(5232667; "BET FN General Bus Post Gr"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Gen. Bus. Posting Group';
        }
        field(5407541; "BET FN Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
        }
        field(5079200; "BET FN Source Type2"; Enum "BET FN Trans Order Source Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
            ToolTip = 'Specifies the Source Type.';
        }
        field(5407542; "BET FN Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Editable = false;
        }
        field(5407543; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
            ToolTip = 'Specifies the Source No.';
        }
        field(5079201; "BET FN Scan into Qty. to Ship"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Scan into Qty. to Ship';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteTag = '22.1';
            ObsoleteReason = '#26273 Pending removal - field will be removed in future updates.';
        }
        field(5079204; "BET FN Transfer-from Company"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-from Company Name';
            Editable = false;
            TableRelation = Company.Name;
        }
        field(5079202; "BET FN Transfer-to Company"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-to Company Name';
            Editable = false;
            TableRelation = Company.Name;
        }
        field(5079203; "BET FN Return Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Return Reason Code';
            TableRelation = "Return Reason";
        }
    }

    trigger OnBeforeDelete()
    var
        PostTransDelete: Codeunit "BET FN Post Trans Delete";
    begin
        PostTransDelete.IsTransShipDeletionAllowed("Posting Date");
    end;
}
