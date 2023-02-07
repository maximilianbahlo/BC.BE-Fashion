page 5594065 "BET FN Whse. Cockpit Shpts."
{
    Caption = 'Whse. Shipments';
    Editable = false;
    PageType = ListPart;
    SourceTable = "Warehouse Shipment Header";

    layout
    {
        area(content)
        {
            field(Control5079248; Rec.GetFilters)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Filters.';
                CaptionClass = Format(Rec.GetFilters);
                Editable = false;
                ShowCaption = false;
                Style = Unfavorable;
                StyleExpr = true;
            }
            repeater(Group)
            {
                field(No; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No.';
                    Editable = false;
                    StyleExpr = LineStyle_G;
                }
                field(AllocationDocumentNo; Rec."BET FN Allocation Document No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Allocation Document No.';
                    Editable = false;
                    StyleExpr = LineStyle_G;
                }
                field(ExternalDocumentNo; Rec."External Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the External Document No.';
                    Editable = false;
                    StyleExpr = LineStyle_G;
                }
                field(PickingType; Rec."BET FN Picking Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Picking Type.';
                    StyleExpr = LineStyle_G;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Status.';
                    StyleExpr = LineStyle_G;
                }
                field(DocumentStatus; Rec."Document Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Document Status.';
                    StyleExpr = LineStyle_G;
                }
                field(ShipmentDate; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Shipment Date.';
                    Editable = false;
                    StyleExpr = LineStyle_G;
                }
                field(SourceNo; Rec."BET FN Source No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Source No..';
                    Editable = false;
                    StyleExpr = LineStyle_G;
                }
                field(ShipmentMethodCode; Rec."Shipment Method Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Shipment Method Code.';
                    Editable = false;
                    StyleExpr = LineStyle_G;
                    Visible = false;
                }
                field(ShippingAgentName; Rec."BET FN Shipping Agent Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Shipping Agent Name.';
                    StyleExpr = LineStyle_G;
                    Editable = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                    ObsoleteTag = '21.1';
                }
                field(ShippingAgentServiceCode; Rec."Shipping Agent Service Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Shipping Agent Service Code.';
                    StyleExpr = LineStyle_G;
                }
                field(CommentCustomer; Rec."BET FN Comment Customer")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Comment Customer.';
                    StyleExpr = LineStyle_G;
                }
                field(DestinationNo; Rec."BET FN Destination No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Destination No..';
                    Editable = false;
                    StyleExpr = LineStyle_G;
                }
                field(ShipToName; Rec."BET FN Ship to Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ship-to Name.';
                    StyleExpr = LineStyle_G;
                }
                field(ShipToAddress; Rec."BET FN Ship to Address")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ship-to Address.';
                    StyleExpr = LineStyle_G;
                }
                field(ShipToCity; Rec."BET FN Ship to City")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ship-to City.';
                    StyleExpr = LineStyle_G;
                }
                field(ShipToPostCode; Rec."BET FN Ship To Posting Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ship-to Post Code.';
                    StyleExpr = LineStyle_G;
                }
                field(ShipToCountryRegionCode; Rec."BET FN Ship To Cntry Rgn Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ship-to Country/Region Code.';
                    StyleExpr = LineStyle_G;
                }
                field(NoOfLines; Rec."BET FN No of Lines")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No. of Lines.';
                    StyleExpr = LineStyle_G;
                    Editable = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                    ObsoleteTag = '21.1';
                }
                field(TotalQuantityOutstanding; Rec."BET FN Total Quantity Outstd")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Total Quantity Outstanding.';
                    StyleExpr = LineStyle_G;
                }
                field(TotalAmountLCY; Rec."BET FN Total Amount LCY")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Total Amount (LCY).';
                    Editable = false;
                    StyleExpr = LineStyle_G;
                }
                field(PickinglistPrinted; Rec."BET FN Picking List Printed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Pickinglist Printed.';
                }
                field(NoPrinted; Rec."BET FN No Printed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No. Printed.';
                    Editable = false;
                    StyleExpr = LineStyle_G;
                }
                field(PrepaymentNecessary; Rec."BET FN Prepayment Necessary")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Prepayment Necessary.';
                }
                field(PrepaymentInvoicePosted; Rec."BET FN Prepayment Invoice Pstd")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Prepayment Invoice Posted.';
                }
                field(PrepaymentInvoiceNo; Rec."BET FN Prepayment Invoice No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Prepayment Posted Invoice No..';
                    StyleExpr = LineStyle_G;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(SourceDocument)
            {
                ApplicationArea = All;
                Caption = '&Source Document';
                ToolTip = 'Source Document.';
                Image = SourceDocLine;

                trigger OnAction()
                begin
                    WMSManagement_GC.ShowSourceDocCard(Rec."BET FN Source Type", Rec."BET FN Source Subtype", Rec."BET FN Source No");
                end;
            }
            action(OpenDocument)
            {
                ApplicationArea = All;
                Caption = 'Open Document';
                ToolTip = 'Open Document.';
                Image = Document;
                RunObject = Page "Warehouse Shipment";
                RunPageLink = "No." = field("No.");
                ShortCutKey = 'Ctrl+W';
            }
            group(Functions)
            {
                Caption = 'F&unctions';
                Image = "Action";
                action(ReleaseSelected2)
                {
                    ApplicationArea = All;
                    Caption = 'Re&lease (Selected)';
                    ToolTip = 'Re&lease (Selected).';
                    Image = ReleaseDoc;

                    trigger OnAction()
                    begin
                        ReleaseSelected();
                    end;
                }
                action(ReopenSelected2)
                {
                    ApplicationArea = All;
                    Caption = 'Re&open (Selected)';
                    ToolTip = 'Re&open (Selected).';
                    Image = ReOpen;

                    trigger OnAction()
                    begin
                        ReopenSelected();
                    end;
                }
                action(AssignWhseEmployeeSelection)
                {
                    ApplicationArea = All;
                    Caption = 'Assign Whse. Employee (Selection)';
                    ToolTip = 'Assign Whse. Employee (Selection).';
                    Image = Employee;

                    trigger OnAction()
                    begin
                        AssigningWhseEmployee();
                    end;
                }
                action(PrintPickingDocumentsSelection)
                {
                    ApplicationArea = All;
                    Caption = 'Print Picking Documents (Selection)';
                    ToolTip = 'Print Picking Documents (Selection).';
                    Image = CreateInventoryPickup;

                    trigger OnAction()
                    begin
                        PrintPickingDoc();
                    end;
                }
                action(CreatePickingSelection)
                {
                    ApplicationArea = All;
                    Caption = 'Create Picking (Selection)';
                    ToolTip = 'Create Picking (Selection).';
                    Image = PickWorksheet;

                    trigger OnAction()
                    begin
                        AssigningPickOrder();
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetLineStyle();
    end;

    var
        WMSManagement_GC: Codeunit "WMS Management";
        ReleaseWhseShptDoc_GC: Codeunit "Whse.-Shipment Release";
        LineStyle_G: Text;
        ReleaseWhseShipments_Qst: Label 'Do you really want to release %1 warehouse shipments?', Comment = '%1 = WhseShipmentHeader_LT.Count'; //'Wollen Sie %1 Warenausgänge wirklich freigeben?';
        PrintPickingSlips_Qst: Label 'Do you really want to print picking slips for %1 selected warehouse shipments?', Comment = '%1 = WhsShipHeader_LT.Count'; //'Wollen Sie wirklich Kommissionierscheine für die %1 ausgewählten Warenausgänge drucken?';
        AssignWhseEmployee_Qst: Label 'Do you really want to assign a new warehouse employee to %1 warehouse shipments?', Comment = '%1 = TotalSelected_L'; //'Wollen Sie den %1 Warenausgängen wirklich einen neuen Lagermitarbeiter zuweisen?';
        WhseEmployeeAssigned_Lbl: Label '%1 of %2 warehouse shipments has been assigned to warehouse employee %3.', Comment = '%1 = TotalAssigned_L, %2 = TotalSelected_L, %3 = WarehouseEmployee_LT."User ID"'; //'%1 von %2 Warenausgängen wurde der Lagermitarbeiter %3 zugewiesen.';
        WhseEmployeeRemoved_Lbl: Label 'The warehouse employee was removed from %1 of %2 warehouse shipments.', Comment = '%1 = TotalAssigned_L, %2 = TotalSelected_L'; //'Aus %1 von %2 Warenausgängen wurde der Lagermitarbeiter entfernt.';
        AssignShipmentsToPickOrder_Qst: Label 'Do you really want to assign %1 warehouse shipments to the pick orders of the scan logistics?', Comment = '%1 = TotalSelected_L'; //'Wollen Sie die %1 Warenausgänge wirklich den Pickaufträgen der Scanlogistik zuweisen?';
        ShipmentsAssigned_Lbl: Label '%1 of %2 warehouse shipments were assigned to scan logistics.', Comment = '%1 = TotalAssigned_L, %2 = TotalSelected_L'; //'%1 von %2 Warenausgänge wurde der Scanlogistik zugewiesen.';

    local procedure SetLineStyle()
    var
        Location_LT: Record Location;
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
        RegisteredWhseActivityLine_LT: Record "Registered Whse. Activity Line";
    begin
        LineStyle_G := 'Standard';

        if Location_LT.Get(Rec."Location Code") then
            if Location_LT."Require Pick" then begin
                WarehouseActivityLine_LT.Reset();
                WarehouseActivityLine_LT.SetCurrentKey("Whse. Document No.", "Whse. Document Type", "Activity Type");
                WarehouseActivityLine_LT.SetRange("Activity Type", WarehouseActivityLine_LT."Activity Type"::Pick);
                WarehouseActivityLine_LT.SetRange("Whse. Document Type", WarehouseActivityLine_LT."Whse. Document Type"::Shipment);
                WarehouseActivityLine_LT.SetRange("Whse. Document No.", Rec."No.");
                if WarehouseActivityLine_LT.IsEmpty then
                    LineStyle_G := 'Attention'
                else begin
                    RegisteredWhseActivityLine_LT.Reset();
                    RegisteredWhseActivityLine_LT.SetCurrentKey("Whse. Document No.", "Whse. Document Type", "Activity Type");
                    RegisteredWhseActivityLine_LT.SetRange("Activity Type", RegisteredWhseActivityLine_LT."Activity Type"::Pick);
                    RegisteredWhseActivityLine_LT.SetRange("Whse. Document Type", RegisteredWhseActivityLine_LT."Whse. Document Type"::Shipment);
                    RegisteredWhseActivityLine_LT.SetRange("Whse. Document No.", Rec."No.");
                    if not RegisteredWhseActivityLine_LT.IsEmpty then
                        LineStyle_G := 'Favorable'
                    else
                        LineStyle_G := 'StandardAccent';
                end;
            end else
                if not Rec."BET FN Picking List Printed" then
                    LineStyle_G := 'Attention'
                else
                    LineStyle_G := 'Ambiguous';

        if Rec."Shipment Date" < WorkDate() then
            LineStyle_G := 'Unfavorable';
    end;

    procedure UpdateFilters(LocationCode_P: Code[10]; AllocDoc_P: Code[20])
    var
        FilterAllocDoc_L: Text;
    begin
        FilterAllocDoc_L := Rec.GetFilter(Rec."BET FN Allocation Document No");
        Rec.FilterGroup(2);
        if (LocationCode_P <> Rec.GetFilter("Location Code"))
            or (AllocDoc_P <> FilterAllocDoc_L)
        then begin
            Rec.Reset();
            Rec.FilterGroup(2);
            Rec.SetFilter("Location Code", LocationCode_P);
            Rec.FilterGroup(0);
            Rec.SetFilter(Rec."BET FN Allocation Document No", AllocDoc_P);
        end;
        Rec.FilterGroup(0);

        if Rec.FindFirst() then;

        CurrPage.Update(false);
    end;

    procedure GetFilteredRecord(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    begin
        WarehouseShipmentHeader_PT.Reset();
        WarehouseShipmentHeader_PT.CopyFilters(Rec);
    end;

    procedure AssigningWhseEmployee()
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
    begin
        WarehouseShipmentHeader_LT.Reset();
        CurrPage.SetSelectionFilter(WarehouseShipmentHeader_LT);
        UpdateWhseEmployee(WarehouseShipmentHeader_LT);

        CurrPage.Update(false);
    end;

    procedure UpdateWhseEmployee(var WarehouseShipmentHeader_RPT: Record "Warehouse Shipment Header")
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        WarehouseShipmentHeader2_LT: Record "Warehouse Shipment Header";
        WarehouseEmployee_LT: Record "Warehouse Employee";
        TotalSelected_L: Integer;
        TotalAssigned_L: Integer;
        RemoveExistingEntries_Qst: Label 'No warehouse employee was selected.\Do you want to remove existing entries in field %1?', Comment = '%1 = WarehouseShipmentHeader_RPT.FieldCaption("Assigned User ID")'; //'Es wurde kein Lagermitarbeiter ausgewählt.\Sollen vorhandene Einträge im Feld %1 entfernt werden?';
    begin
        TotalSelected_L := WarehouseShipmentHeader_RPT.Count;
        if not Confirm(AssignWhseEmployee_Qst, false, TotalSelected_L) then
            exit;

        if not WarehouseShipmentHeader_RPT.FindSet(true, false) then
            exit;

        Commit();
        WarehouseEmployee_LT.SetRange("Location Code", WarehouseShipmentHeader_RPT."Location Code"); //Lagerort aller Zeilen indentisch
        if not (Page.RunModal(0, WarehouseEmployee_LT) = Action::LookupOK) then begin
            if Confirm(RemoveExistingEntries_Qst, false, WarehouseShipmentHeader_RPT.FieldCaption("Assigned User ID")) then begin
                repeat
                    if WarehouseShipmentHeader_RPT."Document Status" = WarehouseShipmentHeader_LT."Document Status"::" " then begin
                        WarehouseShipmentHeader2_LT := WarehouseShipmentHeader_RPT;
                        WarehouseShipmentHeader2_LT."Assigned User ID" := '';
                        WarehouseShipmentHeader2_LT.Modify();
                        TotalAssigned_L := TotalAssigned_L + 1;
                    end;
                until WarehouseShipmentHeader_RPT.Next() = 0;
                Message(WhseEmployeeRemoved_Lbl, TotalAssigned_L, TotalSelected_L);
            end else
                Error('');
            exit;
        end;

        repeat
            if WarehouseShipmentHeader_RPT."Document Status" = WarehouseShipmentHeader_LT."Document Status"::" " then begin
                WarehouseShipmentHeader2_LT := WarehouseShipmentHeader_RPT;
                WarehouseShipmentHeader2_LT.Validate("Assigned User ID", WarehouseEmployee_LT."User ID");
                WarehouseShipmentHeader2_LT.Modify();
                TotalAssigned_L := TotalAssigned_L + 1;
            end;
        until WarehouseShipmentHeader_RPT.Next() = 0;

        Message(WhseEmployeeAssigned_Lbl, TotalAssigned_L, TotalSelected_L, WarehouseEmployee_LT."User ID");
    end;

    procedure ReleaseSelected()
    var
        WhseShipmentHeader_LT: Record "Warehouse Shipment Header";
    begin
        WhseShipmentHeader_LT.Reset();
        CurrPage.SetSelectionFilter(WhseShipmentHeader_LT);

        if not Confirm(ReleaseWhseShipments_Qst, false, WhseShipmentHeader_LT.Count) then
            exit;

        if WhseShipmentHeader_LT.FindSet(true, false) then
            repeat
                if WhseShipmentHeader_LT.Status = WhseShipmentHeader_LT.Status::Open then
                    ReleaseWhseShptDoc_GC.Release(WhseShipmentHeader_LT);
                Commit();
            until WhseShipmentHeader_LT.Next() = 0;

        CurrPage.Update(false);
    end;

    procedure ReopenSelected()
    var
        WhseShipmentHeader_LT: Record "Warehouse Shipment Header";
    begin
        WhseShipmentHeader_LT.Reset();
        CurrPage.SetSelectionFilter(WhseShipmentHeader_LT);
        if WhseShipmentHeader_LT.FindSet(true, false) then
            repeat
                ReleaseWhseShptDoc_GC.Reopen(WhseShipmentHeader_LT);
                Commit();
            until WhseShipmentHeader_LT.Next() = 0;

        CurrPage.Update(false);
    end;

    procedure PrintPickingDoc()
    var
        WhsShipHeader_LT: Record "Warehouse Shipment Header";
        PickingDocument_LR: Report "BET FN Picking Document FN";
    begin
        WhsShipHeader_LT.Reset();
        CurrPage.SetSelectionFilter(WhsShipHeader_LT);

        if not Confirm(PrintPickingSlips_Qst, false, WhsShipHeader_LT.Count) then
            exit;

        Clear(PickingDocument_LR);
        PickingDocument_LR.SetTableView(WhsShipHeader_LT);
        PickingDocument_LR.RunModal();

        CurrPage.Update(false);
    end;

    procedure AssigningPickOrder()
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        TotalSelected_L: Integer;
        TotalAssigned_L: Integer;
    begin
        WarehouseShipmentHeader_LT.Reset();
        CurrPage.SetSelectionFilter(WarehouseShipmentHeader_LT);

        TotalSelected_L := WarehouseShipmentHeader_LT.Count;
        if not Confirm(AssignShipmentsToPickOrder_Qst, false, TotalSelected_L) then
            exit;

        if not WarehouseShipmentHeader_LT.FindSet(true, false) then
            exit;

        repeat
            WarehouseShipmentLine_LT.Reset();
            WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_LT."No.");
            if WarehouseShipmentLine_LT.FindSet() then begin
                Clear(ReleaseWhseShptDoc_GC);
                if WarehouseShipmentHeader_LT.Status = WarehouseShipmentHeader_LT.Status::Open then
                    ReleaseWhseShptDoc_GC.Release(WarehouseShipmentHeader_LT);
                WarehouseShipmentLine_LT.SetHideValidationDialog(true);
                WarehouseShipmentLine_LT.CreatePickDoc(WarehouseShipmentLine_LT, WarehouseShipmentHeader_LT);
            end;
        until WarehouseShipmentHeader_LT.Next() = 0;

        Message(ShipmentsAssigned_Lbl, TotalAssigned_L, TotalSelected_L);

        CurrPage.Update(false);
    end;
}

