/// <summary>
/// [advice]
/// Modules: 
/// </summary>
page 5232563 "BET FN Advice Lines"
{
    AccessByPermission = tabledata "BET FN Advice Header" = R;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Advice Lines';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Advice Line";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Document No."; Rec."Document No.")
                {
                }
                field("Line No."; Rec."Line No.")
                {
                    Visible = false;
                }
                field("Posted Whse. Receipt No."; Rec."Posted Whse. Receipt No.")
                {
                }
                field("Posted Whse. Receipt Line No."; Rec."Posted Whse. Receipt Line No.")
                {
                }
                field("Source No."; Rec."Source No.")
                {
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Colour Description"; Rec."Colour Description")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                }
                field(Quantity; Rec.Quantity)
                {
                    BlankZero = true;
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38558: replaced by "GTIN Code", switch to the new field immediately.';
                    ObsoleteTag = '26.3';
                }
                field("GTIN Code"; Rec."GTIN Code")
                {
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Quantity Received Total"; Rec."Quantity Received Total")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Not orderd"; Rec."Not orderd")
                {
                }
                field("Purch. Order Outst. Quantity"; Rec."Purch. Order Outst. Quantity")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Quantity (Order)"; Rec."Quantity (Order)")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field(Canceled; Rec.Canceled)
                {
                    Editable = false;
                }
                field("Canceled Qty."; Rec."Canceled Qty.")
                {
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

