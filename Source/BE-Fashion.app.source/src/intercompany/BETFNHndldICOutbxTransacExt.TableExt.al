/// <summary>
/// [intercompany]
/// Modules: 
/// </summary>
tableextension 5079206 "BET FN HndldICOutbxTransac Ext" extends "Handled IC Outbox Trans."
{
    fields
    {
        field(5232600; "BET FN Delete Sales Order No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Delete Sales Order No.';
            Description = 'FN IC';
        }
        field(5232601; "BET FN Undo Return Shipment No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Undo Return Shipment No.';
            Description = 'FN IC';
        }
        field(5232602; "BET FN Park"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Park';
            Description = 'FN IC';
        }
        field(5232603; "BET FN Delete Purchase Ord No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Delete Purch. Order No.';
            Description = 'FN IC';
        }
    }
}
