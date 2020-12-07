/// <summary>
/// [intercompany]
/// Modules: 
/// </summary>
tableextension 5079203 "BET FN IC Inbox Transac Ext" extends "IC Inbox Transaction"
{
    // Fashion Keys:  Document No.,Document Type,IC Partner Code  => IC
    //                Whse. Receipt No.  => IC
    // Fashion IC
    // 
    // BEDAV HW 27.10.15 ID(343) Anp. FN Felder Editable = No 5232600..5232602, 5232606

    // alte FN Keys

    // key(Key3; "Document No.", "Document Type", "IC Partner Code")
    // {
    // }
    // key(Key4; "Whse. Receipt No.")
    // {
    // }

    fields
    {
        field(5232600; "BET FN Has Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Error';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232601; "BET FN Error Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Error Date';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232602; "BET FN Error Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Error Time';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232603; "BET FN Warehouse Receipt No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Receipt No.';
            Description = 'FN IC';
            TableRelation = "Warehouse Receipt Header";
        }
        field(5232604; "BET FN Delete Sales Order No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Delete Sales Order No.';
            Description = 'FN IC';
        }
        field(5232605; "BET FN Undo Return Shipment No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Undo Return Shipment No.';
            Description = 'FN IC';
        }
        field(5232606; "BET FN Park"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Park';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232607; "BET FN Delete Purchase Ord No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Delete Purch. Order No.';
            Description = 'FN IC';
        }
    }
}
