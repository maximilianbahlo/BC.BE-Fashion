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
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    ToolTip = 'Specifies the second item No. of the line.';
                    Visible = false;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the description of the item.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the colour of the item.';
                }
                field(SizeRun; Rec."Size Run")
                {
                    ToolTip = 'Specifies the sizeRun of the item.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the size of the item.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the variant Code of the item.';
                    Visible = false;
                }
                field(Brand; Rec.Brand)
                {
                    ToolTip = 'Specifies the brand of the item.';
                    Visible = false;

                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the quantity of the item.';
                    DecimalPlaces = 0 : 0;
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ToolTip = 'Specifies the unit Price of the item.';
                }
                field("Line Amount"; Rec."Line Amount")
                {
                    ToolTip = 'Specifies the whole price of the line.';
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ToolTip = 'Specifies how much of the quantity in this line is still outstanding.';
                }
                field("Quantity Shipped"; Rec."Quantity Shipped")
                {
                    ToolTip = 'Specifies the value of the Quantity Shipped field.';
                }
                field("Quantity Received"; Rec."Quantity Received")
                {
                    ToolTip = 'Specifies how much of the quantity has already received.';
                }
                field("Quantity In Transfer Orders"; Rec."Quantity In Transfer Orders")
                {
                    ToolTip = 'Specifies how much Quantity is in the transfer order currently.';
                    Visible = false;
                }
                field(ExpectedReceiptDate; Rec."Expected Receipt Date")
                {
                    ToolTip = 'Specifies the expected Receipt Date of the line.';
                    Style = StrongAccent;
                    StyleExpr = true;
                }
                field(EANCode; Rec."EAN-Code")
                {
                    ToolTip = 'Specifies the EAN Code of the line.';
                    Visible = false;
                }
                field(TransferFromCode; Rec."Transfer-from Code")
                {
                    ToolTip = 'Specifies from which location the item is delivered.';
                    Style = StrongAccent;
                    StyleExpr = true;
                }
                field(Canceled; Rec.Canceled)
                {
                    ToolTip = 'Specifies the value of the Canceled field.';
                }
                field("Cancel Reason Code"; Rec."Cancel Reason Code")
                {
                    ToolTip = 'Specifies the value of the Cancel Reason Code field.';
                }
                field(TargetType; Rec."Target Type")
                {
                    ToolTip = 'Specifies the Target Type of the line.';
                    Visible = false;
                }
                field(TargetSubtype; Rec."Target Subtype")
                {
                    ToolTip = 'Specifies the Target Subtype of the line.';
                    Visible = false;
                }
                field(TargetNo; Rec."Target No.")
                {
                    ToolTip = 'Specifies the target No of the line.';
                    Visible = false;
                }
                field(TargetLineNo; Rec."Target Line No.")
                {
                    ToolTip = 'Specifies the target Line No of the line.';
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