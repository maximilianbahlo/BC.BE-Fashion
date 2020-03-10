tableextension 5232560 "Sales Comment Line Ext" extends "Sales Comment Line"
{
    // Fashion Key:
    // key(Key2; "No.", "Document Line No.", "Line No.", "Document Type")
    // {
    //     MaintainSIFTIndex = false;
    // }

    // Fashion Keys:  No.,Document Line No.,Line No.,Document Type
    // beterna KWE 05.08.2019 - unbenutzte Fkt. "ShowSalesComment_FN" gelöscht
    //                        - Fkt. "CopyDiffDocsCommentLines_FN", "CopyExtCommentLines_FN" in COD5138708 ausgelagert
    // beterna KWE 08.08.2019 - OnInsert() in COD5407676 ausgelagert

    fields
    {
        field(5079200; "Source Document Type"; Option)
        {
            Caption = 'Source Document Type';
            Description = 'FN';
            Editable = false;
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,Shipment,Posted Invoice,Posted Credit Memo,Posted Return Receipt';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",Shipment,"Posted Invoice","Posted Credit Memo","Posted Return Receipt";
        }
        field(5079201; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Description = 'FN';
            Editable = false;
        }
        field(5079202; "Order Confirmation"; Boolean)
        {
            Caption = 'Order Confirmation';
            Description = 'FN';
        }
        field(5079203; "Delivery Note"; Boolean)
        {
            Caption = 'Delivery Note';
            Description = 'FN';
        }
        field(5079204; Invoice; Boolean)
        {
            Caption = 'Invoice';
            Description = 'FN';
        }
        field(5079205; "Credit Memo"; Boolean)
        {
            Caption = 'Credit Memo';
            Description = 'FN';
        }
        field(5079206; "Picking Document"; Boolean)
        {
            Caption = 'Picking Document';
            Description = 'FN';
        }
    }
}
