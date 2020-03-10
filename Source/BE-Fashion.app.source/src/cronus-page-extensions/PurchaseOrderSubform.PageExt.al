pageextension 5079402 "Purchase Order Subform Ext" extends "Purchase Order Subform"
{
    layout
    {
        modify(Control1)
        {
            FreezeColumn = "No.";
        }

        addafter("No.")
        {
            field("No. 2"; "No. 2")
            {
            }
            field("Vendor Item No."; "Vendor Item No.")
            {
                trigger OnValidate()
                begin
                    CurrPage.SaveRecord();
                end;
            }
        }

        addafter("Variant Code")
        {
            field(Colour; Colour)
            {

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field("Colour Description"; "Colour Description")
            {
            }
            field("Size Run"; "Size Run")
            {

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field(Size; Size)
            {

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field("EAN-Code"; "EAN-Code")
            {
            }
        }

        addafter("Quantity Invoiced")
        {
            field("Qty. to overship"; "Qty. to overship")
            {
            }
            field("Qty. overshipped"; "Qty. overshipped")
            {
            }
        }

        modify("Qty. to Assign")
        {
            BlankZero = true;
        }

        addafter("Job Line Disc. Amount (LCY)")
        {
            field("Advertised Quantity"; "Advertised Quantity")
            {
                Visible = false;
            }
            field("Lot Code"; "Lot Code")
            {
                Visible = false;

                trigger OnValidate()
                begin
                    CurrPage.Update(true);
                end;
            }
            field("Lot Quantity"; "Lot Quantity")
            {
                Visible = false;

                trigger OnValidate()
                begin
                    CurrPage.Update(true);
                end;
            }
            field("Lot Quantity (Base)"; "Lot Quantity (Base)")
            {
                Visible = false;
            }
            field("Order Season"; "Order Season")
            {
                Visible = false;
            }
            field(Season; Season)
            {
                Visible = false;
            }
            field(Brand; Brand)
            {
            }
            field("Sales Zone"; "Sales Zone")
            {
                Visible = false;
            }
            field("Campaign No."; "Campaign No.")
            {
                Visible = false;
            }
            field("Item Category Code"; "Item Category Code")
            {
            }
            field("Posting Group"; "Posting Group")
            {
            }
            field("Vendor Colour Code"; "Vendor Colour Code")
            {
                Visible = ShowVendorColours_G;
            }
            field("Vendor Colour Description"; "Vendor Colour Description")
            {
                Visible = ShowVendorColours_G;
            }
            field("Label Type"; "Label Type")
            {
                Visible = false;
            }
            field("Ident Numbers Type"; "Ident Numbers Type")
            {
                Visible = false;
            }
            field("Component Price (LCY)"; "Component Price (LCY)")
            {
                Visible = false;
            }
            field("Overhead Rate"; "Overhead Rate")
            {
                Visible = false;
            }
            field("Gross Sales Price (LCY)"; "Gross Sales Price (LCY)")
            {
            }
            field("Label Price (LCY)"; "Label Price (LCY)")
            {
            }
            field("Gross Sales Profit %"; "Gross Sales Profit %")
            {
            }
            field(Canceled; Canceled)
            {
            }
            field("Cancel Date"; "Cancel Date")
            {
            }
            field("Canceled Quantity"; "Canceled Quantity")
            {
                BlankZero = true;
            }
            field(Canceled_; Canceled)
            {
                Visible = false;
            }
            field(Cancel_Date; "Cancel Date")
            {
                Visible = false;
            }
            field(CanceledQuantity; "Canceled Quantity")
            {
                Visible = false;
            }
            field("Cancel Reason Code"; "Cancel Reason Code")
            {
                Visible = false;
            }
        }

        modify("Promised Receipt Date")
        {
            Visible = false;
        }

        modify("Planned Receipt Date")
        {
            Visible = false;
        }

        addafter("Expected Receipt Date")
        {
            field("Shipment Date Ex Work"; "Shipment Date Ex Work")
            {
            }
        }

        addafter("Lead Time Calculation")
        {
            field("Component Providing Date"; "Component Providing Date")
            {
                Editable = false;
            }
        }
    }

    actions
    {
        addafter(SelectMultiItems)
        {
            action(Matrix)
            {
                Caption = 'Matrix';
                Image = ShowMatrix;
                ShortCutKey = 'Alt+F7';

                trigger OnAction()
                begin
                    CallPurchaseLineMatrix(false, true);
                end;
            }
        }

        addafter("Item Tracking Lines")
        {
            action(DocCommissionLines)
            {
                Caption = 'Commission Lines';
                Image = WageLines;
                RunObject = Page "Document Commission Lines";
                RunPageLink = Type = CONST(Purchase),
                                  "Document Type" = FIELD("Document Type"),
                                  "Document No." = FIELD("Document No."),
                                  "Document Line No." = FIELD("Line No.");
                RunPageMode = View;
            }
        }

        addlast("&Line")
        {
            action("Ident Reservation Entries")
            {
                Caption = 'Ident Reservation Entries';
                Image = ReservationLedger;

                trigger OnAction()
                begin
                    ShowIDNREntries();
                end;
            }
            action("New Vendor Item with old Vendor Item No.")
            {
                Caption = 'New Vendor Item with old Vendor Item No.';
                Image = NewItem;

                trigger OnAction()
                begin
                    DefNewVendorItem();
                end;
            }
            action("Component Lines")
            {
                Caption = 'Component Lines';
                Image = ItemLines;
                RunObject = Page "Purchase Component Lines List";
                RunPageLink = "Document Type" = FIELD("Document Type"),
                                  "Document No." = FIELD("Document No."),
                                  "Document Line No." = FIELD("Line No.");
                RunPageView = SORTING("Document Type", "Document No.", "Document Line No.", "Line No.");
            }
        }

        addfirst("F&unctions")
        {
            action("Get items from quote")
            {
                Caption = 'Get items from quote';
                Image = Quote;
                ShortCutKey = 'Shift+F11';

                trigger OnAction()
                begin
                    GetOrderLines_FN(Rec);
                end;
            }
        }

        addafter("Insert Ext. Texts")
        {
            action(InsertAdvancedTexts)
            {
                Caption = 'Insert Advanced Texts';
                Image = Text;

                trigger OnAction()
                var
                    AdvancedTextMgt_LC: Codeunit "Advanced Text Mgt.";
                    RecRef_LRR: RecordRef;
                begin
                    CurrPage.SaveRecord();
                    RecRef_LRR.GetTable(Rec);
                    AdvancedTextMgt_LC.InsertAdvancedTexts(RecRef_LRR, false, FieldNo("No."), true);
                end;
            }
            action(EditAdvancedTexts)
            {
                Caption = 'Edit Advanced Texts';
                Image = LotInfo;

                trigger OnAction()
                var
                    AdvancedTextMgt_LC: Codeunit "Advanced Text Mgt.";
                    RecRef_LRR: RecordRef;
                begin
                    RecRef_LRR.GetTable(Rec);
                    AdvancedTextMgt_LC.EditAdvancedText(RecRef_LRR, false);
                end;
            }
        }

        addlast("F&unctions")
        {
            action("Create Item")
            {
                Caption = 'Create Item';
                Image = NewItemNonStock;

                trigger OnAction()
                begin
                    CreateItem();
                end;
            }
            action("Matrix Prefacing")
            {
                Caption = 'Matrix Prefacing';
                Ellipsis = true;
                Image = CalculateLines;
                ShortCutKey = 'Alt+F7';

                trigger OnAction()
                begin
                    MatrixOpenPrefacing();
                end;
            }
            action("Stock Receipt Matrix")
            {
                Caption = 'Stock Receipt Matrix';
                Ellipsis = true;
                Enabled = false;
                Image = CalculateLines;
                ShortCutKey = 'Alt+F8';
                Visible = false;

                trigger OnAction()
                begin
                    MatrixOpenStockReceipt();
                end;
            }
            action("Activate cancel")
            {
                Caption = 'Activate cancel';
                Image = Start;

                trigger OnAction()
                begin
                    CancelSelectedLines(true);
                end;
            }
            action("Deactivate cancel")
            {
                Caption = 'Deactivate cancel';
                Image = Stop;

                trigger OnAction()
                begin
                    CancelSelectedLines(false);
                end;
            }
        }
    }

    var
        [InDataSet]
        ShowVendorColours_G: Boolean;

    [Scope('OnPrem')]
    procedure CreateItem()
    var
        Item_LT: Record Item;
        CreateItemProc_LC: Codeunit "Create Items from Order";
        CreateItemCardQst: Label 'Create Item-Card now ?';
    begin
        CurrPage.SaveRecord();
        if (Type <> Type::Item) then
            exit;
        if ("No." <> '') then
            Item_LT.Get("No.")
        else begin
            TestField("Size Run");
            TestField(Colour);
            if Confirm(CreateItemCardQst, true) then begin
                CurrPage.SaveRecord();
                CreateItemProc_LC.CreateItemFromOrderLine(Rec);
                Clear(CreateItemProc_LC);
                CurrPage.Update();
                Commit();
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure MatrixOpenPrefacing()
    var
        MatrixLine_LT: Record "Purchase Line Matrix";
        Item_LT: Record Item;
        Vendor_LT: Record Vendor;
        PurchaseLineMatrix_LP: Page "Purchase Line Matrix";
    begin
        // BEDAV USC 16.10.15..
        Vendor_LT.Get("Buy-from Vendor No.");
        MatrixLine_LT.SetVendorColours(Vendor_LT."Use Vendor Colours");
        // ..BEDAV USC 16.10.15

        CreateItem();

        TestField(Type, Type::Item);
        TestField("No.");
        if not Item_LT.Get("No.") then begin
            "No." := '';
            Modify();
        end;

        MatrixLine_LT.CreateLines(Rec, true);
        Commit();
        MatrixLine_LT.SetRange("Document Class", MatrixLine_LT."Document Class"::Purchase);
        MatrixLine_LT.SetRange("Document Type", MatrixLine_LT."Document Type"::Order);
        MatrixLine_LT.SetRange("Document No.", "Document No.");
        MatrixLine_LT.SetFilter("Line Type", '<>%1&<>%2&<>%3', MatrixLine_LT."Line Type"::"Unit Cost",
                                                             MatrixLine_LT."Line Type"::"Gross Sales Price",
                                                             MatrixLine_LT."Line Type"::"Label Price");
        PurchaseLineMatrix_LP.DefPrefacing(Rec, true);
        PurchaseLineMatrix_LP.RunModal();
        CurrPage.Update();  // BEDAV USC
        Clear(PurchaseLineMatrix_LP);
    end;

    [Scope('OnPrem')]
    procedure MatrixOpenStockReceipt()
    var
        MatrixLine_LT: Record "Purchase Line Matrix";
        PurchaseLineMatrix_LP: Page "Purchase Line Matrix";
    begin
        TestField(Type, Type::Item);

        CreateItem();

        TestField("No.");
        MatrixLine_LT.CreateLines(Rec, false);
        Commit();
        MatrixLine_LT.SetRange("Document Class", MatrixLine_LT."Document Class"::Purchase);
        MatrixLine_LT.SetRange("Document Type", MatrixLine_LT."Document Type"::Order);
        MatrixLine_LT.SetRange("Document No.", "Document No.");
        MatrixLine_LT.SetFilter("Line Type", '<>%1&<>%2&<>%3', MatrixLine_LT."Line Type"::"Unit Cost",
                                                             MatrixLine_LT."Line Type"::"Gross Sales Price",
                                                             MatrixLine_LT."Line Type"::"Label Price");

        PurchaseLineMatrix_LP.DefPrefacing(Rec, false);
        PurchaseLineMatrix_LP.RunModal();
        Clear(PurchaseLineMatrix_LP);
    end;

    [Scope('OnPrem')]
    procedure ShowIDNREntries()
    var
        ReservationEntry_LT: Record "Reservation Entry";
    begin
        ReservationEntry_LT.SetFilter("Source Type", '= %1', Database::"Purchase Line");
        ReservationEntry_LT.SetFilter("Source ID", "Document No.");
        ReservationEntry_LT.SetRange("Source Ref. No.", "Line No.");
        case "Document Type" of
            "Document Type"::Quote:
                ReservationEntry_LT.SetRange("Reservation Status", ReservationEntry_LT."Reservation Status"::Prospect);
            "Document Type"::Order:
                ReservationEntry_LT.SetFilter("Reservation Status",
                                              '%1|%2',
                                              ReservationEntry_LT."Reservation Status"::Surplus,
                                              ReservationEntry_LT."Reservation Status"::Reservation);
            "Document Type"::Invoice:
                ReservationEntry_LT.SetRange("Reservation Status", ReservationEntry_LT."Reservation Status"::Prospect);
            "Document Type"::"Return Order":
                ReservationEntry_LT.SetRange("Reservation Status", ReservationEntry_LT."Reservation Status"::Surplus);
            "Document Type"::"Credit Memo":
                ReservationEntry_LT.SetRange("Reservation Status", ReservationEntry_LT."Reservation Status"::Prospect);
        end;
        Page.RunModal(Page::"Ident No. Reservation Entries", ReservationEntry_LT);
    end;

    [Scope('OnPrem')]
    procedure DefNewVendorItem()
    var
        NewVendorItemQst: Label 'New Vendor Item with the same Vendor Item No.?';
    begin
        TestField(Type, Type::Item);
        TestField("No.");
        TestField("Quantity Received", 0);
        if not Confirm(NewVendorItemQst) then
            exit;

        "No." := '';
        Season := "Order Season";
        "Size Run" := '';
        Size := '';
        Colour := '';
        "Statistic Colour Code" := '';  // BEDAV USC 16.10.15
        "Colour Description" := '';
        "EAN-Code" := '';
        "Direct Unit Cost" := 0;
        "Unit Cost (LCY)" := 0;
        Modify();
    end;

    [Scope('OnPrem')]
    procedure CallPurchaseLineMatrix(IsCompleteDocument_P: Boolean; ShowAllColours_P: Boolean)
    var
        PurchaseLineMatrix_LP: Page "Purch. Line Matrix";
    begin
        CreateItem();

        PurchaseLineMatrix_LP.SetPurchaseLine(Rec, IsCompleteDocument_P, ShowAllColours_P);
        PurchaseLineMatrix_LP.RunModal();
    end;

    [Scope('OnPrem')]
    procedure CancelSelectedLines(IsCancel_P: Boolean)
    var
        PurchLine_LT: Record "Purchase Line";
        PurchHeader_LT: Record "Purchase Header";
        CancelReasonCode_LT: Record "Cancel Reason";
        DialogMgt_LC: Codeunit "Dialog Mgt.";
        ActivatingCancelQst: Label 'Activating Cancel for %1 line(s). Continue?', Comment = '%1';
        DeactivatingCancelQst: Label 'Deactivating Cancel for %1 line(s). Continue?', Comment = '%1';
        CancelledTxt: Label 'Canceled...';
    begin
        PurchLine_LT.Reset();
        CurrPage.SetSelectionFilter(PurchLine_LT);
        if PurchLine_LT.FindFirst() then begin
            PurchHeader_LT.Get(PurchLine_LT."Document Type", PurchLine_LT."Document No.");
            PurchHeader_LT.TestField(Status, PurchHeader_LT.Status::Open);

            if IsCancel_P then
                if not (Page.RunModal(Page::"Cancel Reason", CancelReasonCode_LT) = Action::LookupOK) then
                    exit;

            if IsCancel_P then
                if not Confirm(ActivatingCancelQst, false, PurchLine_LT.Count()) then
                    exit
            else
                if not Confirm(DeactivatingCancelQst, false, PurchLine_LT.Count()) then
                    exit;

            PurchLine_LT.FindSet(true, false);
            //BEDAV LT 20.04.15...
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(PurchLine_LT.Count(), CancelledTxt);
            //...BEDAV LT 20.04.15
            repeat
                DialogMgt_LC.UpdateDialog(50); //BEDAV LT 20.04.15
                if IsCancel_P then begin
                    PurchLine_LT.Validate(Canceled, true);
                    if PurchLine_LT."Canceled Quantity" > 0 then begin  //BEDAV LT 20.04.15
                        PurchLine_LT."Cancel Reason Code" := CancelReasonCode_LT.Code;
                        PurchLine_LT."Cancel User" := UserId();
                    end;
                end else begin
                    PurchLine_LT.Validate(Canceled, false);
                    PurchLine_LT."Cancel Reason Code" := '';
                    PurchLine_LT."Cancel User" := '';
                end;

                PurchLine_LT.Modify();
            until PurchLine_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();  //BEDAV LT 20.04.15
        end;
    end;

    [Scope('OnPrem')]
    procedure SetVendorColourVisible(VendorNo_P: Code[20])
    var
        Vendor_LT: Record Vendor;
    begin
        // BEDAV USC 05.11.15...
        if Vendor_LT.Get(VendorNo_P) then
            ShowVendorColours_G := Vendor_LT."Use Vendor Colours";
        // ..BEDAV USC 05.11.15
        CurrPage.Update();  //beterna DAN 15.11.17
    end;

    [Scope('OnPrem')]
    procedure GetOrderLines_FN(PurchaseLine_PT: Record "Purchase Line")
    var
        PurchLinSel_LP: Page "Purchase Lines Selection";
    begin
        Clear(PurchLinSel_LP);
        PurchLinSel_LP.SetValuesFromPurchaseOrderLine(PurchaseLine_PT);
        PurchLinSel_LP.LookupMode(true);
        PurchLinSel_LP.RunModal();
    end;
}
