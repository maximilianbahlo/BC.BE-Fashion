tableextension 5079205 "Handled IC Inbox Trans. E." extends "Handled IC Inbox Trans."
{
    // Fashion Keys:  Whse. Receipt No.  => IC
    // Fashion IC

    // alte FN Keys:
    // key(Key2; "Whse. Receipt No.")
    // {
    // }

    fields
    {
        field(5232600; "Has Error"; Boolean)
        {
            Caption = 'Error';
            Description = 'FN IC';
        }
        field(5232601; "Error Date"; Date)
        {
            Caption = 'Error Date';
            Description = 'FN IC';
        }
        field(5232602; "Error Time"; Time)
        {
            Caption = 'Error Time';
            Description = 'FN IC';
        }
        field(5232603; "Whse. Receipt No."; Code[20])
        {
            Caption = 'Whse. Receipt No.';
            Description = 'FN IC';
            TableRelation = "Warehouse Receipt Header";
        }
        field(5232604; "Delete Sales Order No."; Code[20])
        {
            Caption = 'Delete Sales Order No.';
            Description = 'FN IC';
        }
        field(5232605; "Undo Return Shipment No."; Code[20])
        {
            Caption = 'Undo Return Shipment No.';
            Description = 'FN IC';
        }
        field(5232607; "Delete Purch. Order No."; Code[20])
        {
            Caption = 'Delete Purch. Order No.';
            Description = 'FN IC';
        }
        field(5232608; "Document Type FN"; Option)
        {
            // analog "Document Type" (Cronus)
            Caption = 'Document Type FN';
            Description = 'FN IC: Posted Shipment/Receipt,Posted Return Shipment/Receipt';
            Editable = false;
            OptionCaption = ' ,Payment,Invoice,Credit Memo,Refund,Order,Return Order,Posted Shipment/Receipt,Posted Return Shipment/Receipt';
            OptionMembers = " ",Payment,Invoice,"Credit Memo",Refund,"Order","Return Order","Posted Shipment/Receipt","Posted Return Shipment/Receipt";
        }
    }

}
