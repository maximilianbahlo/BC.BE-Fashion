/// <summary>
/// [advice]
/// Modules: 
/// </summary>
page 5232557 "BET FN Advice"
{
    // BEDAV bf SF 09.03.16 neue Fkt.Wareneingang erstellen,Lagerbewegung erstellen
    // BEDAV FD 18.03.16 Action zum Aufruf von Wareneingangszeilen
    // BEDAV DAN 22.11.16 Parameter für FinishAdvice ergänzt

    Caption = 'Advice';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "BET FN Advice Header";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    Importance = Promoted;

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor No.';
                    Editable = BuyfromVendorNoEditable;
                    Importance = Promoted;
                }
                field("Buy-from Vendor Name"; Rec."Buy-from Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor Name.';
                    Editable = BuyFromVendorNameEditable;
                    Importance = Promoted;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                    Editable = CurrencyCodeEditable;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Editable = LocationCodeEditable;
                    Importance = Promoted;
                }
                field("Vendor Shipment No."; Rec."Vendor Shipment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Shipment No.';
                    Editable = VendorShipmentNoEditable;
                }
                field("Vendor Invoice No."; Rec."Vendor Invoice No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Invoice No.';
                    Editable = VendorInvoiceNoEditable;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Created by User"; Rec."Created by User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creating user.';
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date.';
                    Importance = Promoted;

                    trigger OnValidate()
                    begin
                        ExpectedReceiptDateOnAfterVali();
                    end;
                }
                field("Automatically created"; Rec."Automatically created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if document is created automatically.';
                    Editable = false;
                }
                field("Target Location Code"; Rec."Target Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Target Location Code.';
                }
                field("Transf. posted to targ. loc."; Rec."Transf. posted to targ. loc.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transf. posted to targ. loc.';
                    Editable = false;
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type (variable).';
                    Editable = false;
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchaser Code.';
                }
                field("Purchaser Name"; Rec."Purchaser Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchaser Name.';
                }
                field("First Order No."; Rec."First Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Order No.';
                    Editable = false;
                }
                group(Information)
                {
                    Caption = 'Information';
                    field(Quantity; Rec.Quantity)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Quantity.';
                    }
                    field("Qty. Outstanding"; Rec."Qty. Outstanding")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the outstanding quantity.';
                    }
                    field("Quantity Received"; Rec."Quantity Received")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the received quantity.';
                    }
                    field(Canceled; Rec.Canceled)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if Advice is canceled.';
                        Editable = false;
                    }
                    field("Cancel Date"; Rec."Cancel Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Cancel Date.';
                        Editable = false;
                    }
                    field("Canceled by"; Rec."Canceled by")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the cancelling user.';
                        Editable = false;
                    }
                }
            }
            group("Advice Information")
            {
                Caption = 'Advice Information';
                field("Transport Method"; Rec."Transport Method")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transport Method.';
                }
                field("Transport Method Desc."; Rec."Transport Method Desc.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description of the Transport Method.';
                }
                field("Transport Reference"; Rec."Transport Reference")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transport Reference.';
                }
                field("Est. Time of Departure ETD"; Rec."Est. Time of Departure ETD")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Est. Time of Departure ETD".';
                }
                field("Port of Departure"; Rec."Port of Departure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Port of Departure.';
                }
                field("Estimated Time of Arrival ETA"; Rec."Estimated Time of Arrival ETA")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Estimated Time of Arrival ETA".';
                }
                field("Port of Arrival"; Rec."Port of Arrival")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Port of Arrival.';
                }
                field("Container Type"; Rec."Container Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Container Type.';
                }
                field("Bill of Lading No."; Rec."Bill of Lading No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill of Lading No.';
                }
                field("Container No."; Rec."Container No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Container No.';
                }
                field("No. of Boxes"; Rec."No. of Boxes")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Boxes.';
                }
                field("Type of shipment"; Rec."Type of shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type of shipment.';
                }
                field("Unit Volume"; Rec."Unit Volume")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Volume.';
                }
                field(Weight; Rec.Weight)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Weight.';
                }
                field("Customs Registration No."; Rec."Customs Registration No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customs Registration No.';
                }
            }
            part(SubLines; "BET FN Advice Lines Subpage")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No.");
            }
        }
        area(factboxes)
        {
            systempart(Control5079210; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079209; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Advice")
            {
                Caption = '&Advice';
                action("Posted Advices")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Advices';
                    Tooltip = 'Posted Advices';
                    Image = PostedReceipts;
                    RunObject = Page "BET FN Posted Advice List";
                    RunPageLink = "Source Advice No." = FIELD("No.");
                }
                action("Whse. Receipt Lines")
                {
                    ApplicationArea = All;
                    Caption = 'Whse. Receipt Lines';
                    Tooltip = 'Whse. Receipt Lines';
                    Image = ReceiptLines;
                    RunObject = Page "Whse. Receipt Lines";
                    RunPageLink = "Source Type" = CONST(5079407),
                                  "Source No." = FIELD("No.");
                    RunPageView = SORTING("Source Type", "Source Subtype", "Source No.", "Source Line No.");
                }
            }
        }
        area(processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
                action("Create Whs. Receipt")
                {
                    ApplicationArea = All;
                    Caption = 'Create &Whse. Receipt';
                    ToolTip = 'Create a warehouse receipt to start a receive and put-away process according to an advanced warehouse configuration.';
                    Image = NewReceipt;

                    trigger OnAction()
                    var
                        AdviceMgt_LC: Codeunit "BET FN Advice Mgt";
                    begin
                        Clear(AdviceMgt_LC);
                        AdviceMgt_LC.CreateWhsReceiptFromAdviceOrder(Rec, true);
                    end;
                }
                action("Canceled Advice")
                {
                    ApplicationArea = All;
                    Caption = 'Canceled Advice';
                    Tooltip = 'Canceled Advice';
                    Image = Cancel;

                    trigger OnAction()
                    var
                        AdviceMgt_LC: Codeunit "BET FN Advice Mgt";
                    begin
                        Clear(AdviceMgt_LC);
                        AdviceMgt_LC.UndoReceiptFromAdvice(Rec);
                    end;
                }
                action("Create Whse Request")
                {
                    ApplicationArea = All;
                    Caption = 'Create Whse. Request';
                    Tooltip = 'Create Whse. Request';
                    Image = Warehouse;

                    trigger OnAction()
                    var
                        AdviceMgt_LC: Codeunit "BET FN Advice Mgt";
                    begin
                        Clear(AdviceMgt_LC);
                        AdviceMgt_LC.CreateWhseRequest(Rec, true);
                    end;
                }
            }
            group("P&osting")
            {
                Caption = 'P&osting';
                action("Post (Qty. to ship)")
                {
                    ApplicationArea = All;
                    Caption = 'Post (Qty. to ship)';
                    Tooltip = 'Post (Qty. to ship)';
                    Image = Post;
                    ShortCutKey = 'F9';

                    trigger OnAction()
                    var
                        AdviceMgt_LC: Codeunit "BET FN Advice Mgt";
                        PostToTargetLocQst: Label 'Would you like to post to target location?';
                    begin
                        if not Confirm(PostToTargetLocQst) then
                            exit;

                        AdviceMgt_LC.PostReceiveTransfer(Rec."No.");
                    end;
                }
                action("Finish Advice")
                {
                    ApplicationArea = All;
                    Caption = 'Finish Advice';
                    Tooltip = 'Finish Advice';
                    Image = Close;

                    trigger OnAction()
                    var
                        AdviceMgt_LC: Codeunit "BET FN Advice Mgt";
                        FinishAdviceQst: Label 'Would you like to finish the advice?';
                    begin
                        if not Confirm(FinishAdviceQst) then
                            exit;

                        Clear(AdviceMgt_LC);
                        //BEDAV DAN 22.11.16..
                        AdviceMgt_LC.FinishAdvice(Rec, false);
                        //AdviceMgt_LC.FinishAdvice(Rec);
                        //..BEDAV DAN 22.11.16
                        CurrPage.Close();
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Post (Qty. to ship)_Promoted"; "Post (Qty. to ship)")
                {
                }
                actionref("Finish Advice_Promoted"; "Finish Advice")
                {
                }
                actionref("Create Whs. Receipt_Promoted"; "Create Whs. Receipt")
                {
                }
                actionref("Create Whse Request_Promoted"; "Create Whse Request")
                {
                }
                actionref("Whse. Receipt Lines_Promoted"; "Whse. Receipt Lines")
                {
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        CommentsExists_G := SetCommentExists(Rec);
    end;

    trigger OnAfterGetRecord()
    begin
        SetFieldProperties();
    end;

    trigger OnInit()
    begin
        CurrencyCodeEditable := true;
        VendorInvoiceNoEditable := true;
        BuyFromVendorNameEditable := true;
        BuyFromVendorNoEditable := true;
        VendorShipmentNoEditable := true;
        LocationCodeEditable := true;
    end;

    var
        CommentsExists_G: Boolean;
        [InDataSet]
        LocationCodeEditable: Boolean;
        [InDataSet]
        VendorShipmentNoEditable: Boolean;
        [InDataSet]
        BuyFromVendorNoEditable: Boolean;
        [InDataSet]
        BuyFromVendorNameEditable: Boolean;
        [InDataSet]
        VendorInvoiceNoEditable: Boolean;
        [InDataSet]
        CurrencyCodeEditable: Boolean;

    procedure SetFieldProperties()
    begin
        if not Rec."Automatically created" then begin
            LocationCodeEditable := false;
            VendorShipmentNoEditable := true;
            BuyFromVendorNoEditable := true;
            BuyFromVendorNameEditable := true;
            VendorInvoiceNoEditable := true;
            CurrencyCodeEditable := true;
        end else begin
            LocationCodeEditable := false;
            VendorShipmentNoEditable := false;
            BuyFromVendorNoEditable := false;
            BuyFromVendorNameEditable := false;
            VendorInvoiceNoEditable := false;
            CurrencyCodeEditable := false;
        end;
    end;

    procedure SetCommentExists(AdviceHeader_PT: Record "BET FN Advice Header"): Boolean
    var
        AdviceLine_LT: Record "BET FN Advice Line";
        PurchCommentLine_LT: Record "Purch. Comment Line";
    begin
        AdviceLine_LT.Reset();
        AdviceLine_LT.SetRange("Document No.", AdviceHeader_PT."No.");
        if AdviceLine_LT.Find('-') then begin
            repeat
                PurchCommentLine_LT.Reset();
                PurchCommentLine_LT.SetRange("Document Type", PurchCommentLine_LT."Document Type"::Order);
                PurchCommentLine_LT.SetRange("No.", AdviceLine_LT."Source No.");
                PurchCommentLine_LT.SetRange("Document Line No.", 0);
                if not PurchCommentLine_LT.IsEmpty() then
                    exit(true);
            until AdviceLine_LT.Next() = 0;
        end;
    end;

    local procedure ExpectedReceiptDateOnAfterVali()
    begin
        CurrPage.Update();
    end;
}

