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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control5079226)
            {
                ShowCaption = false;
                field("Posted Whse. Receipt No."; Rec."Posted Whse. Receipt No.")
                {
                    ToolTip = 'Specifies the Posted Whse. Receipt No.';
                    Editable = false;
                }
                field("Posted Whse. Receipt Line No."; Rec."Posted Whse. Receipt Line No.")
                {
                    ToolTip = 'Specifies the Posted Whse. Receipt Line No.';
                    Editable = false;
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    ToolTip = 'Specifies the Expected Receipt Date.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ToolTip = 'Specifies the Source No.';
                    Editable = false;
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                    ToolTip = 'Specifies the Source Line No.';
                    Editable = false;
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                    ToolTip = 'Specifies the Order Type (variable).';
                    Editable = false;
                }
                field(Comment; Rec.Comment)
                {
                    ToolTip = 'Specifies the Comment.';
                    Editable = false;

                    trigger OnValidate()
                    var
                        PurchCommentLineFunctions_LC: Codeunit "BET FN Purchase Cmt Ln Funcs";
                    begin
                        PurchCommentLineFunctions_LC.ShowPurchComment_FN(1, Rec."Source No.", Rec."Source Line No.");
                    end;
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    ToolTip = 'Specifies the EAN Code.';
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                    Editable = FieldsEditable;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ToolTip = 'Specifies the Item No. 2.';
                    Editable = FieldsEditable;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Editable = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Item Variant Code.';
                    Editable = FieldsEditable;
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                    Editable = FieldsEditable;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                    Editable = FieldsEditable;
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                    Editable = FieldsEditable;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                    Editable = false;
                }
                field("Qty. to Receive Total"; Rec."Qty. to Receive Total")
                {
                    ToolTip = 'Specifies the Quantity to Receive Total.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Qty.to Receive Part QM"; Rec."Qty.to Receive Part QM")
                {
                    ToolTip = 'Specifies the Quantity to Receive Part QM.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Quantity Received Total"; Rec."Quantity Received Total")
                {
                    ToolTip = 'Specifies the Quantity Received Total.';
                    Editable = false;
                }
                field("Qty. Received Part QM"; Rec."Qty. Received Part QM")
                {
                    ToolTip = 'Specifies the "Quantity Received Part QM".';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ToolTip = 'Specifies the Outstanding Quantity.';
                    Editable = false;
                }
                field("Quantity (Order)"; Rec."Quantity (Order)")
                {
                    ToolTip = 'Specifies the Quantity (Order).';
                    BlankZero = true;
                    DecimalPlaces = 0 : 5;
                }
                field("Purch. Order Outst. Quantity"; Rec."Purch. Order Outst. Quantity")
                {
                    ToolTip = 'Specifies the Purch. Order Outst. Quantity.';
                }
                field("Not orderd"; Rec."Not orderd")
                {
                    ToolTip = 'Specifies if the item was not ordered.';
                    Editable = false;
                }
                field(Canceled; Rec.Canceled)
                {
                    ToolTip = 'Specifies if the line is canceled.';
                    Editable = false;
                }
                field("Canceled Qty."; Rec."Canceled Qty.")
                {
                    ToolTip = 'Specifies the Canceled Qty.';
                    Editable = false;
                }
                field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
                {
                    ToolTip = 'Specifies the General Business Posting Group.';
                }
                field("Reason Code"; Rec."Reason Code")
                {
                    ToolTip = 'Specifies the Reason Code.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Line)
            {
                Caption = 'Line';
                Image = "Action";
                action(Dimensions)
                {
                    AccessByPermission = tabledata Dimension = R;
                    Caption = 'Dimensions';
                    ToolTip = 'Dimensions';
                    Image = Dimensions;
                    ShortcutKey = 'Shift+Ctrl+D';

                    trigger OnAction()
                    begin
                        Rec.ShowDimensions();
                    end;
                }
                action("Purchase Order List")
                {
                    Caption = 'Purchase Orders';
                    ToolTip = 'Purchase Orders';
                    Image = Purchasing;
                    RunObject = page "Purchase Lines";
                    RunPageLink = "Document Type" = const(Order),
                                  "Document No." = field("Source No."),
                                  "Line No." = field("Source Line No.");
                }
                action("Whs. Receipt Lines")
                {
                    Caption = 'Whs. Receipt Lines';
                    ToolTip = 'Whs. Receipt Lines';
                    Image = ReceiptLines;
                    RunObject = page "Whse. Receipt Lines";
                    RunPageLink = "Source Type" = const(5079407),
                                  "Source No." = field("Document No."),
                                  "Source Line No." = field("Line No.");
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        if Rec."Posted Whse. Receipt No." <> '' then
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
        Rec."Not orderd" := true;
        Clear(AdviceHeader_LT);
        if AdviceHeader_LT.Get(Rec."Document No.") then
            Rec."Location Code" := AdviceHeader_LT."Location Code";
    end;

    var
        FieldsEditable: Boolean;
}

