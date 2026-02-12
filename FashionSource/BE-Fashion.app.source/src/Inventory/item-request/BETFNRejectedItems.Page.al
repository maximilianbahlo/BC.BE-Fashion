page 5407559 "BET FN Rejected Items"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "BET FN Item Request Line";
    Editable = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    Extensible = true;
    Permissions = tabledata "BET FN Item Request Header" = r,
                      tabledata "BET FN Item Request Line" = r;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(ItemNo; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No. of the line.';
                    ShowMandatory = true;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the description of the Item.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the colour of the Item.';
                    ShowMandatory = true;
                }
                field(SizeRun; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run of the Item.';
                    ShowMandatory = true;
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the size of the Item.';
                    ShowMandatory = true;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the quantity of the Item.';
                    DecimalPlaces = 0 : 0;
                }
                field(UnitPrice; Rec."Unit Price")
                {
                    ToolTip = 'Specifies the unit price of the Item.';
                }
                field("Line Amount"; Rec."Line Amount")
                {
                    Style = Strong;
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
                field(ExpectedReceiptDate; Rec."Expected Receipt Date")
                {
                    Editable = false;
                    Style = StrongAccent;
                    StyleExpr = true;
                }
                field(TransferFromCode; Rec."Transfer-from Code")
                {
                    Style = StrongAccent;
                    StyleExpr = true;
                    Visible = false;
                }
                field("Canceled By Location"; Rec."Canceled By Location")
                {
                    Style = Attention;
                    StyleExpr = true;
                }
                field(Canceled; Rec.Canceled)
                {
                }
                field("Canceled Quantity"; Rec."Canceled Quantity")
                {
                }
                field("Cancel Reason Code"; Rec."Cancel Reason Code")
                {
                }

            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Requested Item Document")
            {
                ToolTip = 'View Requested Item Document.';
                Caption = 'Requested Item Document';
                Image = TransferOrder;

                RunObject = page "BET FN Item Request";
                RunPageLink = "No." = field("Document No.");
            }
            action("Create New Item Request")
            {
                Caption = 'Create New Item Request';
                ToolTip = 'Creates a new item request document with the selected lines.';
                Image = NewDocument;

                trigger OnAction()
                begin
                    CreateNewItemRequest()
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Requested Item Document Promoted"; "Requested Item Document")
                {
                }
                actionref("Create New Item Request Promoted"; "Create New Item Request")
                {
                }
            }
        }
    }

    procedure CreateNewItemRequest()
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        BETFNItemRequestMgt: Codeunit "BET FN Item Request Mgt";
        BETFNMobileStoremanagerMgt: Codeunit "BET FN Mobile Storemanager Mgt";
        BETFNItemRequest: Page "BET FN Item Request";
        NoRecordSelectedErr: Label 'No Record Selected!';
    begin
        CurrPage.SetSelectionFilter(BETFNItemRequestLine);
        if BETFNItemRequestLine.IsEmpty() then
            Error(NoRecordSelectedErr);

        BETFNItemRequestHeader := BETFNItemRequestMgt.CreateItemRequestFromSelectedRejectedItems(BETFNItemRequestLine, BETFNMobileStoremanagerMgt.GetStore(true));
        BETFNItemRequest.SetRecord(BETFNItemRequestHeader);
        BETFNItemRequest.Run();
    end;

}