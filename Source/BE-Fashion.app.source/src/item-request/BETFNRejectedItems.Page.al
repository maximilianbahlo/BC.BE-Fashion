page 5407559 "BET FN Rejected Items"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "BET FN Item Request Line";
    Editable = false;
    DeleteAllowed = false;
    ModifyAllowed = false;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(ItemNo; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item No. of the line.';
                    ShowMandatory = true;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the Item.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the colour of the Item.';
                    ShowMandatory = true;
                }
                field(SizeRun; Rec."Size Run")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Size Run of the Item.';
                    ShowMandatory = true;
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the size of the Item.';
                    ShowMandatory = true;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity of the Item.';
                    DecimalPlaces = 0 : 0;
                }
                field(UnitPrice; Rec."Unit Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unit price of the Item.';
                }
                field("Line Amount"; Rec."Line Amount")
                {
                    ToolTip = 'Specifies the whole price of the line.';
                    ApplicationArea = All;
                    Style = Strong;
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies how much of the quantity in this line is still outstanding.';
                }
                field("Quantity Shipped"; Rec."Quantity Shipped")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies how much of the quantity has already been shipped.';
                }
                field("Quantity Received"; Rec."Quantity Received")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies how much of the quantity has already been received.';
                }
                field(ExpectedReceiptDate; Rec."Expected Receipt Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the expected receipt date of the items.';
                    Editable = false;
                    Style = StrongAccent;
                    StyleExpr = true;
                }
                field(TransferFromCode; Rec."Transfer-from Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies from which location the item is delivered.';
                    Style = StrongAccent;
                    StyleExpr = true;
                }
                field(Canceled; Rec.Canceled)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Canceled field.';
                }
                field("Canceled Quantity"; Rec."Canceled Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Canceled Quantity field.';
                }
                field("Cancel Reason Code"; Rec."Cancel Reason Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Cancel Reason Code field.';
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
                ApplicationArea = All;
                ToolTip = 'View Requested Item Document.';
                Caption = 'Requested Item Document';
                Image = TransferOrder;

                RunObject = Page "BET FN Item Request";
                RunPageLink = "No." = field("Document No.");
            }
            action("Create New Item Request")
            {
                ApplicationArea = All;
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