namespace BeTerna.Fashion.Purchasing.DispoNOSPlanning.Document;
using Microsoft.Inventory.Item;
using Microsoft.Purchases.Document;

page 5594136 "Dispo NOS Header"
{
    ApplicationArea = All;
    Caption = 'Dispo NOS Header';
    PageType = Card;
    SourceTable = "Dispo NOS Header";
    UsageCategory = None;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    Editable = IsEditable;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Status; Rec.Status)
                {
                    Editable = false;
                }
                field("Start Date"; Rec."Start Date")
                {
                    Editable = false;
                }
                field("End Date"; Rec."End Date")
                {
                    Editable = false;
                }
                field("NOS Planning Type"; Rec."NOS Planning Type")
                {
                    Editable = IsEditable;
                    trigger OnValidate()
                    begin
                        NotifyFiltersChanged(Rec.FieldNo("NOS Planning Type"));
                    end;
                }
                field("NOS Period Type"; Rec."NOS Period Type")
                {
                    Editable = IsEditable;
                    trigger OnValidate()
                    begin
                        NotifyFiltersChanged(Rec.FieldNo("NOS Period Type"));
                    end;
                }
                field("Periods Before"; Rec."Periods Before")
                {
                    Importance = Additional;
                    Editable = IsEditable;

                    trigger OnValidate()
                    begin
                        NotifyFiltersChanged(Rec.FieldNo("Periods Before"));
                    end;
                }
                field("Periods After"; Rec."Periods After")
                {
                    Importance = Additional;
                    Editable = IsEditable;

                    trigger OnValidate()
                    begin
                        NotifyFiltersChanged(Rec.FieldNo("Periods After"));
                    end;
                }
                field("Calculation Periods"; Rec."Calculation Periods")
                {
                    Importance = Additional;
                    Editable = IsEditable;
                }
                field("Include Current Period"; Rec."Include Current Period")
                {
                    Importance = Additional;
                    Editable = IsEditable;
                }
                field("Count Zero Periods"; Rec."Count Zero Periods")
                {
                    Importance = Additional;
                    Editable = IsEditable;
                }
                field("Previous Year Mode"; Rec."Previous Year Mode")
                {
                    Importance = Additional;
                    Editable = IsEditable;
                }
                field("Include Transfer Demand"; Rec."Include Transfer Demand")
                {
                    Importance = Additional;
                    Editable = IsEditable;

                    trigger OnValidate()
                    begin
                        NotifyFiltersChanged(Rec.FieldNo("Include Transfer Demand"));
                    end;
                }
                field("NOS Size Key"; Rec."NOS Size Key")
                {
                    Editable = IsEditable;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    Editable = IsEditable;

                    trigger OnValidate()
                    begin
                        NotifyFiltersChanged(Rec.FieldNo("Vendor No."));
                    end;
                }
                field("Vendor Lead Time Calculation"; Rec."Vendor Lead Time Calculation")
                {
                }
                group(Shortfall)
                {
                    Caption = 'Shortfall';
                    field("Coverage (Periods)"; Rec."Coverage (Periods)")
                    {
                    }
                    field("Has Shortfall"; Rec."Has Shortfall")
                    {
                        StyleExpr = ShortfallStyle;
                    }
                    field("Hide Covered Colours"; Rec."Hide Covered Colours")
                    {
                        Importance = Additional;
                        trigger OnValidate()
                        begin
                            Rec.Modify();
                            CurrPage.Lines.Page.ReloadMatrix();
                        end;
                    }
                }
                group(Details)
                {
                    Caption = 'Details';
                    field("Show Advice Lines"; Rec."Show Advice Lines")
                    {
                        Importance = Additional;
                        trigger OnValidate()
                        begin
                            Rec.Modify();
                            CurrPage.Lines.Page.ReloadMatrix();
                        end;
                    }
                    field("Show Customer Lines"; Rec."Show Customer Lines")
                    {
                        Importance = Additional;
                        trigger OnValidate()
                        begin
                            SetCustomerLinesVisibility();
                            CurrPage.Update();
                        end;
                    }
                }
                group(LotSizeCalc)
                {
                    field("Order Costs Fix"; Rec."Order Costs Fix")
                    {
                        Importance = Additional;
                    }
                    field("Interest And Whse. Charges"; Rec."Interest And Whse. Charges")
                    {
                        Importance = Additional;
                    }
                }
                group(Filters)
                {
                    Caption = 'Filters';

                    field("Item No. Filter"; Rec."Item No. Filter")
                    {
                        Editable = IsEditable;

                        trigger OnValidate()
                        begin
                            NotifyFiltersChanged(Rec.FieldNo("Item No. Filter"));
                        end;
                    }
                    field("Colour Season"; Rec."Colour Season")
                    {
                        Editable = IsEditable;

                        trigger OnValidate()
                        begin
                            NotifyFiltersChanged(Rec.FieldNo("Colour Season"));
                        end;
                    }
                    field("Colour Filter"; Rec."Colour Filter")
                    {
                        Editable = IsEditable;

                        trigger OnValidate()
                        begin
                            NotifyFiltersChanged(Rec.FieldNo("Colour Filter"));
                        end;
                    }
                    field("Variant Filter"; Rec."Variant Filter")
                    {
                        Editable = IsEditable;

                        trigger OnValidate()
                        begin
                            if (Rec."Variant Filter" <> xRec."Variant Filter") and (Rec."Variant Filter" <> '') and (Rec."Start Date" <> 0D) then
                                NotifyFiltersChanged(Rec.FieldNo("Variant Filter"));
                        end;
                    }
                    field("Location Group"; Rec."Location Group")
                    {
                        Editable = IsEditable;

                        trigger OnValidate()
                        begin
                            NotifyFiltersChanged(Rec.FieldNo("Location Group"));
                        end;
                    }
                }
            }
            part(Lines; "Dispo NOS Matrix")
            {
                SubPageLink = "Document No." = field("No.");
            }
        }
        area(FactBoxes)
        {
            part("Item Picture Part"; "BET FN Item Picture Part")
            {
                Provider = Lines;
                SubPageLink = "No." = field("Item No.");
            }
            part("Fashion Item Detail Part"; "BET FN Fashion Item Dtl Part")
            {
                Provider = Lines;
                SubPageLink = "No." = field("Item No.");
            }
            part("Item Planning FactBox"; "Item Invoicing FactBox")
            {
                Provider = Lines;
                SubPageLink = "No." = field("Item No.");
            }
            systempart(RecordLinks; Links)
            {
            }
            systempart(Notes; Notes)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(PurchOrders)
            {
                ApplicationArea = All;
                Caption = 'Purchase Orders';
                ToolTip = 'View the purchase orders related to this NOS planning.';
                RunObject = page "Purchase Order List";
                RunPageLink = "BET FN Source Type" = const(Database::"Dispo NOS Header"), "BET FN Source No" = field("No.");
                Image = OrderList;
            }
        }
        area(Processing)
        {
            action(CreateLinesAction)
            {
                ApplicationArea = All;
                Caption = 'Create Lines';
                Image = CreateDocument;
                ToolTip = 'Creates the NOS planning lines.';
                Enabled = IsEditable;

                trigger OnAction()
                begin
                    CreateLines();
                end;
            }
            action(ShowCustomersAction)
            {
                ApplicationArea = All;
                Caption = 'Define Customers';
                Image = CustomerList;
                ToolTip = 'Define the customers for the NOS planning.';
                Enabled = IsEditable;
                RunObject = page "Dispo NOS Customer";
                RunPageLink = "Document No." = field("No.");
            }
            action(CalcCompleteDocAction)
            {
                ApplicationArea = All;
                Caption = 'Update document';
                Image = Refresh;
                ToolTip = 'Updates the complete document with reference values and inventory projection.';
                Enabled = IsEditable;
                trigger OnAction()
                begin
                    CalcCompleteDoc();
                end;
            }
            action(CalcInvProjectionAction)
            {
                ApplicationArea = All;
                Caption = 'Calc. inventory projection';
                Image = CalculateSimulation;
                ToolTip = 'Calculates the inventory projection for the NOS planning.';
                Enabled = IsEditable;
                Visible = false;

                trigger OnAction()
                begin
                    CalcCompleteDoc();
                end;
            }
            action(CreatePurchaseOrderAction)
            {
                ApplicationArea = All;
                Caption = 'Create Purchase Orders';
                Image = CreateDocument;
                ToolTip = 'Creates purchase orders for all periods with Plan Order Quantity.';
                Enabled = IsEditable;

                trigger OnAction()
                begin
                    CreatePurchaseOrdersForAllPeriods();
                end;
            }
            action(ReleaseAction)
            {
                ApplicationArea = All;
                Caption = 'Release';
                Image = ReleaseDoc;
                ToolTip = 'Release the document to prevent further editing.';
                Enabled = IsEditable;

                trigger OnAction()
                begin
                    ReleaseDocument();
                end;
            }
            action(ReopenAction)
            {
                ApplicationArea = All;
                Caption = 'Reopen';
                Image = ReOpen;
                ToolTip = 'Reopen the document to allow editing.';
                Enabled = not IsEditable;

                trigger OnAction()
                begin
                    ReopenDocument();
                end;
            }
            action(CloseAction)
            {
                ApplicationArea = All;
                Caption = 'Close';
                Image = Close;
                ToolTip = 'Close the document permanently.';
                Enabled = IsReleased;

                trigger OnAction()
                begin
                    CloseDocument();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                actionref(CreateLinesAction_Promoted; CreateLinesAction)
                {
                }
                actionref(ShowCustomersAction_Promoted; ShowCustomersAction)
                {
                }
                actionref(CalcCompleteDocAction_Promoted; CalcCompleteDocAction)
                {
                }
                actionref(CreatePurchaseOrderAction_Promoted; CreatePurchaseOrderAction)
                {
                }
                actionref(ReleaseAction_Promoted; ReleaseAction)
                {
                }
                actionref(ReopenAction_Promoted; ReopenAction)
                {
                }
                actionref(CloseAction_Promoted; CloseAction)
                {
                }
            }
            actionref(PurchOrders_Promoted; PurchOrders)
            {
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#50814 Pending removal - Not needed (will be removed in [31.0])';
                ObsoleteTag = '29.0';
            }
        }
    }

    var
        DispoPlanMgt: Codeunit "Dispo Plan NOS Mgt";
        IsEditable: Boolean;
        IsReleased: Boolean;
        HasLines: Boolean;
        ShortfallStyle: Text;
        FilterChangedNotificationId: Guid;

    trigger OnOpenPage()
    begin
        if IsNullGuid(FilterChangedNotificationId) then
            FilterChangedNotificationId := CreateGuid();

        UpdateHasLines();
        CurrPage.Lines.Page.SetParameters(Rec."No.");
        CurrPage.Lines.Page.SetCustomerLinesVisible(Rec."Show Customer Lines", false);
    end;

    trigger OnAfterGetCurrRecord()
    begin
        UpdateHasLines();
        IsEditable := (Rec.Status = Rec.Status::Open);
        IsReleased := (Rec.Status = Rec.Status::Released);
        if Rec."Has Shortfall" then
            ShortfallStyle := Format(PageStyle::Unfavorable)
        else
            ShortfallStyle := Format(PageStyle::Favorable);

        CurrPage.Editable(IsEditable);
    end;

    local procedure CreateLines(): Boolean
    var
        GetLastPlanningValues: Boolean;
        DeleteLinesQst: Label 'Attention: existing lines will be deleted. Continue?';
        GetPlanningValuesQst: Label 'Get planning values from previous dispo document?';
    begin
        if Rec."Start Date" <> 0D then begin
            if not Confirm(DeleteLinesQst, false) then
                exit(false);
            GetLastPlanningValues := Confirm(GetPlanningValuesQst, false);
        end;

        DispoPlanMgt.CreateDispoLinesNOS(Rec, GetLastPlanningValues);
        RecallFilterChangedNotification();
        CurrPage.Lines.Page.SetParameters(Rec."No.");
        CurrPage.Lines.Page.ReloadMatrix();
        UpdateHasLines();
        CurrPage.Update(false);
        exit(true);
    end;

    local procedure CalcCompleteDoc()
    var
        CalcInvProjectionQst: Label 'Calculate inventory projection?';
    begin
        if not Confirm(CalcInvProjectionQst, false) then
            exit;

        DispoPlanMgt.CalcInventoryProjectionComplete(Rec);
        DispoPlanMgt.CalcShortfall(Rec);
        CurrPage.Update(false);
    end;

    local procedure SetCustomerLinesVisibility()
    begin
        CurrPage.Lines.Page.SetCustomerLinesVisible(Rec."Show Customer Lines", true);
        CurrPage.Update(false);
    end;

    local procedure CreatePurchaseOrdersForAllPeriods()
    var
        DispoNOSLine: Record "Dispo NOS Line";
        PeriodStartDates: List of [Date];
        PeriodEndDates: List of [Date];
        PeriodCount: Integer;
        PeriodIndex: Integer;
        CreatePurchOrderQst: Label 'This will create purchase orders for %1 period(s) with Plan Order Quantity. Continue?', Comment = '%1 = Number of periods';
        NoPlanOrderQtyErr: Label 'No Plan Order Quantity found in any period.';
        CreatedOrdersMsg: Label '%1 purchase order(s) created or extended.', Comment = '%1 = Number of orders with new purchase lines';
        NoOrdersCreatedMsg: Label 'No purchase orders were created or extended.';
        StartDate: Date;
        EndDate: Date;
        LastStartDate: Date;
        OrdersCreated: Integer;
    begin
        // Find all periods with Plan Order Quantity
        DispoNOSLine.Reset();
        DispoNOSLine.SetRange("Document No.", Rec."No.");
        DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
        DispoNOSLine.SetFilter("End Date", '>=%1', WorkDate());
        DispoNOSLine.SetFilter("Plan Order Quantity", '>%1', 0);

        if DispoNOSLine.IsEmpty() then
            Error(NoPlanOrderQtyErr);

        // Count distinct periods with Plan Order Qty
        DispoNOSLine.SetCurrentKey("Start Date");
        PeriodCount := 0;
        LastStartDate := 0D;
        if DispoNOSLine.FindSet() then
            repeat
                if DispoNOSLine."Start Date" <> LastStartDate then begin
                    PeriodCount += 1;
                    LastStartDate := DispoNOSLine."Start Date";
                    PeriodStartDates.Add(DispoNOSLine."Start Date");
                    PeriodEndDates.Add(DispoNOSLine."End Date");
                end;
            until DispoNOSLine.Next() = 0;

        if not Confirm(CreatePurchOrderQst, false, PeriodCount) then
            exit;

        // Create purchase orders for each period
        OrdersCreated := 0;
        for PeriodIndex := 1 to PeriodStartDates.Count() do begin
            StartDate := PeriodStartDates.Get(PeriodIndex);
            EndDate := PeriodEndDates.Get(PeriodIndex);

            if DispoPlanMgt.CreatePurchaseOrder(Rec, StartDate, EndDate) then
                OrdersCreated += 1;
        end;

        CurrPage.Lines.Page.SetParameters(Rec."No.");
        CurrPage.Lines.Page.ReloadMatrix();
        CurrPage.Update(false);

        if OrdersCreated > 0 then
            Message(CreatedOrdersMsg, OrdersCreated)
        else
            Message(NoOrdersCreatedMsg);
    end;

    local procedure ReleaseDocument()
    var
        ReleaseQst: Label 'Release document %1?', Comment = '%1 = Document No.';
    begin
        if not Confirm(ReleaseQst, false, Rec."No.") then
            exit;

        Rec.Status := Rec.Status::Released;
        Rec.Modify();
        CurrPage.Update(false);
    end;

    local procedure ReopenDocument()
    var
        ReopenQst: Label 'Reopen document %1?', Comment = '%1 = Document No.';
    begin
        if not Confirm(ReopenQst, false, Rec."No.") then
            exit;

        Rec.Status := Rec.Status::Open;
        Rec.Modify();
        CurrPage.Update(false);
    end;

    local procedure CloseDocument()
    var
        CloseQst: Label 'Close document %1?', Comment = '%1 = Document No.';
    begin
        if not Confirm(CloseQst, false, Rec."No.") then
            exit;

        Rec.Status := Rec.Status::Closed;
        Rec.Modify();
        CurrPage.Update(false);
    end;

    local procedure NotifyFiltersChanged(FieldNo: Integer)
    var
        Notification: Notification;
        RecreateMsg: Label 'Filters have been changed. Planning lines may no longer match your selection.';
    begin
        if not ShouldNotifyFilterChange(FieldNo) then
            exit;

        if IsNullGuid(FilterChangedNotificationId) then
            FilterChangedNotificationId := CreateGuid();

        Notification.Id(FilterChangedNotificationId);
        Notification.Message(RecreateMsg);
        Notification.Scope(NotificationScope::LocalScope);
        Notification.Send();
    end;

    local procedure RecallFilterChangedNotification()
    var
        Notification: Notification;
    begin
        if IsNullGuid(FilterChangedNotificationId) then
            exit;

        Notification.Id(FilterChangedNotificationId);
        Notification.Recall();
    end;

    local procedure ShouldNotifyFilterChange(FieldNo: Integer): Boolean
    var
        RecRef: RecordRef;
        xRecRef: RecordRef;
        CurrentFieldRef: FieldRef;
        PreviousFieldRef: FieldRef;
        CurrentValueTxt: Text;
        PreviousValueTxt: Text;
    begin
        if not HasLines then
            exit(false);

        if Rec."Start Date" = 0D then
            exit(false);

        if FieldNo = 0 then
            exit(false);

        RecRef.GetTable(Rec);
        xRecRef.GetTable(xRec);

        CurrentFieldRef := RecRef.Field(FieldNo);
        PreviousFieldRef := xRecRef.Field(FieldNo);

        CurrentValueTxt := Format(CurrentFieldRef.Value());
        PreviousValueTxt := Format(PreviousFieldRef.Value());

        exit(CurrentValueTxt <> PreviousValueTxt);
    end;

    local procedure UpdateHasLines()
    var
        DispoNOSLine: Record "Dispo NOS Line";
    begin
        HasLines := false;

        if Rec."No." = '' then
            exit;

        DispoNOSLine.SetRange("Document No.", Rec."No.");
        HasLines := not DispoNOSLine.IsEmpty();
    end;
}
