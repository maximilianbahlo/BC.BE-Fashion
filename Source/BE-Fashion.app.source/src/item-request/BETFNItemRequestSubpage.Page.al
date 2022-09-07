/// <summary>
/// [item-request]
/// Modules: 
/// </summary>
page 5232646 "BET FN Item Request Subpage"
{
    AutoSplitKey = true;
    Caption = 'Line';
    PageType = ListPart;
    SourceTable = "BET FN Item Request Line";
    PromotedActionCategories = 'New,Process,Report,Navigate,Action';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of the line.';
                    Enabled = false;
                    Visible = false;
                }
                field(ItemNo; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item No. of the line.';
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the second item No. of the line.';
                    Visible = false;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the item.';
                    Editable = false;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the colour of the item.';
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field(SizeRun; Rec."Size Run")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Size Run of the item.';
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the size of the item.';
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field(VariantCode; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the variant code of the item.';
                    Visible = false;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        CurrPage.Update();
                    end;
                }
                field(Brand; Rec.Brand)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the brand of the item.';
                    Editable = false;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity of the item.';
                    DecimalPlaces = 0 : 0;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        CurrPage.Update();
                    end;
                }
                field(UnitPrice; Rec."Unit Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unit price of the item.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Line Amount"; Rec."Line Amount")
                {
                    ToolTip = 'Specifies the whole price of the line.';
                    ApplicationArea = All;
                    Editable = false;
                    Style = Strong;
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies how much of the quantity in this line is still outstanding.';
                    Editable = false;
                }
                field("Quantity Shipped"; Rec."Quantity Shipped")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies how much of the quantity has already been shipped.';
                    Editable = false;
                }
                field("Quantity Received"; Rec."Quantity Received")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies how much of the quantity has already been received.';
                    Editable = false;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Quantity In Transfer Orders"; Rec."Quantity In Transfer Orders")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies how much of the quantity is contained in attached transfer orders.';
                    Editable = false;
                    Visible = false;
                }
                field(ExpectedReceiptDate; Rec."Expected Receipt Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the expected receipt date of the items.';
                    Editable = false;
                    Style = StrongAccent;
                    StyleExpr = true;
                }
                field(EANCode; Rec."EAN-Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the EAN Code of the item.';
                    Visible = false;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field(TransferFromCode; Rec."Transfer-from Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies from which location the item is delivered.';
                    Editable = false;
                    Style = StrongAccent;
                    StyleExpr = true;

                    trigger OnValidate()
                    begin

                        CurrPage.Update();
                    end;

                    trigger OnDrillDown()
                    var
                        BETFNItemRequestMgt: Codeunit "BET FN Item Request Mgt";
                    begin
                        Rec.TestStatusOpen();
                        BETFNItemRequestMgt.OpenMatrixFromItemRequestLine(Rec, Rec."Item No.");
                        CurrPage.Update(false);
                    end;
                }
                field(Canceled; Rec.Canceled)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Canceled field.';
                    Editable = false;
                }
                field("Canceled Quantity"; Rec."Canceled Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Canceled Quantity field.';
                    Editable = false;
                }
                field("Cancel Reason Code"; Rec."Cancel Reason Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Cancel Reason Code field.';
                    Editable = false;
                }
                field("Target Type"; Rec."Target Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the target type of the line.';
                    Visible = false;
                    Editable = false;
                }
                field("Target Subtype"; Rec."Target Subtype")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the target subtype of the line.';
                    Visible = false;
                    Editable = false;
                }
                field("Target No."; Rec."Target No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the target No. of the line.';
                    Visible = false;
                    Editable = false;
                }
                field("Target Line No."; Rec."Target Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the target line No. of the line.';
                    Visible = false;
                    Editable = false;
                }
            }
        }
    }
    actions
    {
        area(processing)
        {
            action(ItemSearchSelection)
            {
                ApplicationArea = All;
                Caption = 'Item Search';
                ToolTip = 'Search items with many filter options and insert it into the request lines.';
                Image = Find;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Category4;

                trigger OnAction()
                var
                    BETFNItemRequestMgt: Codeunit "BET FN Item Request Mgt";
                begin
                    BETFNItemRequestMgt.CallItemSearch(Rec);
                end;
            }
            action("Open Matrix")
            {
                ApplicationArea = All;
                Caption = 'Open Matrix';
                Tooltip = 'Open a Matrix to find the right item.';
                Image = ItemTrackingLines;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    BETFNItemRequestMgt: Codeunit "BET FN Item Request Mgt";
                begin
                    BETFNItemRequestMgt.OpenMatrixFromItemRequestLine(Rec, Rec."Item No.");
                    CurrPage.Update();
                end;
            }
            action(TransferOrders)
            {
                ApplicationArea = All;
                ToolTip = 'View transfer order.';
                Caption = 'Transfer Order';
                Image = TransferOrder;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Category4;

                RunObject = Page "Transfer Orders";
                RunPageLink = "BET FN Source No" = field("Document No.");
            }
            group(Cancel)
            {
                action("Cancel Outst. Quantities")
                {
                    ApplicationArea = All;
                    Caption = 'Cancel Outst. Quantities';
                    Tooltip = 'Cancel Outst. Quantities';
                    Image = CancelLine;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    var
                        BETFNItemRequestProcess: Codeunit "BET FN Item Request Process";
                    begin
                        BETFNItemRequestProcess.CancelSelectedLines(Rec, true);
                    end;
                }
                action("Disable Cancellation")
                {
                    ApplicationArea = All;
                    Caption = 'Disable Cancellation';
                    Tooltip = 'Disable Cancellation';
                    Image = Stop;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    var
                        BETFNItemRequestProcess: Codeunit "BET FN Item Request Process";
                    begin
                        BETFNItemRequestProcess.CancelSelectedLines(Rec, false);
                    end;
                }
            }
        }
    }
}