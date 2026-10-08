/// <summary>
/// [cronus-object-functions]
/// Codeunit contains functions that are related to Codeunit "ArchiveManagement".
/// Modules: 
/// </summary>
codeunit 5138683 "BET FN Archive Mgt Funcs"
{
    Access = Public;
    Permissions = tabledata "Purchase Header Archive" = rmd,
        tabledata "Purchase Line Archive" = rmd,
        tabledata "Sales Header Archive" = rmd,
        tabledata "Sales Line Archive" = rmd,
        tabledata "Purchases & Payables Setup" = r,
        tabledata "Sales & Receivables Setup" = r;

    /// <summary>
    /// Korrektur der Mengen auf Sales Line bei direkter Buchung eines VK-Auftrages (lief. fakt.).
    /// </summary>
    /// <param name="SalesLineArchive_PT"></param>
    /// <param name="SalesLine_PT"></param>
    procedure UpdateSalesLineQuantities(var SalesLineArchive_PT: Record "Sales Line Archive"; SalesLine_PT: Record "Sales Line")
    begin
        if (SalesLine_PT.Quantity <> 0) and (SalesLine_PT."Qty. to Ship" <> 0) then begin
            SalesLineArchive_PT."Quantity Shipped" := SalesLine_PT."Quantity Shipped";
            SalesLineArchive_PT."Qty. Shipped (Base)" := SalesLine_PT."Qty. Shipped (Base)" + SalesLine_PT."Qty. to Ship (Base)";
            SalesLineArchive_PT."Quantity Invoiced" := SalesLine_PT."Quantity Invoiced";
            SalesLineArchive_PT."Qty. Invoiced (Base)" := SalesLine_PT."Qty. Invoiced (Base)" + SalesLine_PT."Qty. to Invoice (Base)";
            // Init Outstanding;
            if SalesLineArchive_PT."Document Type" in [SalesLineArchive_PT."Document Type"::"Return Order", SalesLineArchive_PT."Document Type"::"Credit Memo"] then begin
                SalesLineArchive_PT."Outstanding Quantity" := SalesLineArchive_PT.Quantity - SalesLineArchive_PT."Return Qty. Received";
                SalesLineArchive_PT."Outstanding Qty. (Base)" := SalesLineArchive_PT."Quantity (Base)" - SalesLineArchive_PT."Return Qty. Received (Base)";
                SalesLineArchive_PT."Return Qty. Rcd. Not Invd." := SalesLineArchive_PT."Return Qty. Received" - SalesLineArchive_PT."Quantity Invoiced";
                SalesLineArchive_PT."Ret. Qty. Rcd. Not Invd.(Base)" := SalesLineArchive_PT."Return Qty. Received (Base)" - SalesLineArchive_PT."Qty. Invoiced (Base)";
            end else begin
                SalesLineArchive_PT."Outstanding Quantity" := SalesLineArchive_PT.Quantity - SalesLineArchive_PT."Quantity Shipped";
                SalesLineArchive_PT."Outstanding Qty. (Base)" := SalesLineArchive_PT."Quantity (Base)" - SalesLineArchive_PT."Qty. Shipped (Base)";
                SalesLineArchive_PT."Qty. Shipped Not Invoiced" := SalesLineArchive_PT."Quantity Shipped" - SalesLineArchive_PT."Quantity Invoiced";
                SalesLineArchive_PT."Qty. Shipped Not Invd. (Base)" := SalesLineArchive_PT."Qty. Shipped (Base)" - SalesLineArchive_PT."Qty. Invoiced (Base)";
            end;
            // SalesLine_PT.InitQtyToShip;
            // SalesLine.InitQtyToInvoice;
        end;
    end;

    /// <summary>
    /// Korrektur der Mengen auf Purchase Line bei direkter Buchung einer EK-Bestellung (lief. fakt.).
    /// </summary>
    /// <param name="PurchaseLineArchive_PT"></param>
    /// <param name="PurchaseLine_PT"></param>
    procedure UpdatePurchaseLineQuantities(var PurchaseLineArchive_PT: Record "Purchase Line Archive"; PurchaseLine_PT: Record "Purchase Line")
    begin
        if (PurchaseLine_PT.Quantity <> 0) and (PurchaseLine_PT."Qty. to Receive" <> 0) then begin
            PurchaseLineArchive_PT."Quantity Received" := PurchaseLine_PT."Quantity Received" + PurchaseLine_PT."Qty. to Receive";
            PurchaseLineArchive_PT."Qty. Received (Base)" := PurchaseLine_PT."Qty. Received (Base)" + PurchaseLine_PT."Qty. to Receive (Base)";
            PurchaseLineArchive_PT."Quantity Invoiced" := PurchaseLine_PT."Quantity Invoiced" + PurchaseLine_PT."Qty. to Invoice";
            PurchaseLineArchive_PT."Qty. Invoiced (Base)" := PurchaseLine_PT."Qty. Invoiced (Base)" + PurchaseLine_PT."Qty. to Invoice (Base)";
            //  PurchLine.InitOutstanding;
            if PurchaseLineArchive_PT."Document Type" in [PurchaseLineArchive_PT."Document Type"::"Return Order", PurchaseLineArchive_PT."Document Type"::"Credit Memo"] then begin
                PurchaseLineArchive_PT."Outstanding Quantity" := PurchaseLineArchive_PT.Quantity - PurchaseLineArchive_PT."Return Qty. Shipped";
                PurchaseLineArchive_PT."Outstanding Qty. (Base)" := PurchaseLineArchive_PT."Quantity (Base)" - PurchaseLineArchive_PT."Return Qty. Shipped (Base)";
                PurchaseLineArchive_PT."Return Qty. Shipped Not Invd." := PurchaseLineArchive_PT."Return Qty. Shipped" - PurchaseLineArchive_PT."Quantity Invoiced";
                PurchaseLineArchive_PT."Ret. Qty. Shpd Not Invd.(Base)" := PurchaseLineArchive_PT."Return Qty. Shipped (Base)" - PurchaseLineArchive_PT."Qty. Invoiced (Base)";
            end else begin
                PurchaseLineArchive_PT."Outstanding Quantity" := PurchaseLineArchive_PT.Quantity - PurchaseLineArchive_PT."Quantity Received";
                PurchaseLineArchive_PT."Outstanding Qty. (Base)" := PurchaseLineArchive_PT."Quantity (Base)" - PurchaseLineArchive_PT."Qty. Received (Base)";
                PurchaseLineArchive_PT."Qty. Rcd. Not Invoiced" := PurchaseLineArchive_PT."Quantity Received" - PurchaseLineArchive_PT."Quantity Invoiced";
                PurchaseLineArchive_PT."Qty. Rcd. Not Invoiced (Base)" := PurchaseLineArchive_PT."Qty. Received (Base)" - PurchaseLineArchive_PT."Qty. Invoiced (Base)";
            end;
            //  PurchLine.InitQtyToShip;
            //  PurchLine.InitQtyToInvoice;
        end;
    end;

    /// <summary>
    /// "Letzte archivierte Version" setzen.
    /// </summary>
    /// <param name="PurchaseHeaderArchive_PT">VAR Record "Purchase Header Archive".</param>
    procedure ResetLastPurchArchiv_FN(var PurchaseHeaderArchive_PT: Record "Purchase Header Archive")
    var
        PurchaseHeaderArchive_LT: Record "Purchase Header Archive";
        PurchaseLineArchive_LT: Record "Purchase Line Archive";
    begin
        PurchaseHeaderArchive_LT.ReadIsolation(PurchaseHeaderArchive_LT.ReadIsolation::UpdLock);

        if PurchaseHeaderArchive_LT.Get(PurchaseHeaderArchive_PT."Document Type", PurchaseHeaderArchive_PT."No.", PurchaseHeaderArchive_PT."Doc. No. Occurrence", PurchaseHeaderArchive_PT."Version No." - 1) then begin
            PurchaseHeaderArchive_LT."BET FN Last Archived Version" := false;
            PurchaseHeaderArchive_LT.Modify();

            PurchaseLineArchive_LT.Reset();
            PurchaseLineArchive_LT.SetCurrentKey("Document Type", "Document No.", "Doc. No. Occurrence", "Version No.", "BET FN Last Archived Version");
            PurchaseLineArchive_LT.SetRange("Document Type", PurchaseHeaderArchive_LT."Document Type");
            PurchaseLineArchive_LT.SetRange("Document No.", PurchaseHeaderArchive_LT."No.");
            PurchaseLineArchive_LT.SetRange("Doc. No. Occurrence", PurchaseHeaderArchive_LT."Doc. No. Occurrence");
            PurchaseLineArchive_LT.SetRange("Version No.", PurchaseHeaderArchive_LT."Version No.");
            PurchaseLineArchive_LT.SetRange("BET FN Last Archived Version", true);

            if not PurchaseLineArchive_LT.IsEmpty() then
                PurchaseLineArchive_LT.ModifyAll("BET FN Last Archived Version", false);
        end;
    end;

    /// <summary>
    /// "Letzte archivierte Version" setzen.
    /// </summary>
    /// <param name="SalesHeaderArchive_PT"></param>
    procedure ResetLastSalesArchiv_FN(var SalesHeaderArchive_PT: Record "Sales Header Archive")
    var
        SalesHeaderArchive_LT: Record "Sales Header Archive";
        SalesLineArchive_LT: Record "Sales Line Archive";
    begin
        SalesHeaderArchive_LT.ReadIsolation(SalesHeaderArchive_PT.ReadIsolation::UpdLock);

        if SalesHeaderArchive_LT.Get(SalesHeaderArchive_PT."Document Type", SalesHeaderArchive_PT."No.", SalesHeaderArchive_PT."Doc. No. Occurrence", SalesHeaderArchive_PT."Version No." - 1) then begin
            SalesHeaderArchive_LT."BET FN Last Archived Version" := false;
            SalesHeaderArchive_LT.Modify();

            SalesLineArchive_LT.Reset();
            SalesLineArchive_LT.SetCurrentKey("Document Type", "Document No.", "Doc. No. Occurrence", "Version No.", "BET FN Last Archived Version");
            SalesLineArchive_LT.SetRange("Document Type", SalesHeaderArchive_LT."Document Type");
            SalesLineArchive_LT.SetRange("Document No.", SalesHeaderArchive_LT."No.");
            SalesLineArchive_LT.SetRange("Doc. No. Occurrence", SalesHeaderArchive_LT."Doc. No. Occurrence");
            SalesLineArchive_LT.SetRange("Version No.", SalesHeaderArchive_LT."Version No.");
            SalesLineArchive_LT.SetRange("BET FN Last Archived Version", true);
            if not SalesLineArchive_LT.IsEmpty() then
                SalesLineArchive_LT.ModifyAll("BET FN Last Archived Version", false);
        end;
    end;

    internal procedure DeleteOldPurchArchiveVersionsIfEnabled(PurchaseHeaderArchive_PT: Record "Purchase Header Archive")
    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
    begin
        PurchasesPayablesSetup.Get();
        if not PurchasesPayablesSetup."BET FN Keep Latest Archive" then
            exit;

        DeleteOldPurchArchiveVersions(PurchaseHeaderArchive_PT);
    end;

    internal procedure DeleteOldSalesArchiveVersionsIfEnabled(SalesHeaderArchive_PT: Record "Sales Header Archive")
    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        SalesReceivablesSetup.Get();
        if not SalesReceivablesSetup."BET FN Keep Latest Archive" then
            exit;

        DeleteOldSalesArchiveVersions(SalesHeaderArchive_PT);
    end;

    local procedure DeleteOldPurchArchiveVersions(PurchaseHeaderArchive_PT: Record "Purchase Header Archive")
    var
        PurchaseHeaderArchive: Record "Purchase Header Archive";
        PurchaseLineArchive: Record "Purchase Line Archive";
    begin
        PurchaseHeaderArchive.SetRange("Document Type", PurchaseHeaderArchive_PT."Document Type");
        PurchaseHeaderArchive.SetRange("No.", PurchaseHeaderArchive_PT."No.");
        PurchaseHeaderArchive.SetRange("Doc. No. Occurrence", PurchaseHeaderArchive_PT."Doc. No. Occurrence");
        PurchaseHeaderArchive.SetFilter("Version No.", '<%1', PurchaseHeaderArchive_PT."Version No.");
        if not PurchaseHeaderArchive.FindSet(true) then
            exit;

        repeat
            PurchaseLineArchive.SetRange("Document Type", PurchaseHeaderArchive."Document Type");
            PurchaseLineArchive.SetRange("Document No.", PurchaseHeaderArchive."No.");
            PurchaseLineArchive.SetRange("Doc. No. Occurrence", PurchaseHeaderArchive."Doc. No. Occurrence");
            PurchaseLineArchive.SetRange("Version No.", PurchaseHeaderArchive."Version No.");
            PurchaseLineArchive.DeleteAll(true);
            PurchaseHeaderArchive.Delete(true);
        until PurchaseHeaderArchive.Next() = 0;
    end;

    local procedure DeleteOldSalesArchiveVersions(SalesHeaderArchive_PT: Record "Sales Header Archive")
    var
        SalesHeaderArchive: Record "Sales Header Archive";
        SalesLineArchive: Record "Sales Line Archive";
    begin
        SalesHeaderArchive.SetRange("Document Type", SalesHeaderArchive_PT."Document Type");
        SalesHeaderArchive.SetRange("No.", SalesHeaderArchive_PT."No.");
        SalesHeaderArchive.SetRange("Doc. No. Occurrence", SalesHeaderArchive_PT."Doc. No. Occurrence");
        SalesHeaderArchive.SetFilter("Version No.", '<%1', SalesHeaderArchive_PT."Version No.");
        if not SalesHeaderArchive.FindSet(true) then
            exit;

        repeat
            SalesLineArchive.SetRange("Document Type", SalesHeaderArchive."Document Type");
            SalesLineArchive.SetRange("Document No.", SalesHeaderArchive."No.");
            SalesLineArchive.SetRange("Doc. No. Occurrence", SalesHeaderArchive."Doc. No. Occurrence");
            SalesLineArchive.SetRange("Version No.", SalesHeaderArchive."Version No.");
            SalesLineArchive.DeleteAll(true);
            SalesHeaderArchive.Delete(true);
        until SalesHeaderArchive.Next() = 0;
    end;

}

