/// <summary>
/// [intercompany]
/// Modules: 
/// </summary>
tableextension 5079203 "BET FN IC Inbox Transac Ext" extends "IC Inbox Transaction"
{
    // Fashion Keys:  Document No.,Document Type,IC Partner Code  => IC
    //                Whse. Receipt No.  => IC
    // [intercompany]
    // 
    // BEDAV HW 27.10.15 ID(343) Anp. FN Felder Editable = No 5232600..5232602, 5232606

    fields
    {
        field(5232600; "BET FN Has Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Error';
            Editable = false;
            ToolTip = 'Specifies if the IC Inbox Transaction has an Error.';
        }
        field(5232601; "BET FN Error Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Error Date';
            Editable = false;
            ToolTip = 'Specifies the Error Date.';
        }
        field(5232602; "BET FN Error Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Error Time';
            Editable = false;
            ToolTip = 'Specifies the Error Time.';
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
        field(5232606; "BET FN Park"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Park';
            Editable = false;
            ToolTip = 'Specifies if the IC Inbox Transaction is suspended.';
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
            ToolTip = 'Specifies that the transaction should only reopen the sales document.';
        }
        field(5232609; "BET FN Delete S. Return O. No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Delete Sales Return Order No.';
        }
    }

    keys
    {
        key("BET FN Key3"; "Document No.", "Document Type", "IC Partner Code")
        {
        }
        key("BET FN Key4"; "BET FN Warehouse Receipt No")
        {
        }
    }
}
