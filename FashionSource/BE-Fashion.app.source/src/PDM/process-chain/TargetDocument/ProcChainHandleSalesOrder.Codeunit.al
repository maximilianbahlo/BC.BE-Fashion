namespace BeTerna.PDM.ProcessChain.TargetDocument;
using BeTerna.PDM.ProcessChain.Document;
using Microsoft.Inventory.Item;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.Setup;
using Microsoft.Sales.Document;
using Microsoft.Sales.Setup;
using Microsoft.Utilities;
using System.Utilities;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
codeunit 5232604 "Proc Chain Handle Sales Order" implements "IProc Chain Handle Trg Doc"
{
    Access = Public;
    Permissions =
        tabledata "Item Variant" = r,
        tabledata "Purchase Header" = r,
        tabledata "Purchases & Payables Setup" = r,
        tabledata "Sales & Receivables Setup" = r,
        tabledata "Sales Header" = rim,
        tabledata "Sales Line" = i;

    /// <summary>
    /// [ProcessChain] Process Chain Handle to create and or show Sales Order
    /// </summary>
    /// <param name="ProcessChainLn"></param>
    /// <param name="CreateTrgDoc"></param>
    /// <param name="OpenTrgDoc"></param>
    procedure HandleTargetDocument(var ProcessChainLn: Record "Process Chain Ln"; CreateTrgDoc: Boolean; OpenTrgDoc: Boolean)
    var
        ProcessChainLnMgt: Codeunit "Process Chain Ln Mgt";

        ConfirmManagement: Codeunit "Confirm Management";
        ConfirmLbl: Label 'Create Target Document for Process Chain Line %1. Continue?', Comment = '%1 = Task Description';

    begin
        // If Target Document already exists, only open it - do not create a new one
        if ProcessChainLn."Target No." <> '' then
            CreateTrgDoc := false;

        if CreateTrgDoc then begin
            ProcessChainLn.TestField(Status, ProcessChainLn.Status::Open);
            ProcessChainLn.TestField("Receiver Type", ProcessChainLn."Receiver Type"::"Customer Sales Order");

            if GuiAllowed() then
                if not ConfirmManagement.GetResponseOrDefault(StrSubstNo(ConfirmLbl, ProcessChainLn."Task Description"), true) then
                    exit;


            //1. Step: Create Target Document...
            CreateTargetSalesOrder(ProcessChainLn);

            //2. Step: Set Status to Finished...
            ProcessChainLn.Validate("Confirmed Date", WorkDate());
            ProcessChainLnMgt.CalcDatesForProcessChainLine(ProcessChainLn, 0/*ProcessChainLn.FieldNo("Due Date")*/ , ProcessChainLn.FieldNo("Due Date"), true);
            ProcessChainLn.Modify();
        end;

        if OpenTrgDoc then begin
            Commit(); // persist the created target document before opening it
            OpenTargetDocument(ProcessChainLn);
        end;
    end;

    local procedure GetGlobalSetups()
    begin
        SalesReceivablesSetup.Get();
        SalesReceivablesSetup.TestField("Order Nos.");
        PurchasesPayablesSetup.Get();
        PurchasesPayablesSetup.TestField("Order Nos.");
    end;

    local procedure CreateTargetSalesOrder(var ProcessChainLn: Record "Process Chain Ln")
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        ItemVariant: Record "Item Variant";
        DialogMgt: Codeunit "Proc Chain Target Document Mgt";
        NextLineNo: Integer;
    begin
        ProcessChainLn.TestField(Status, ProcessChainLn.Status::Open);
        ProcessChainLn.TestField("Target No.", '');
        ProcessChainLn.TestField("Item No.");
        ProcessChainLn.TestField("Receiver Type", ProcessChainLn."Receiver Type"::"Customer Sales Order");
        ProcessChainLn.TestField(Receiver);
        case ProcessChainLn."Quantity Type" of
            ProcessChainLn."Quantity Type"::"One Variant":
                ProcessChainLn.TestField("Variant Code");
        end;
        GetGlobalSetups();

        ItemVariant.Reset();
        ItemVariant.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
        ItemVariant.SetRange("Item No.", ProcessChainLn."Item No.");
        case ProcessChainLn."Quantity Type" of
            ProcessChainLn."Quantity Type"::"One Variant":
                ItemVariant.SetRange(Code, ProcessChainLn."Variant Code");
        end;
        OnAfterItemVariantSetFilterForCreationTargetSalesDocument(ItemVariant, ProcessChainLn);
        if not ItemVariant.FindSet() then
            Error(NoItemVariantsFoundErr, ProcessChainLn."Item No.", ItemVariant.GetFilters());

        DialogMgt.OpenDialog(ItemVariant.Count(), '');
        // Create Sales Header
        Clear(SalesHeader);
        SalesHeader.Init();
        SalesHeader."Document Type" := SalesHeader."Document Type"::Order;
        SalesHeader."No." := '';
        SalesHeader."No. Series" := SalesReceivablesSetup."Order Nos.";

        OnBeforeInsertTargetSalesOrd(SalesHeader, ProcessChainLn);

        SalesHeader.Insert(true);

        SalesHeader.Validate("Posting Date", WorkDate());
        SalesHeader.Validate("Sell-to Customer No.", ProcessChainLn.Receiver);
        SalesHeader.Validate("Order Date", WorkDate());
        SalesHeader.Validate("Posting Date", WorkDate());
        SalesHeader.Validate("Shipment Date", WorkDate());

        OnBeforeModifyTargetSalesOrd(SalesHeader, ProcessChainLn);

        SalesHeader.Modify();

        ProcessChainLn."Target Type" := Database::"Sales Header";
#pragma warning disable AL0603
        ProcessChainLn."Target Subtype" := SalesHeader."Document Type";
#pragma warning restore AL0603
        ProcessChainLn."Target No." := SalesHeader."No.";
        ProcessChainLn.Modify();

        NextLineNo := 10000;

        // Create Sales Lines
        repeat
            DialogMgt.UpdateDialog(1);

            SalesLine.Init();
            SalesLine."Document Type" := SalesHeader."Document Type";
            SalesLine."Document No." := SalesHeader."No.";
            SalesLine."Line No." := NextLineNo;
            NextLineNo += 10000;
            SalesLine.Validate(Type, SalesLine.Type::Item);
            SalesLine.Validate("No.", ItemVariant."Item No.");
            SalesLine.Validate("Variant Code", ItemVariant.Code);
            SalesLine.Validate(Quantity, ProcessChainLn.Quantity);
            OnBeforeInsertTargetSalesOrderLine(SalesLine, ProcessChainLn);
            SalesLine.Insert();
        until ItemVariant.Next() = 0;
        DialogMgt.CloseDialog();
    end;

    local procedure OpenTargetDocument(ProcessChainLn: Record "Process Chain Ln")
    var
        PurchaseHeader: Record "Purchase Header";
        SalesHeader: Record "Sales Header";
        PageManagement: Codeunit "Page Management";
        PurchaseOrder: Page "Purchase Order";
        SalesOrder: Page "Sales Order";
    begin
        case ProcessChainLn."Target Type" of
            Database::"Sales Header":
                begin
                    if not SalesHeader.Get(ProcessChainLn."Target Subtype", ProcessChainLn."Target No.") then
                        exit;

                    case ProcessChainLn."Target Subtype" of
                        1:
                            begin
                                SalesOrder.SetRecord(SalesHeader);
                                SalesOrder.Run();
                            end;
                        else
                            PageManagement.PageRun(SalesHeader);
                    end;

                end;
            Database::"Purchase Header":
                begin
                    if not PurchaseHeader.Get(ProcessChainLn."Target Subtype", ProcessChainLn."Target No.") then
                        exit;

                    case ProcessChainLn."Target Subtype" of
                        1:
                            begin
                                PurchaseOrder.SetRecord(PurchaseHeader);
                                PurchaseOrder.Run();
                            end;
                        else
                            PageManagement.PageRun(PurchaseHeader);
                    end;
                end;
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterItemVariantSetFilterForCreationTargetSalesDocument(var ItemVariant: Record "Item Variant"; var ProcessChainLn: Record "Process Chain Ln")
    begin
    end;

    [Obsolete('Use OnBeforeInsertTargetSalesOrd instead.', '27.4')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertTargetSalesOrder(SalesHeader: Record "Sales Header"; var ProcessChainLn: Record "Process Chain Ln")
    begin
    end;

    [Obsolete('Use OnBeforeModifyTargetSalesOrd instead.', '27.4')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyTargetSalesOrder(SalesHeader: Record "Sales Header"; var ProcessChainLn: Record "Process Chain Ln")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertTargetSalesOrd(var SalesHeader: Record "Sales Header"; var ProcessChainLn: Record "Process Chain Ln")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyTargetSalesOrd(var SalesHeader: Record "Sales Header"; var ProcessChainLn: Record "Process Chain Ln")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertTargetSalesOrderLine(var SalesLine: Record "Sales Line"; var ProcessChainLn: Record "Process Chain Ln")
    begin
    end;

    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        NoItemVariantsFoundErr: Label 'No item variants found for item %1 with filters: %2', Comment = '%1 = Item No., %2 = Filters';
}
