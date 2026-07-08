/// <summary>
/// [customer-block]
/// Modules: 
/// </summary>
codeunit 5138653 "BET FN Customer Block Rsn Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Customer Blk Chglog Ent" = i,
        tabledata "BET FN Customer Block Reason" = r,
        tabledata Customer = m,
        tabledata "Sales Header" = rm,
        tabledata "Sales Line" = r,
        tabledata "Warehouse Shipment Header" = m;

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        SkipCheckReleaseRestrictions: Boolean;

    procedure SetDefaultCustomerBlockReasonOnCustomer(var Rec: Record Customer; RunTrigger: Boolean)
    begin
        //Aufruf über CU 5407802 T_18_Customer_EH
        if Rec.IsTemporary() then
            exit;

        SetDefaultCustomerBlockReason(Rec);

        Rec.Modify();
    end;

    procedure OnAfterValidateCustomerBlockReasonOnCustomer(var Rec: Record Customer; var xRec: Record Customer; CurrFieldNo: Integer)
    begin
        //Aufruf über CU 5407802 T_18_Customer_EH
        if Rec.IsTemporary() then
            exit;

        SetBlockOnCustomer(Rec);
        CreateChangeLogEntry(Database::Customer, 0, Rec."No.", xRec."BET FN Customer Block Rsn Code", Rec."BET FN Customer Block Rsn Code", Rec."No.", '');
        UpdateCustomerBlocks(Rec);
    end;

    procedure CreateChangeLogEntryForSalesHeader(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    begin
        //Aufruf über CU 5407803 T_36_SalesHeader_EH
        // Create change log entry
        if Rec.IsTemporary() then
            exit;

        CreateChangeLogEntry(Database::"Sales Header", Rec."Document Type".AsInteger(), Rec."No.", xRec."BET FN Customer Block Rsn Code", Rec."BET FN Customer Block Rsn Code", Rec."Sell-to Customer No.", Rec."Bill-to Customer No.");
    end;

    procedure CreateChangeLogEntryForWhseShipHeader(var Rec: Record "Warehouse Shipment Header"; var xRec: Record "Warehouse Shipment Header"; CurrFieldNo: Integer)
    begin
        //Aufruf über CU 5407807 T_7320_WhseShptHeader_EH
        if Rec.IsTemporary() then
            exit;

        CreateChangeLogEntry(Database::"Warehouse Shipment Header", 0, Rec."No.", xRec."BET FN Customer Block Rsn Code", Rec."BET FN Customer Block Rsn Code", Rec."BET FN Destination No", '');
    end;

    procedure CheckCustomerBlockedOnBeforeReleaseSalesDoc(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean)
    begin
        //Aufruf über CU5407804 C_414_ReleaseSalesDoc_EH
        if SalesHeader.IsTemporary() then
            exit;

        CheckCustomerBlockOnSalesHeader(SalesHeader, 1);
    end;

    procedure CheckCustomerBlockedOnBeforePostSalesDoc(var SalesHeader: Record "Sales Header")
    begin
        //Aufruf über CU 5407797 C_80_SalesPost_EH
        if SalesHeader.IsTemporary() then
            exit;

        CheckCustomerBlockOnSalesHeader(SalesHeader, 2);
    end;

    procedure CheckCustomerBlockedOnBeforeReleaseWhseShpt(var WhseShptHeader_PT: Record "Warehouse Shipment Header")
    begin
        //Aufruf über CU 5407806 C_7310_WhseShptRelease_EH
        if WhseShptHeader_PT.IsTemporary() then
            exit;

        CheckCustomerBlockOnWhseShpt(WhseShptHeader_PT);
    end;

    procedure CheckCustomerBlockedOnBeforePostWhseShpt(var WhseShptHeader_PT: Record "Warehouse Shipment Header")
    begin
        //Aufruf über CU 5407805 C_5763_WhsePostShpt_EH
        if WhseShptHeader_PT.IsTemporary() then
            exit;

        CheckCustomerBlockOnWhseShpt(WhseShptHeader_PT);
    end;

    procedure CallChangeCustomerBlockOnSalesHeader(var Rec: Record "Sales Header")
    begin
        //Aufruf über CU 5407809 P_5079400_FNSalesOrder_EH
        if Rec.IsTemporary() then
            exit;

        ChangeCustomerBlockOnSalesHeader(Rec);
    end;

    procedure CallChangeCustomerBlockOnWhseShpt(var Rec: Record "Warehouse Shipment Header")
    begin
        //Aufruf über CU 5407808 P_7335_WhseShpt_EH
        if Rec.IsTemporary() then
            exit;

        ChangeCustomerBlockOnWhseShpt(Rec);
    end;

    local procedure SetDefaultCustomerBlockReason(var Customer_PT: Record Customer)
    var
        CustBlockReason_LT: Record "BET FN Customer Block Reason";
    begin
        CustBlockReason_LT.Reset();
        CustBlockReason_LT.SetRange(Default, true);
        if CustBlockReason_LT.FindFirst() then
            Customer_PT."BET FN Customer Block Rsn Code" := CustBlockReason_LT.Code;
    end;

    local procedure SetBlockOnCustomer(var Customer_PT: Record Customer)
    var
        CustomerBlockReason_LT: Record "BET FN Customer Block Reason";
    begin
        if CustomerBlockReason_LT.Get(Customer_PT."BET FN Customer Block Rsn Code") then
            Customer_PT.Blocked := CustomerBlockReason_LT."Customer Block"
        else
            Customer_PT.Blocked := Customer_PT.Blocked::" ";
        Customer_PT.Modify();
    end;

    procedure SetBlockReasonFromCustomer(var SalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer)
    var
        IsHandled: Boolean;
    begin
        // Set "Customer Block Reason Code"

        IsHandled := false;
        OnBeforeSetBlockReasonFromCustomer(SalesHeader_PT, Customer_PT, IsHandled);
        if IsHandled then
            exit;

        SalesHeader_PT."BET FN Customer Block Rsn Code" := Customer_PT."BET FN Customer Block Rsn Code";
    end;

    local procedure UpdateCustomerBlocks(var Customer_PT: Record Customer)
    var
        SalesHeader_LT: Record "Sales Header";
        TempSalesHeaderToModify_LTT: Record "Sales Header" temporary;
        ConfirmManagement: Codeunit "Confirm Management";
        SkipConfirm: Boolean;
        IsHandled: Boolean;
        UpdateCustomerBlockReasonQst: Label 'Do you want to update the customer block reason for existing orders?';
    begin
        SkipConfirm := false;
        IsHandled := false;
        OnBeforeUpdateCustomerBlocks(Customer_PT, IsHandled, SkipConfirm);
        if IsHandled then
            exit;

        if not SkipConfirm then
            if not ConfirmManagement.GetResponse(UpdateCustomerBlockReasonQst, false) then
                exit;

        SalesHeader_LT.Reset();
        SalesHeader_LT.SetCurrentKey("Sell-to Customer No.");
        SalesHeader_LT.SetRange("Sell-to Customer No.", Customer_PT."No.");
        if SalesHeader_LT.FindSet(true) then
            repeat
                if not TempSalesHeaderToModify_LTT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.") then begin
                    TempSalesHeaderToModify_LTT.Init();
                    TempSalesHeaderToModify_LTT."Document Type" := SalesHeader_LT."Document Type";
                    TempSalesHeaderToModify_LTT."No." := SalesHeader_LT."No.";
                    TempSalesHeaderToModify_LTT.Insert();
                end;
            until SalesHeader_LT.Next() = 0;

        SalesHeader_LT.Reset();
        SalesHeader_LT.SetCurrentKey("Bill-to Customer No.");
        SalesHeader_LT.SetRange("Bill-to Customer No.", Customer_PT."No.");
        if SalesHeader_LT.FindSet(true) then
            repeat
                if not TempSalesHeaderToModify_LTT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.") then begin
                    TempSalesHeaderToModify_LTT.Init();
                    TempSalesHeaderToModify_LTT."Document Type" := SalesHeader_LT."Document Type";
                    TempSalesHeaderToModify_LTT."No." := SalesHeader_LT."No.";
                    TempSalesHeaderToModify_LTT.Insert();
                end;
            until SalesHeader_LT.Next() = 0;

        TempSalesHeaderToModify_LTT.Reset();
        if TempSalesHeaderToModify_LTT.Find('-') then
            repeat
                SalesHeader_LT.ReadIsolation := SalesHeader_LT.ReadIsolation::UpdLock;
                SalesHeader_LT.Get(TempSalesHeaderToModify_LTT."Document Type", TempSalesHeaderToModify_LTT."No.");
                SalesHeader_LT.Validate("BET FN Customer Block Rsn Code", Customer_PT."BET FN Customer Block Rsn Code"); //For Changelog
                SalesHeader_LT.Modify();
            until TempSalesHeaderToModify_LTT.Next() = 0;
    end;

    local procedure CheckCustomerBlockOnSalesHeader(var SalesHeader_PT: Record "Sales Header"; Event_P: Option " ",OnRelease,OnPosting)
    var
        SalesLine: Record "Sales Line";
        BETFNCustomerBlockReason: Record "BET FN Customer Block Reason";
        CustomerBlockedForOrderProcessErr: Label 'Customer %1 %2 blocked for order process.\Processing not possible.', Comment = '%1 %2';
        CustomerBlockedForShipmentErr: Label 'Customer %1 %2 blocked for shipment.\Processing not possible.', Comment = '%1 %2';
        IsHandled: Boolean;
    begin
        OnCheckCustomerBlockOnSalesHeader(SalesHeader_PT, IsHandled, SkipCheckReleaseRestrictions);
        if IsHandled then
            exit;

        // if posting comes from whse. shipment, then only check the customer block reason on the whse. shipment header
        if Event_P = Event_P::OnPosting then begin
            SalesLine.Reset();
            SalesLine.SetRange("Document Type", SalesHeader_PT."Document Type");
            SalesLine.SetRange("Document No.", SalesHeader_PT."No.");
            SalesLine.SetRange(Type, SalesLine.Type::Item);
            SalesLine.SetFilter("Qty. to Ship", '>%1', 0);
            SalesLine.SetAutoCalcFields("Whse. Outstanding Qty.");
            if SalesLine.FindSet(true) then // multiple sales lines with different locations and different whse. settings could exist, so we need to check all of them
                repeat
                    if SalesLine."Whse. Outstanding Qty." > 0 then
                        exit;
                until SalesLine.Next() = 0;
        end;

        if BETFNCustomerBlockReason.Get(SalesHeader_PT."BET FN Customer Block Rsn Code") then
            case SalesHeader_PT."Document Type" of
                SalesHeader_PT."Document Type"::Order:
                    begin
                        if BETFNCustomerBlockReason."Block Order" then
                            Error(CustomerBlockedForOrderProcessErr, SalesHeader_PT."Sell-to Customer No.", SalesHeader_PT."Sell-to Customer Name");

                        if (Event_P = Event_P::OnPosting)
                          and SalesHeader_PT.Ship
                          and BETFNCustomerBlockReason."Block Shipment"
                        then
                            Error(CustomerBlockedForShipmentErr, SalesHeader_PT."Sell-to Customer No.", SalesHeader_PT."Sell-to Customer Name");
                    end;
            end;
    end;

    local procedure CheckCustomerBlockOnWhseShpt(var WhseShptHeader_PT: Record "Warehouse Shipment Header")
    var
        CustBlockReason_LT: Record "BET FN Customer Block Reason";
        CustomerBlockedForShipmentErr: Label 'Customer %1 %2 blocked for shipment.\Processing not possible.', Comment = '%1 %2';
    begin
        case WhseShptHeader_PT."BET FN Source Type" of
            Database::"Sales Line":
                if CustBlockReason_LT.Get(WhseShptHeader_PT."BET FN Customer Block Rsn Code") and CustBlockReason_LT."Block Shipment" then begin
                    WhseShptHeader_PT.CalcFields("BET FN Customer Name");
                    Error(CustomerBlockedForShipmentErr, WhseShptHeader_PT."BET FN Destination No", WhseShptHeader_PT."BET FN Customer Name");
                end;
        end;
    end;

    local procedure ChangeCustomerBlockOnSalesHeader(var SalesHeader_PT: Record "Sales Header")
    begin
        SalesHeader_PT.TestStatusOpen();
        SalesHeader_PT.Validate("BET FN Customer Block Rsn Code", GetCustomerBlockReason());
        SalesHeader_PT.Modify();
    end;

    local procedure ChangeCustomerBlockOnWhseShpt(var WhseShptHeader_PT: Record "Warehouse Shipment Header")
    begin
        WhseShptHeader_PT.Validate("BET FN Customer Block Rsn Code", GetCustomerBlockReason());
        WhseShptHeader_PT.Modify();
    end;

    local procedure GetCustomerBlockReason(): Code[10]
    var
        CustBlockReason_LT: Record "BET FN Customer Block Reason";
    begin
        CustBlockReason_LT.Reset();
        CustBlockReason_LT.FilterGroup(2);
        CustBlockReason_LT.SetRange(Disabled, false);
        CustBlockReason_LT.FilterGroup(0);
        CustBlockReason_LT.Find('-');
        if not (Page.RunModal(0, CustBlockReason_LT) = Action::LookupOK) then
            Error('');

        exit(CustBlockReason_LT.Code);
    end;

    local procedure CreateChangeLogEntry(SourceType_P: Integer; SourceSubType_P: Integer; SourceNo_P: Code[20]; OldValue_P: Code[10]; NewValue_P: Code[10]; SellToCustomer_P: Code[20]; BillToCustomer_P: Code[20])
    var
        CustBlockChangelogEntry_LT: Record "BET FN Customer Blk Chglog Ent";
    begin
        CustBlockChangelogEntry_LT.Init();
        CustBlockChangelogEntry_LT."Entry No." := 0;
        CustBlockChangelogEntry_LT."Source Type" := SourceType_P;
        CustBlockChangelogEntry_LT."Source Subtype" := SourceSubType_P;
        CustBlockChangelogEntry_LT."Source No." := SourceNo_P;
        CustBlockChangelogEntry_LT."Old Value" := OldValue_P;
        CustBlockChangelogEntry_LT."New Value" := NewValue_P;
#pragma warning disable AL0432
        CustBlockChangelogEntry_LT."Changed By User" := BETFNHelpersGeneral.ReturnUserId();
        CustBlockChangelogEntry_LT."Changed At Datetime" := CurrentDateTime();
#pragma warning restore AL0432
        CustBlockChangelogEntry_LT."Customer No." := SellToCustomer_P;
        CustBlockChangelogEntry_LT."Bill-To Customer No." := BillToCustomer_P;
        CustBlockChangelogEntry_LT.Insert(true);
    end;

    procedure SetSkipCheckReleaseRestrictions(SkipCheckReleaseRestrictionsParam: Boolean)
    begin
        SkipCheckReleaseRestrictions := SkipCheckReleaseRestrictionsParam;
    end;

    procedure SetCustomerBlockForCustomers(CustomerBlockReason: Record "BET FN Customer Block Reason"; xCustomerBlockReason: Record "BET FN Customer Block Reason")
    var
        Customer: Record Customer;
        ConfirmManagement: Codeunit "Confirm Management";
        ConfirmModifyCustomerBlockedQst: Label 'This will set the %1 table %2 field for all customers with this reason code to %3. Do you want to continue?', Comment = '%1 = "Customer Table Caption", %2 = "Customer.Blocked Field Caption", %3 = value of "Customer Blocked" field on "BET FN Customer Block Reason" table';
    begin
        if CustomerBlockReason.IsTemporary() then
            exit;

        if CustomerBlockReason.Code = '' then
            exit;

        if CustomerBlockReason."Customer Block" <> xCustomerBlockReason."Customer Block" then
            if ConfirmManagement.GetResponseOrDefault(StrSubstNo(ConfirmModifyCustomerBlockedQst, Customer.TableCaption(), Customer.FieldCaption(Blocked), CustomerBlockReason."Customer Block"), true) then begin
                Customer.SetRange("BET FN Customer Block Rsn Code", CustomerBlockReason.Code);
                if not Customer.IsEmpty() then
                    Customer.ModifyAll("Blocked", CustomerBlockReason."Customer Block");
            end else
                Error('');
    end;

    procedure ConfirmUpdateBlockedField(Customer: Record Customer; xCustomer: Record Customer)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        ResetCustBlockReasonQst: Label 'This will reset the value of %1. Do you want to continue?', Comment = '%1 = "Customer Block Reason Code" field on Customer Card';
    begin
        if Customer.IsTemporary() then
            exit;

        if not GuiAllowed() then
            exit;

        if (Customer.Blocked <> xCustomer.Blocked) and (Customer."BET FN Customer Block Rsn Code" <> '') then
            if not ConfirmManagement.GetResponseOrDefault(StrSubstNo(ResetCustBlockReasonQst, Customer.FieldCaption("BET FN Customer Block Rsn Code")), true) then
                Error('');
    end;

    procedure UpdateBlockReasonOnCustomer(var Customer: Record Customer; xCustomer: Record Customer)
    begin
        if Customer.IsTemporary() then
            exit;

        if (Customer.Blocked <> xCustomer.Blocked) and (Customer."BET FN Customer Block Rsn Code" <> '') then begin
            Customer."BET FN Customer Block Rsn Code" := '';
            Customer.Modify();
            CreateChangeLogEntry(Database::Customer, 0, Customer."No.", xCustomer."BET FN Customer Block Rsn Code", Customer."BET FN Customer Block Rsn Code", Customer."No.", '');
            UpdateCustomerBlocks(Customer);
        end;
    end;

    procedure NotifyCustomerBlockReasonRestrictions(SalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer)
    var
        BETFNCustomerBlockReason_LT: Record "BET FN Customer Block Reason";
        BlockNotification_L: Notification;
        RestrictionList_L: Text;
        CustomerBlockReasonRestrictionsNotificationMsg: Label 'Customer %1 %2 is restricted for %3.', Comment = '%1=Customer No., %2=Customer Name, %3=applicable restriction(s), e.g. order processing, allocation, delivery';
        BlockOrderTxt: Label 'order processing', Comment = 'Restriction label for customer block reason - Block Order';
        BlockAllocationTxt: Label 'allocation', Comment = 'Restriction label for customer block reason - Block Allocation';
        BlockShipmentTxt: Label 'delivery', Comment = 'Restriction label for customer block reason - Block Shipment';
        CustomerBlockReasonNotificationIdTok: Label 'cda4b8e0-3f72-4e9a-b521-1f4a6c8d0e7b', Locked = true;
    begin
        if not GuiAllowed() then
            exit;

        if SalesHeader_PT."BET FN Customer Block Rsn Code" = '' then
            exit;

        BETFNCustomerBlockReason_LT.SetLoadFields("Block Order", "Block Allocation", "Block Shipment");
        if not BETFNCustomerBlockReason_LT.Get(SalesHeader_PT."BET FN Customer Block Rsn Code") then
            exit;

        if not (BETFNCustomerBlockReason_LT."Block Order" or BETFNCustomerBlockReason_LT."Block Allocation" or BETFNCustomerBlockReason_LT."Block Shipment") then
            exit;

        if BETFNCustomerBlockReason_LT."Block Order" then
            RestrictionList_L := BlockOrderTxt;
        if BETFNCustomerBlockReason_LT."Block Allocation" then begin
            if RestrictionList_L <> '' then
                RestrictionList_L += ', ';
            RestrictionList_L += BlockAllocationTxt;
        end;
        if BETFNCustomerBlockReason_LT."Block Shipment" then begin
            if RestrictionList_L <> '' then
                RestrictionList_L += ', ';
            RestrictionList_L += BlockShipmentTxt;
        end;

        BlockNotification_L.Id := CustomerBlockReasonNotificationIdTok;
        BlockNotification_L.Message := StrSubstNo(CustomerBlockReasonRestrictionsNotificationMsg,
            Customer_PT."No.",
            Customer_PT.Name,
            RestrictionList_L);
        BlockNotification_L.Scope := NotificationScope::LocalScope;
        BlockNotification_L.Send();
    end;

    #region Events
    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetBlockReasonFromCustomer(var SalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckCustomerBlockOnSalesHeader(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean; SkipCheckReleaseRestrictions: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateCustomerBlocks(var Customer_PT: Record Customer; var IsHandled: Boolean; var SkipConfirm: Boolean)
    begin
    end;
    #endregion Events
}

