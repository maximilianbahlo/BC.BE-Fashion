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
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Type; Rec.Type)
                {
                    Enabled = false;
                    Visible = false;
                }
                field(ItemNo; Rec."Item No.")
                {
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    Visible = false;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field(Description; Rec.Description)
                {
                    Editable = false;
                }
                field(Colour; Rec.Colour)
                {
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field(SizeRun; Rec."Size Run")
                {
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field(Size; Rec.Size)
                {
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field(VariantCode; Rec."Variant Code")
                {
                    Visible = false;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        CurrPage.Update(false);
                    end;
                }
                field(Brand; Rec.Brand)
                {
                    Editable = false;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field(Quantity; Rec.Quantity)
                {
                    DecimalPlaces = 0 : 0;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        CurrPage.Update(false);
                    end;
                }
                field(UnitPrice; Rec."Unit Price")
                {
                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        CurrPage.Update(false);
                    end;
                }
                field("Line Amount"; Rec."Line Amount")
                {
                    Editable = false;
                    Style = Strong;
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    Editable = false;
                }
                field("Quantity Shipped"; Rec."Quantity Shipped")
                {
                    Editable = false;
                }
                field("Quantity Received"; Rec."Quantity Received")
                {
                    Editable = false;
                }
                field("Quantity In Transfer Orders"; Rec."Quantity In Transfer Orders")
                {
                    Editable = false;
                    Visible = false;
                }
                field(ExpectedReceiptDate; Rec."Expected Receipt Date")
                {
                    Editable = false;
                    Style = StrongAccent;
                    StyleExpr = true;
                }
                field(EANCode; Rec."EAN-Code")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38558: replaced by GTINCode. Switch to the new field immediately.';
                    ObsoleteTag = '26.3';

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field(GTINCode; Rec."GTIN Code")
                {
                    Visible = false;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }

                field(TransferFromCode; Rec."Transfer-from Code")
                {
                    Editable = false;
                    Style = StrongAccent;
                    StyleExpr = true;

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
                    Editable = false;
                }
                field("Canceled Quantity"; Rec."Canceled Quantity")
                {
                    Editable = false;
                }
                field("Cancel Reason Code"; Rec."Cancel Reason Code")
                {
                    Editable = false;
                }
                field("Target Type"; Rec."Target Type")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Target Subtype"; Rec."Target Subtype")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Target No."; Rec."Target No.")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Target Line No."; Rec."Target Line No.")
                {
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
                    CurrPage.Update(false);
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