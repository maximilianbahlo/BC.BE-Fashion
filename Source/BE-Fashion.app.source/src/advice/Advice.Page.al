page 5232557 Advice
{
    // BEDAV bf SF 09.03.16 neue Fkt.Wareneingang erstellen,Lagerbewegung erstellen
    // BEDAV FD 18.03.16 Action zum Aufruf von Wareneingangszeilen
    // BEDAV DAN 22.11.16 Parameter für FinishAdvice ergänzt

    Caption = 'Advice';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "Advice Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    Importance = Promoted;

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                    Editable = BuyfromVendorNoEditable;
                    Importance = Promoted;
                }
                field("Buy-from Vendor Name"; "Buy-from Vendor Name")
                {
                    Editable = BuyFromVendorNameEditable;
                    Importance = Promoted;
                }
                field("Currency Code"; "Currency Code")
                {
                    Editable = CurrencyCodeEditable;
                }
                field("Location Code"; "Location Code")
                {
                    Editable = LocationCodeEditable;
                    Importance = Promoted;
                }
                field("Vendor Shipment No."; "Vendor Shipment No.")
                {
                    Editable = VendorShipmentNoEditable;
                }
                field("Vendor Invoice No."; "Vendor Invoice No.")
                {
                    Editable = VendorInvoiceNoEditable;
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("Created by User"; "Created by User")
                {
                }
                field("Expected Receipt Date"; "Expected Receipt Date")
                {
                    Importance = Promoted;

                    trigger OnValidate()
                    begin
                        ExpectedReceiptDateOnAfterVali();
                    end;
                }
                field("Automatically created"; "Automatically created")
                {
                    Editable = false;
                }
                field("Target Location Code"; "Target Location Code")
                {
                }
                field("Transf. posted to targ. loc."; "Transf. posted to targ. loc.")
                {
                    Editable = false;
                }
                field("Order Type (variable)"; "Order Type (variable)")
                {
                    Editable = false;
                }
                field("Purchaser Code"; "Purchaser Code")
                {
                }
                field("Purchaser Name"; "Purchaser Name")
                {
                }
                field("First Order No."; "First Order No.")
                {
                    Editable = false;
                }
                group(Information)
                {
                    Caption = 'Information';
                    field(Quantity; Quantity)
                    {
                    }
                    field("Qty. Outstanding"; "Qty. Outstanding")
                    {
                    }
                    field("Quantity Received"; "Quantity Received")
                    {
                    }
                    field(Canceled; Canceled)
                    {
                        Editable = false;
                    }
                    field("Cancel Date"; "Cancel Date")
                    {
                        Editable = false;
                    }
                    field("Canceled by"; "Canceled by")
                    {
                        Editable = false;
                    }
                }
            }
            group("Advice Information")
            {
                Caption = 'Advice Information';
                field("Transport Method"; "Transport Method")
                {
                }
                field("Transport Method Desc."; "Transport Method Desc.")
                {
                }
                field("Transport Reference"; "Transport Reference")
                {
                }
                field("Est. Time of Departure ETD"; "Est. Time of Departure ETD")
                {
                }
                field("Port of Departure"; "Port of Departure")
                {
                }
                field("Estimated Time of Arrival ETA"; "Estimated Time of Arrival ETA")
                {
                }
                field("Port of Arrival"; "Port of Arrival")
                {
                }
                field("Container Type"; "Container Type")
                {
                }
                field("Bill of Lading No."; "Bill of Lading No.")
                {
                }
                field("Container No."; "Container No.")
                {
                }
                field("No. of Boxes"; "No. of Boxes")
                {
                }
                field("Type of shipment"; "Type of shipment")
                {
                }
                field("Unit Volume"; "Unit Volume")
                {
                }
                field(Weight; Weight)
                {
                }
                field("Customs Registration No."; "Customs Registration No.")
                {
                }
            }
            part(SubLines; "Advice Lines Subform")
            {
                SubPageLink = "Document No." = FIELD("No.");
            }
        }
        area(factboxes)
        {
            systempart(Control5079210; Links)
            {
                Visible = false;
            }
            systempart(Control5079209; Notes)
            {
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
                    Caption = 'Posted Advices';
                    Image = PostedReceipts;
                    RunObject = Page "Posted Advice List";
                    RunPageLink = "Source Advice No." = FIELD("No.");
                }
                action("Whse. Receipt Lines")
                {
                    Caption = 'Whse. Receipt Lines';
                    Image = ReceiptLines;
                    Promoted = true;
                    PromotedCategory = Process;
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
                    Caption = 'Create Whs. Receipt';
                    Image = CreateWhseLoc;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        AdviceMgt_LC: Codeunit "Advice Mgt.";
                    begin
                        Clear(AdviceMgt_LC);
                        AdviceMgt_LC.CreateWhsReceiptFromAdviceOrder(Rec, true);
                    end;
                }
                action("Canceled Advice")
                {
                    Caption = 'Canceled Advice';
                    Image = Cancel;

                    trigger OnAction()
                    var
                        AdviceMgt_LC: Codeunit "Advice Mgt.";
                    begin
                        Clear(AdviceMgt_LC);
                        AdviceMgt_LC.UndoReceiptFromAdvice(Rec);
                    end;
                }
                action("Lagerbewegung erstellen")
                {
                    Caption = 'Lagerbewegung erstellen';
                    Image = Warehouse;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        AdviceMgt_LC: Codeunit "Advice Mgt.";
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
                    Caption = 'Post (Qty. to ship)';
                    Image = Post;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'F9';

                    trigger OnAction()
                    var
                        AdviceMgt_LC: Codeunit "Advice Mgt.";
                        PostToTargetLocQst: Label 'Would you like to post to target location?';
                    begin
                        if not Confirm(PostToTargetLocQst) then
                            exit;

                        AdviceMgt_LC.PostReceiveTransfer("No.");
                    end;
                }
                action("Finish Advice")
                {
                    Caption = 'Finish Advice';
                    Image = Close;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        AdviceMgt_LC: Codeunit "Advice Mgt.";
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

    [Scope('OnPrem')]
    procedure SetFieldProperties()
    begin
        if not "Automatically created" then begin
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

    [Scope('OnPrem')]
    procedure SetCommentExists(AdviceHeader_PT: Record "Advice Header"): Boolean
    var
        AdviceLine_LT: Record "Advice Line";
        PurchCommentLine_LT: Record "Purch. Comment Line";
    begin
        AdviceLine_LT.Reset();
        AdviceLine_LT.SetRange("Document No.", AdviceHeader_PT."No.");
        if AdviceLine_LT.Find('-') then
            repeat
                PurchCommentLine_LT.Reset();
                PurchCommentLine_LT.SetRange("Document Type", PurchCommentLine_LT."Document Type"::Order);
                PurchCommentLine_LT.SetRange("No.", AdviceLine_LT."Source No.");
                PurchCommentLine_LT.SetRange("Document Line No.", 0);
                if not PurchCommentLine_LT.IsEmpty() then
                    exit(true);
            until AdviceLine_LT.Next() = 0;
    end;

    local procedure ExpectedReceiptDateOnAfterVali()
    begin
        CurrPage.Update();
    end;
}

