/// <summary>
/// [advice]
/// Modules: 
/// </summary>
page 5232563 "BET FN Advice Lines"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Advice Lines';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Advice Line";

    layout
    {
        area(Content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the Line No.';
                    Visible = false;
                }
                field("Posted Whse. Receipt No."; Rec."Posted Whse. Receipt No.")
                {
                    ToolTip = 'Specifies the Posted Whse. Receipt No.';
                }
                field("Posted Whse. Receipt Line No."; Rec."Posted Whse. Receipt Line No.")
                {
                    ToolTip = 'Specifies the Posted Whse. Receipt Line No.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ToolTip = 'Specifies the Source No.';
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                    ToolTip = 'Specifies the Source Line No.';
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    ToolTip = 'Specifies the Expected Receipt Date.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ToolTip = 'Specifies the Item No. 2.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Item Variant Code.';
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                    BlankZero = true;
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    ToolTip = 'Specifies the EAN Code.';
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Quantity Received Total"; Rec."Quantity Received Total")
                {
                    ToolTip = 'Specifies the Quantity Received Total.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ToolTip = 'Specifies the Outstanding Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Not orderd"; Rec."Not orderd")
                {
                    ToolTip = 'Specifies if the item was not ordered.';
                }
                field("Purch. Order Outst. Quantity"; Rec."Purch. Order Outst. Quantity")
                {
                    ToolTip = 'Specifies the Purch. Order Outst. Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Quantity (Order)"; Rec."Quantity (Order)")
                {
                    ToolTip = 'Specifies the Quantity (Order).';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field(Canceled; Rec.Canceled)
                {
                    ToolTip = 'Specifies if the line is canceled.';
                    Editable = false;
                }
                field("Canceled Qty."; Rec."Canceled Qty.")
                {
                    ToolTip = 'Specifies the cancelled quantity.';
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Avis)
            {
                Caption = 'Avis';
                action(Advice)
                {
                    Caption = 'Advice';
                    ToolTip = 'Advice';
                    Image = View;
                    RunObject = page "BET FN Advice";
                    RunPageLink = "No." = field("Document No.");
                    ShortcutKey = 'Shift+F7';
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Advice_Promoted; Advice)
                {
                }
            }
        }
    }
}

