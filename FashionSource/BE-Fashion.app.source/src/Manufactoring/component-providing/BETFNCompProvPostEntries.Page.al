page 5232586 "BET FN Comp Prov Post Entries"
{
    AccessByPermission = tabledata "BET FN Component Providing Hdr" = r;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Component Providing Posting Entries';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Comp Prov Post Entry";
    SourceTableView = sorting("Entry No.") order(descending);
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                }
                field("Source Type"; Rec."Source Type")
                {
                }
                field(EntryAssignment; EntryAssignmentTxt_G)
                {
                    Caption = 'Entry Assignment';
                    ToolTip = 'Specifies whether the posting entry belongs to a purchase component line/detail line or only to the component providing line as residual transfer quantity.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                }
                field("Component Prov. Document No."; Rec."Component Prov. Document No.")
                {
                }
                field("Component Prov. Doc. Line No."; Rec."Component Prov. Doc. Line No.")
                {
                }
                field("Detail Line No."; Rec."Detail Line No.")
                {
                }
                field("Purchase Document Type"; Rec."Purchase Document Type")
                {
                    Visible = false;
                }
                field(PurchaseDocumentType; PurchaseDocumentTypeTxt_G)
                {
                    Caption = 'Purchase Document Type';
                    ToolTip = 'Specifies the related purchase document type. The field stays empty when the posting entry has no purchase document reference.';
                }
                field("Purchase Document No."; Rec."Purchase Document No.")
                {
                }
                field("Purchase Document Line No."; Rec."Purchase Document Line No.")
                {
                }
                field("Purchase Component Line No."; Rec."Purchase Component Line No.")
                {
                }
                field("Transfer Order No."; Rec."Transfer Order No.")
                {
                }
                field("Transfer Shipment No."; Rec."Transfer Shipment No.")
                {
                }
                field("Warehouse Shipment No."; Rec."Warehouse Shipment No.")
                {
                }
                field("Posted Warehouse Shipment No."; Rec."Posted Warehouse Shipment No.")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                }
                field("Colour Code"; Rec."Colour Code")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                }
                field("Lot No."; Rec."Lot No.")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Quantity (Base)"; Rec."Quantity (Base)")
                {
                    Visible = false;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        EntryAssignmentTxt_G := GetEntryAssignmentText();

        if Rec."Purchase Document No." = '' then
            Clear(PurchaseDocumentTypeTxt_G)
        else
            PurchaseDocumentTypeTxt_G := Format(Rec."Purchase Document Type");
    end;

    var
        EntryAssignmentTxt_G: Text[100];
        PurchaseDocumentTypeTxt_G: Text[50];

    local procedure GetEntryAssignmentText(): Text[100]
    begin
        if (Rec."Source Type" = Rec."Source Type"::"Transfer Shipment") and
           (Rec."Detail Line No." = 0) and
           (Rec."Purchase Document No." = '')
        then
            exit('Component Providing Line (Residual Transfer Quantity)');

        if Rec."Detail Line No." <> 0 then
            exit('Purchase Component Detail Line');

        if Rec."Purchase Component Line No." <> 0 then
            exit('Purchase Component Line');

        exit('Component Providing Line');
    end;
}