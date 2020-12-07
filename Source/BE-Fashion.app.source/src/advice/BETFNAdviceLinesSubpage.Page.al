/// <summary>
/// [advice]
/// Modules: 
/// </summary>
page 5232558 "BET FN Advice Lines Subpage"
{
    AutoSplitKey = true;
    Caption = 'Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Advice Line";

    layout
    {
        area(content)
        {
            repeater(Control5079226)
            {
                ShowCaption = false;
                field("Posted Whse. Receipt No."; "Posted Whse. Receipt No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Whse. Receipt No.';
                    Editable = false;
                }
                field("Posted Whse. Receipt Line No."; "Posted Whse. Receipt Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Whse. Receipt Line No.';
                    Editable = false;
                }
                field("Expected Receipt Date"; "Expected Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date.';
                }
                field("Source No."; "Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                    Editable = false;
                }
                field("Source Line No."; "Source Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Line No.';
                    Editable = false;
                }
                field("Order Type (variable)"; "Order Type (variable)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type (variable).';
                    Editable = false;
                }
                field(Comment; Comment)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Comment.';
                    Editable = false;

                    trigger OnValidate()
                    var
                        PurchCommentLineFunctions_LC: Codeunit "BET FN Purchase Cmt Ln Funcs";
                    begin
                        PurchCommentLineFunctions_LC.ShowPurchComment_FN(1, "Source No.", "Source Line No.");
                    end;
                }
                field("EAN-Code"; "EAN-Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN-Code.';
                    Editable = false;
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = FieldsEditable;
                }
                field("Item No. 2"; "Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                    Editable = FieldsEditable;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Editable = false;
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                    Editable = FieldsEditable;
                    Visible = false;
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = FieldsEditable;
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = FieldsEditable;
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Editable = FieldsEditable;
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Editable = false;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    Editable = false;
                }
                field("Qty. to Receive Total"; "Qty. to Receive Total")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity to Receive Total.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Qty.to Receive Part QM"; "Qty.to Receive Part QM")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity to Receive Part QM.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Quantity Received Total"; "Quantity Received Total")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Received Total.';
                    Editable = false;
                }
                field("Qty. Received Part QM"; "Qty. Received Part QM")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Quantity Received Part QM".';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Outstanding Quantity"; "Outstanding Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity.';
                    Editable = false;
                }
                field("Quantity (Order)"; "Quantity (Order)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity (Order).';
                    BlankZero = true;
                    DecimalPlaces = 0 : 5;
                }
                field("Purch. Order Outst. Quantity"; "Purch. Order Outst. Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Order Outst. Quantity.';
                }
                field("Not orderd"; "Not orderd")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item was not ordered.';
                    Editable = false;
                }
                field(Canceled; Canceled)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the line is canceled.';
                    Editable = false;
                }
                field("Canceled Qty."; "Canceled Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Canceled Qty.';
                    Editable = false;
                }
                field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the General Business Posting Group.';
                }
                field("Reason Code"; "Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reason Code.';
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
                    ApplicationArea = All;
                    AccessByPermission = TableData Dimension = R;
                    Caption = 'Dimensions';
                    Tooltip = 'Dimensions';
                    Image = Dimensions;
                    ShortCutKey = 'Shift+Ctrl+D';

                    trigger OnAction()
                    begin
                        ShowDimensions();
                    end;
                }
                action("Purchase Order List")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Order List';
                    Tooltip = 'Purchase Order List';
                    Image = Purchasing;
                    RunObject = Page "Purchase Lines";
                    RunPageLink = "Document Type" = CONST(Order),
                                  "Document No." = FIELD("Source No."),
                                  "Line No." = FIELD("Source Line No.");
                }
                action("Whs. Receipt Lines")
                {
                    ApplicationArea = All;
                    Caption = 'Whs. Receipt Lines';
                    Tooltip = 'Whs. Receipt Lines';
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
        AdviceHeader_LT: Record "BET FN Advice Header";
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

