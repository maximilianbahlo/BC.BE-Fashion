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
    Extensible = true;
    Permissions = tabledata "BET FN Advice Header" = r;

    layout
    {
        area(Content)
        {
            repeater(Control5079226)
            {
                ShowCaption = false;
                field("Posted Whse. Receipt No."; Rec."Posted Whse. Receipt No.")
                {
                    Editable = false;
                }
                field("Posted Whse. Receipt Line No."; Rec."Posted Whse. Receipt Line No.")
                {
                    Editable = false;
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                }
                field("Source No."; Rec."Source No.")
                {
                    Editable = false;
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                    Editable = false;
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                    Editable = false;
                }
                field(Comment; Rec.Comment)
                {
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
                    Editable = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38558: replaced by "GTIN Code", switch to the new field immediately.';
                    ObsoleteTag = '26.3';
                    Visible = false;
                }
                field("GTIN Code"; Rec."GTIN Code")
                {
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    Editable = FieldsEditable;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    Editable = FieldsEditable;
                }
                field(Description; Rec.Description)
                {
                    Editable = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Editable = FieldsEditable;
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    Editable = FieldsEditable;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                    Editable = FieldsEditable;
                }
                field(Size; Rec.Size)
                {
                    Editable = FieldsEditable;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    Editable = false;
                }
                field("Qty. to Receive Total"; Rec."Qty. to Receive Total")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Qty.to Receive Part QM"; Rec."Qty.to Receive Part QM")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Quantity Received Total"; Rec."Quantity Received Total")
                {
                    Editable = false;
                }
                field("Qty. Received Part QM"; Rec."Qty. Received Part QM")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    Editable = false;
                }
                field("Quantity (Order)"; Rec."Quantity (Order)")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 5;
                }
                field("Purch. Order Outst. Quantity"; Rec."Purch. Order Outst. Quantity")
                {
                }
                field("Not orderd"; Rec."Not orderd")
                {
                    Editable = false;
                }
                field(Canceled; Rec.Canceled)
                {
                    Editable = false;
                }
                field("Canceled Qty."; Rec."Canceled Qty.")
                {
                    ToolTip = 'Specifies the Canceled Qty.';
                    Editable = false;
                }
                field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
                {
                }
                field("Reason Code"; Rec."Reason Code")
                {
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
                    AccessByPermission = tabledata Dimension = r;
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

