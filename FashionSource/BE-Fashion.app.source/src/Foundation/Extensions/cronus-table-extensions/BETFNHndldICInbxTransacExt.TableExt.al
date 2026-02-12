/// <summary>
/// [intercompany]
/// Modules: 
/// </summary>
tableextension 5079205 "BET FN HndldICInbxTransac Ext" extends "Handled IC Inbox Trans."
{
    // Fashion Keys:  Whse. Receipt No.  => IC
    // [intercompany]

    fields
    {
        field(5232600; "BET FN Has Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Error';
        }
        field(5232601; "BET FN Error Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Error Date';
        }
        field(5232602; "BET FN Error Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Error Time';
        }
        field(5232603; "BET FN Warehouse Receipt No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Receipt No.';
            TableRelation = "Warehouse Receipt Header";
        }
        field(5232604; "BET FN Delete Sales Order No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Delete Sales Order No.';
        }
        field(5232605; "BET FN Undo Return Shipment No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Undo Return Shipment No.';
        }
        field(5232607; "BET FN Delete Purchase Ord No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Delete Purch. Order No.';
        }
        field(5232608; "BET FN ReOpen Sales Document"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Reopen Sales Document';
        }
        field(5232609; "BET FN Delete S. Return O. No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Delete Sales Return Order No.';
        }
    }

    keys
    {
        key("BET FN Key2"; "BET FN Warehouse Receipt No")
        {
        }
    }
}
