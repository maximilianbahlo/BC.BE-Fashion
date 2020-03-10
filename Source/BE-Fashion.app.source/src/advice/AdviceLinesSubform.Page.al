page 5232558 "Advice Lines Subform"
{
    AutoSplitKey = true;
    Caption = 'Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "Advice Line";

    layout
    {
        area(content)
        {
            repeater(Control5079226)
            {
                ShowCaption = false;
                field("Posted Whse. Receipt No."; "Posted Whse. Receipt No.")
                {
                    Editable = false;
                }
                field("Posted Whse. Receipt Line No."; "Posted Whse. Receipt Line No.")
                {
                    Editable = false;
                }
                field("Expected Receipt Date"; "Expected Receipt Date")
                {
                }
                field("Source No."; "Source No.")
                {
                    Editable = false;
                }
                field("Source Line No."; "Source Line No.")
                {
                    Editable = false;
                }
                field("Order Type (variable)"; "Order Type (variable)")
                {
                    Editable = false;
                }
                field(Comment; Comment)
                {
                    Editable = false;

                    trigger OnValidate()
                    var
                        PurchCommentLineFunctions_LC: Codeunit "Purch. Comment Line Functions";
                    begin
                        PurchCommentLineFunctions_LC.ShowPurchComment_FN(1, "Source No.", "Source Line No.");
                    end;
                }
                field("EAN-Code"; "EAN-Code")
                {
                    Editable = false;
                }
                field("Item No."; "Item No.")
                {
                    Editable = FieldsEditable;
                }
                field("Item No. 2"; "Item No. 2")
                {
                    Editable = FieldsEditable;
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field("Variant Code"; "Variant Code")
                {
                    Editable = FieldsEditable;
                    Visible = false;
                }
                field(Colour; Colour)
                {
                    Editable = FieldsEditable;
                }
                field("Colour Description"; "Colour Description")
                {
                }
                field("Size Run"; "Size Run")
                {
                    Editable = FieldsEditable;
                }
                field(Size; Size)
                {
                    Editable = FieldsEditable;
                }
                field("Location Code"; "Location Code")
                {
                    Editable = false;
                }
                field(Quantity; Quantity)
                {
                    Editable = false;
                }
                field("Qty. to Receive Total"; "Qty. to Receive Total")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Qty.to Receive Part QM"; "Qty.to Receive Part QM")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Quantity Received Total"; "Quantity Received Total")
                {
                    Editable = false;
                }
                field("Qty. Received Part QM"; "Qty. Received Part QM")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Outstanding Quantity"; "Outstanding Quantity")
                {
                    Editable = false;
                }
                field("Quantity (Order)"; "Quantity (Order)")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 5;
                }
                field("Purch. Order Outst. Quantity"; "Purch. Order Outst. Quantity")
                {
                }
                field("Not orderd"; "Not orderd")
                {
                    Editable = false;
                }
                field(Canceled; Canceled)
                {
                    Editable = false;
                }
                field("Canceled Qty."; "Canceled Qty.")
                {
                    Editable = false;
                }
                field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                {
                }
                field("Reason Code"; "Reason Code")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Line)
            {
                Caption = 'Line';
                Description = 'FN';
                Image = "Action";
                action(Dimensions)
                {
                    AccessByPermission = TableData Dimension = R;
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    ShortCutKey = 'Shift+Ctrl+D';

                    trigger OnAction()
                    begin
                        ShowDimensions();
                    end;
                }
                action("Purchase Order List")
                {
                    Caption = 'Purchase Order List';
                    Image = Purchasing;
                    RunObject = Page "Purchase Lines";
                    RunPageLink = "Document Type" = CONST(Order),
                                  "Document No." = FIELD("Source No."),
                                  "Line No." = FIELD("Source Line No.");
                }
                action("Whs. Receipt Lines")
                {
                    Caption = 'Whs. Receipt Lines';
                    Image = ReceiptLines;
                    RunObject = Page "Whse. Receipt Lines";
                    RunPageLink = "Source Type" = CONST(5079407),
                                  "Source No." = FIELD("Document No."),
                                  "Source Line No." = FIELD("Line No.");
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        if "Posted Whse. Receipt No." <> '' then
            FieldsEditable := false
        else
            FieldsEditable := true;
    end;

    trigger OnInit()
    begin
        FieldsEditable := true;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        AdviceHeader_LT: Record "Advice Header";
    begin
        "Not orderd" := true;
        Clear(AdviceHeader_LT);
        if AdviceHeader_LT.Get("Document No.") then
            "Location Code" := AdviceHeader_LT."Location Code";
    end;

    var
        [InDataSet]
        FieldsEditable: Boolean;
}

