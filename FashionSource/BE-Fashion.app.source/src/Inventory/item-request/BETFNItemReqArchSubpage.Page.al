page 5232652 "BET FN Item Req Arch Subpage"
{
    AutoSplitKey = true;
    Caption = 'Line';
    PageType = ListPart;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    SourceTable = "BET FN Item Request Line Arch";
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
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    Visible = false;
                }
                field(Description; Rec.Description)
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field(SizeRun; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Visible = false;
                }
                field(Brand; Rec.Brand)
                {
                    Visible = false;

                }
                field(Quantity; Rec.Quantity)
                {
                    DecimalPlaces = 0 : 0;
                }
                field("Unit Price"; Rec."Unit Price")
                {
                }
                field("Line Amount"; Rec."Line Amount")
                {
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                }
                field("Quantity Shipped"; Rec."Quantity Shipped")
                {
                }
                field("Quantity Received"; Rec."Quantity Received")
                {
                }
                field("Quantity In Transfer Orders"; Rec."Quantity In Transfer Orders")
                {
                    Visible = false;
                }
                field(ExpectedReceiptDate; Rec."Expected Receipt Date")
                {
                    Style = StrongAccent;
                    StyleExpr = true;
                }
                field(EANCode; Rec."EAN-Code")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38558: replaced by GTINCode. Switch to the new field immediately.';
                    ObsoleteTag = '26.3';
                }
                field(GTINCode; Rec."GTIN Code")
                {
                    Visible = false;
                }
                field(TransferFromCode; Rec."Transfer-from Code")
                {
                    Style = StrongAccent;
                    StyleExpr = true;
                }
                field(Canceled; Rec.Canceled)
                {
                }
                field("Cancel Reason Code"; Rec."Cancel Reason Code")
                {
                }
                field(TargetType; Rec."Target Type")
                {
                    Visible = false;
                }
                field(TargetSubtype; Rec."Target Subtype")
                {
                    Visible = false;
                }
                field(TargetNo; Rec."Target No.")
                {
                    Visible = false;
                }
                field(TargetLineNo; Rec."Target Line No.")
                {
                    Visible = false;
                }
            }
        }
    }


    actions
    {
        area(Processing)
        {
            group(Documents)
            {
                Caption = 'Documents';
                Image = Documents;

                action(TransferHeader)
                {
                    ToolTip = 'View transfer orders.';
                    Caption = 'Transfer Orders';
                    Image = ShowList;

                    RunObject = page "Transfer Orders";
                    RunPageLink = "BET FN Source Type2" = const("Item Request"),
                                  "BET FN Source No" = field("Document No.");
                }
                action(PostedTransferShipments)
                {
                    ToolTip = 'View posted transfer shipments.';
                    Caption = 'Posted Transfer Shipments';
                    Image = ShowList;

                    RunObject = page "Posted Transfer Shipments";
                    RunPageLink = "BET FN Source Type2" = const("Item Request"),
                                  "BET FN Source No" = field("Document No.");
                }
                action(PostedTransferReceipts)
                {
                    ToolTip = 'View posted transfer receipts.';
                    Caption = 'Posted Transfer Receipts';
                    Image = ShowList;

                    RunObject = page "Posted Transfer Receipts";
                    RunPageLink = "BET FN Source Type2" = const("Item Request"),
                                  "BET FN Source No" = field("Document No.");
                }
            }
        }
    }

}