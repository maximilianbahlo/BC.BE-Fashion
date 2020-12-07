/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232560 "BET FN Sales Comment Line Ext" extends "Sales Comment Line"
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
        field(5079200; "BET FN Source Document Type"; Enum "Sales Comment Document Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document Type';
            Description = 'FN';
            Editable = false;
        }
        field(5079201; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Description = 'FN';
            Editable = false;
        }
        field(5079202; "BET FN Order Confirmation"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Confirmation';
            Description = 'FN';
        }
        field(5079203; "BET FN Delivery Note"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Note';
            Description = 'FN';
        }
        field(5079204; "BET FN Invoice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice';
            Description = 'FN';
        }
        field(5079205; "BET FN Credit Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Credit Memo';
            Description = 'FN';
        }
        field(5079206; "BET FN Picking Document"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Picking Document';
            Description = 'FN';
        }
    }
}
