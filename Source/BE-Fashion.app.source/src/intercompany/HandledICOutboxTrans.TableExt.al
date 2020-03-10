tableextension 5079206 "Handled IC Outbox Trans. E." extends "Handled IC Outbox Trans."
{
    fields
    {
        field(5232600; "Delete Sales Order No."; Code[20])
        {
            Caption = 'Delete Sales Order No.';
            Description = 'FN IC';
        }
        field(5232601; "Undo Return Shipment No."; Code[20])
        {
            Caption = 'Undo Return Shipment No.';
            Description = 'FN IC';
        }
        field(5232602; Park; Boolean)
        {
            Caption = 'Park';
            Description = 'FN IC';
        }
        field(5232603; "Delete Purch. Order No."; Code[20])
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
