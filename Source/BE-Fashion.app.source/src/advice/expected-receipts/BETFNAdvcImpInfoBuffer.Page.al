/// <summary>
/// [pmde]
/// </summary>
page 5407735 "BET FN Advc Imp Info Buffer"
{
    Caption = 'Expected Whse. Receipts';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    SourceTable = "BET FN Advc Info Buffer MDE";
    SourceTableTemporary = true;
    SourceTableView = SORTING("Expected Receipt Date");

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Editable = false;
                FreezeColumn = Quantity;
                IndentationColumn = Rec.Identation;
                ShowAsTree = true;
                field(Identation; Rec.Identation)
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Identation field.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    Style = Strong;
                    StyleExpr = true;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Source Type field.';
                }
                field("Source Type Description Int."; Rec."Source Type Description Int.")
                {
                    Style = Strong;
                    StyleExpr = true;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Source Type Description field.';
                }
                field("Source Type Description"; Rec."Source Type Description")
                {
                    Style = Strong;
                    StyleExpr = true;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Source Type Description field.';
                }
                field("Source No."; Rec."Source No.")
                {
                    Style = Strong;
                    StyleExpr = true;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Source No. field.';
                }
                field("Order No. (First)"; Rec."Order No. (First)")
                {
                    Style = Strong;
                    StyleExpr = true;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Order No. (First) field.';
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    Style = Strong;
                    StyleExpr = true;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Buy-from Vendor No. field.';
                }
                field("Buy-from Vendor Name"; Rec."Buy-from Vendor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Buy-from Vendor Name field.';
                }
                field("Est. Time of Departure ETD"; Rec."Est. Time of Departure ETD")
                {
                    StyleExpr = DateStyleExpr_G;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Est. Time of Departure ETD field.';
                }
                field("Estimated Time of Arrival ETA"; Rec."Estimated Time of Arrival ETA")
                {
                    StyleExpr = DateStyleExpr_G;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Estimated Time of Arrival ETA field.';
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    StyleExpr = DateStyleExpr_G;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Expected Receipt Date field.';
                }
                field(Quantity; Rec.Quantity)
                {
                    StyleExpr = DateStyleExpr_G;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity field.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location Code field.';
                }
                field("Location Name"; Rec."Location Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location Name field.';
                }
                field("Target Location Code"; Rec."Target Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Receiving Location Code field.';
                }
                field("Target Location Name"; Rec."Target Location Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Target Location Name field.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item No. field.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item No. 2 field.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Description field.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Category Code field.';
                }
                field("Item Category Description"; Rec."Item Category Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Category Description field.';
                }
                field("Main Waregroup"; Rec."Main Waregroup")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Main Waregroup Code field.';
                }
                field("Main Waregroup Description"; Rec."Main Waregroup Description")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Main Waregroup Description field.';
                }
                field(Division; Rec.Division)
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Divison Code field.';
                }
                field("Division Description"; Rec."Division Description")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Division Description field.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Colour field.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Colour Description field.';
                }
                field("Transport Method"; Rec."Transport Method")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Transport Method field.';
                }
                field("Transport Method Desc."; Rec."Transport Method Desc.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Transport Method Description field.';
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Shipping Agent Code field.';
                }
                field("Shipping Agent Description"; Rec."Shipping Agent Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Shipping Agent Description field.';
                }
                field("Buy-from Country/Region Code"; Rec."Buy-from Country/Region Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Buy-from Country/Region Code field.';
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Purchaser Code field.';
                }
                field("Purchaser Name"; Rec."Purchaser Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Purchaser Name field.';
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Order Type (variable) field.';
                }
                field("Transport Reference"; Rec."Transport Reference")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Transport Reference field.';
                }
                field("Port of Departure"; Rec."Port of Departure")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Port of Departure field.';
                }
                field("Port of Arrival"; Rec."Port of Arrival")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Port of Arrival field.';
                }
                field("Bill of Lading No."; Rec."Bill of Lading No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Bill of Lading No. field.';
                }
                field("Container No."; Rec."Container No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Information Container No. field.';
                }
                field("No. of Boxes"; Rec."No. of Boxes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. of Boxes field.';
                }
                field("Type of shipment"; Rec."Type of shipment")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Type of shipment field.';
                }
                field("Unit Volume"; Rec."Unit Volume")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Unit Volume (m³) field.';
                }
                field(Weight; Rec.Weight)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Weight (kg) field.';
                }
                field("Customs Registration No."; Rec."Customs Registration No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Customs Registration No. field.';
                }
                field("Container Type"; Rec."Container Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Container Type field.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Create Whs. Receipt")
                {
                    ApplicationArea = All;
                    Caption = 'Create &Whse. Receipt';
                    Image = NewReceipt;
                    ToolTip = 'Create a warehouse receipt to start a receive and put-away process according to an advanced warehouse configuration.';

                    trigger OnAction()
                    var
                        PurchaseHeader: Record "Purchase Header";
                        BETFNAdviceHeader: Record "BET FN Advice Header";
                        GetSourceDocInbound: Codeunit "Get Source Doc. Inbound";
                        BETFNAdviceMgt: Codeunit "BET FN Advice Mgt";
                    begin

                        case Rec."Source Type" of
                            Database::"Purchase Header":
                                begin
                                    PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, Rec."Source No.");
                                    GetSourceDocInbound.CreateFromPurchOrder(PurchaseHeader);
                                end;

                            Database::"BET FN Advice Header":
                                begin
                                    BETFNAdviceHeader.Get(Rec."Source No.");
                                    BETFNAdviceMgt.CreateWhsReceiptFromAdviceOrder(BETFNAdviceHeader, true);
                                end;
                        end;
                    end;
                }
                action("Physical Whse. Receipt")
                {
                    ApplicationArea = All;
                    Caption = 'Calculate Expected Whse. Receipts';
                    Image = Calculate;
                    ToolTip = 'Calculate Expected Whse. Receipts.';

                    trigger OnAction()
                    var
                        BETFNAdviceImportInfoMgt: Codeunit "BET FN Advice Import Info Mgt";
                    begin
                        BETFNAdviceImportInfoMgt.CreateAndShowBufferForPurchaseOrdersAndAdvicesReturn(Rec, true);
                    end;
                }
            }
        }
        area(navigation)
        {
            action("Open Document")
            {
                ApplicationArea = All;
                Caption = 'Open Document';
                Image = View;
                ToolTip = 'Opens the source document.';

                trigger OnAction()
                var
                    BETFNAdviceImportInfoMgt: Codeunit "BET FN Advice Import Info Mgt";
                begin
                    BETFNAdviceImportInfoMgt.OpenDocument(Rec);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Open Document_Promoted"; "Open Document")
                {
                }
                actionref("Create Whs. Receipt_Promoted"; "Create Whs. Receipt")
                {
                }
                actionref("Physical Whse. Receipt_Promoted"; "Physical Whse. Receipt")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if Rec."Expected Receipt Date" < CalcDate(CalcDate_Lbl, WorkDate()) then
            DateStyleExpr_G := 'Attention'
        else
            DateStyleExpr_G := 'Favorable'
    end;

    var
        DateStyleExpr_G: Text;
        CalcDate_Lbl: Label '<-5d>';

    procedure SetRecords(var AdviceInformationBuffer_PTT: Record "BET FN Advc Info Buffer MDE" temporary)
    begin
        if AdviceInformationBuffer_PTT.FindSet() then
            repeat
                Rec := AdviceInformationBuffer_PTT;
                Rec.Insert();
            until AdviceInformationBuffer_PTT.Next() = 0;
    end;
}

