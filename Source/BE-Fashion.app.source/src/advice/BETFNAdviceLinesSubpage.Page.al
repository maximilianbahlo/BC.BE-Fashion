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
                field("Posted Whse. Receipt No."; Rec."Posted Whse. Receipt No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Whse. Receipt No.';
                    Editable = false;
                }
                field("Posted Whse. Receipt Line No."; Rec."Posted Whse. Receipt Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Whse. Receipt Line No.';
                    Editable = false;
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                    Editable = false;
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Line No.';
                    Editable = false;
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type (variable).';
                    Editable = false;
                }
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Comment.';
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN-Code.';
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = FieldsEditable;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                    Editable = FieldsEditable;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Editable = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                    Editable = FieldsEditable;
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = FieldsEditable;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = FieldsEditable;
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Editable = FieldsEditable;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    Editable = false;
                }
                field("Qty. to Receive Total"; Rec."Qty. to Receive Total")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity to Receive Total.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Qty.to Receive Part QM"; Rec."Qty.to Receive Part QM")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity to Receive Part QM.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Quantity Received Total"; Rec."Quantity Received Total")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Received Total.';
                    Editable = false;
                }
                field("Qty. Received Part QM"; Rec."Qty. Received Part QM")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Quantity Received Part QM".';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity.';
                    Editable = false;
                }
                field("Quantity (Order)"; Rec."Quantity (Order)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity (Order).';
                    BlankZero = true;
                    DecimalPlaces = 0 : 5;
                }
                field("Purch. Order Outst. Quantity"; Rec."Purch. Order Outst. Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Order Outst. Quantity.';
                }
                field("Not orderd"; Rec."Not orderd")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item was not ordered.';
                    Editable = false;
                }
                field(Canceled; Rec.Canceled)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the line is canceled.';
                    Editable = false;
                }
                field("Canceled Qty."; Rec."Canceled Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Canceled Qty.';
                    Editable = false;
                }
                field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the General Business Posting Group.';
                }
                field("Reason Code"; Rec."Reason Code")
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
                        Rec.ShowDimensions();
                    end;
                }
                action("Purchase Order List")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Orders';
                    Tooltip = 'Purchase Orders';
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
        [InDataSet]
        FieldsEditable: Boolean;
}

