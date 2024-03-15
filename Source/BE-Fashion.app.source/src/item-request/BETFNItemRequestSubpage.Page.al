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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Type; Rec.Type)
                {
                    ToolTip = 'Specifies the type of the line.';
                    Enabled = false;
                    Visible = false;
                }
                field(ItemNo; Rec."Item No.")
                {
                    ToolTip = 'Specifies the item No. of the line.';
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    ToolTip = 'Specifies the second item No. of the line.';
                    Visible = false;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the description of the item.';
                    Editable = false;
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the colour of the item.';
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field(SizeRun; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run of the item.';
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the size of the item.';
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field(VariantCode; Rec."Variant Code")
                {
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
                    ToolTip = 'Specifies the unit price of the item.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Line Amount"; Rec."Line Amount")
                {
                    ToolTip = 'Specifies the whole price of the line.';
                    Editable = false;
                    Style = Strong;
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ToolTip = 'Specifies how much of the quantity in this line is still outstanding.';
                    Editable = false;
                }
                field("Quantity Shipped"; Rec."Quantity Shipped")
                {
                    ToolTip = 'Specifies how much of the quantity has already been shipped.';
                    Editable = false;
                }
                field("Quantity Received"; Rec."Quantity Received")
                {
                    ToolTip = 'Specifies how much of the quantity has already been received.';
                    Editable = false;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Quantity In Transfer Orders"; Rec."Quantity In Transfer Orders")
                {
                    ToolTip = 'Specifies how much of the quantity is contained in attached transfer orders.';
                    Editable = false;
                    Visible = false;
                }
                field(ExpectedReceiptDate; Rec."Expected Receipt Date")
                {
                    ToolTip = 'Specifies the expected receipt date of the items.';
                    Editable = false;
                    Style = StrongAccent;
                    StyleExpr = true;
                }
                field(EANCode; Rec."EAN-Code")
                {
                    ToolTip = 'Specifies the EAN Code of the item.';
                    Visible = false;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field(TransferFromCode; Rec."Transfer-from Code")
                {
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
                    ToolTip = 'Specifies the value of the Canceled field.';
                    Editable = false;
                }
                field("Canceled Quantity"; Rec."Canceled Quantity")
                {
                    ToolTip = 'Specifies the value of the Canceled Quantity field.';
                    Editable = false;
                }
                field("Cancel Reason Code"; Rec."Cancel Reason Code")
                {
                    ToolTip = 'Specifies the value of the Cancel Reason Code field.';
                    Editable = false;
                }
                field("Target Type"; Rec."Target Type")
                {
                    ToolTip = 'Specifies the target type of the line.';
                    Visible = false;
                    Editable = false;
                }
                field("Target Subtype"; Rec."Target Subtype")
                {
                    ToolTip = 'Specifies the target subtype of the line.';
                    Visible = false;
                    Editable = false;
                }
                field("Target No."; Rec."Target No.")
                {
                    ToolTip = 'Specifies the target No. of the line.';
                    Visible = false;
                    Editable = false;
                }
                field("Target Line No."; Rec."Target Line No.")
                {
                    ToolTip = 'Specifies the target line No. of the line.';
                    Visible = false;
                    Editable = false;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(ItemSearchSelection)
            {
                Caption = 'Item Search';
                ToolTip = 'Search items with many filter options and insert it into the request lines.';
                Image = Find;

                trigger OnAction()
                var
                    BETFNItemRequestMgt: Codeunit "BET FN Item Request Mgt";
                begin
                    BETFNItemRequestMgt.CallItemSearch(Rec);
                end;
            }
            action("Open Matrix")
            {
                Caption = 'Open Matrix';
                ToolTip = 'Open a Matrix to find the right item.';
                Image = ItemTrackingLines;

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
                ToolTip = 'View transfer order.';
                Caption = 'Transfer Order';
                Image = TransferOrder;

                RunObject = page "Transfer Orders";
                RunPageLink = "BET FN Source No" = field("Document No.");
            }
            group(Cancel)
            {
                Caption = 'Cancel';

                action("Cancel Outst. Quantities")
                {
                    Caption = 'Cancel Outst. Quantities';
                    ToolTip = 'Cancel Outst. Quantities';
                    Image = CancelLine;

                    trigger OnAction()
                    var
                        BETFNItemRequestProcess: Codeunit "BET FN Item Request Process";
                    begin
                        BETFNItemRequestProcess.CancelSelectedLines(Rec, true);
                    end;
                }
                action("Disable Cancellation")
                {
                    Caption = 'Disable Cancellation';
                    ToolTip = 'Disable Cancellation';
                    Image = Stop;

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