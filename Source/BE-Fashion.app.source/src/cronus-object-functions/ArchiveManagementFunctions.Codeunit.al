codeunit 5138683 "ArchiveManagement Functions"
{
    // beterna SKe 16.07.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure UpdateSalesLineQuantities(var SalesLineArchive_PT: Record "Sales Line Archive"; SalesLine_PT: Record "Sales Line")
    begin
        // beterna SKe 16.07.2019
        // Korrektur der Mengen auf Sales Line bei direkter Buchung eines VK-Auftrages (lief. & fakt.)
        if (SalesLine_PT.Quantity <> 0) and (SalesLine_PT."Qty. to Ship" <> 0) then begin
            SalesLineArchive_PT."Quantity Shipped" := SalesLine_PT."Quantity Shipped" + SalesLine_PT."Qty. to Ship";
            SalesLineArchive_PT."Qty. Shipped (Base)" := SalesLine_PT."Qty. Shipped (Base)" + SalesLine_PT."Qty. to Ship (Base)";
            SalesLineArchive_PT."Quantity Invoiced" := SalesLine_PT."Quantity Invoiced" + SalesLine_PT."Qty. to Invoice";
            SalesLineArchive_PT."Qty. Invoiced (Base)" := SalesLine_PT."Qty. Invoiced (Base)" + SalesLine_PT."Qty. to Invoice (Base)";
            // Init Outstanding;
            with SalesLineArchive_PT do
                if "Document Type" in ["Document Type"::"Return Order", "Document Type"::"Credit Memo"] then begin
                    "Outstanding Quantity" := Quantity - "Return Qty. Received";
                    "Outstanding Qty. (Base)" := "Quantity (Base)" - "Return Qty. Received (Base)";
                    "Return Qty. Rcd. Not Invd." := "Return Qty. Received" - "Quantity Invoiced";
                    "Ret. Qty. Rcd. Not Invd.(Base)" := "Return Qty. Received (Base)" - "Qty. Invoiced (Base)";
                end else begin
                    "Outstanding Quantity" := Quantity - "Quantity Shipped";
                    "Outstanding Qty. (Base)" := "Quantity (Base)" - "Qty. Shipped (Base)";
                    "Qty. Shipped Not Invoiced" := "Quantity Shipped" - "Quantity Invoiced";
                    "Qty. Shipped Not Invd. (Base)" := "Qty. Shipped (Base)" - "Qty. Invoiced (Base)";
                end;
            // SalesLine_PT.InitQtyToShip;
            // SalesLine.InitQtyToInvoice;
        end;
    end;

    [Scope('OnPrem')]
    procedure UpdatePurchaseLineQuantities(var PurchaseLineArchive_PT: Record "Purchase Line Archive"; PurchaseLine_PT: Record "Purchase Line")
    begin
        // beterna SKe 17.07.2019
        // Korrektur der Mengen auf Purchase Line bei direkter Buchung einer EK-Bestellung (lief. & fakt.)
        if (PurchaseLine_PT.Quantity <> 0) and (PurchaseLine_PT."Qty. to Receive" <> 0) then begin
            PurchaseLineArchive_PT."Quantity Received" := PurchaseLine_PT."Quantity Received" + PurchaseLine_PT."Qty. to Receive";
            PurchaseLineArchive_PT."Qty. Received (Base)" := PurchaseLine_PT."Qty. Received (Base)" + PurchaseLine_PT."Qty. to Receive (Base)";
            PurchaseLineArchive_PT."Quantity Invoiced" := PurchaseLine_PT."Quantity Invoiced" + PurchaseLine_PT."Qty. to Invoice";
            PurchaseLineArchive_PT."Qty. Invoiced (Base)" := PurchaseLine_PT."Qty. Invoiced (Base)" + PurchaseLine_PT."Qty. to Invoice (Base)";
            //  PurchLine.InitOutstanding;
            with PurchaseLineArchive_PT do
                if "Document Type" in ["Document Type"::"Return Order", "Document Type"::"Credit Memo"] then begin
                    "Outstanding Quantity" := Quantity - "Return Qty. Shipped";
                    "Outstanding Qty. (Base)" := "Quantity (Base)" - "Return Qty. Shipped (Base)";
                    "Return Qty. Shipped Not Invd." := "Return Qty. Shipped" - "Quantity Invoiced";
                    "Ret. Qty. Shpd Not Invd.(Base)" := "Return Qty. Shipped (Base)" - "Qty. Invoiced (Base)";
                end else begin
                    "Outstanding Quantity" := Quantity - "Quantity Received";
                    "Outstanding Qty. (Base)" := "Quantity (Base)" - "Qty. Received (Base)";
                    "Qty. Rcd. Not Invoiced" := "Quantity Received" - "Quantity Invoiced";
                    "Qty. Rcd. Not Invoiced (Base)" := "Qty. Received (Base)" - "Qty. Invoiced (Base)";
                end;
            //  PurchLine.InitQtyToShip;
            //  PurchLine.InitQtyToInvoice;
        end;
    end;

    [Scope('OnPrem')]
    procedure ResetLastPurchArchiv_FN(var PurchHeaderArchive_PT: Record "Purchase Header Archive")
    var
        PurchHeaderArchive_LT: Record "Purchase Header Archive";
        PurchLineArchive_LT: Record "Purchase Line Archive";
    begin
        // beterna SKe 17.07.2019
        // "Letzte archivierte Version" setzen
        PurchHeaderArchive_LT.LockTable();
        if PurchHeaderArchive_LT.Get(PurchHeaderArchive_PT."Document Type",
          PurchHeaderArchive_PT."No.",
          PurchHeaderArchive_PT."Doc. No. Occurrence",
          PurchHeaderArchive_PT."Version No." - 1) then begin

            PurchHeaderArchive_LT."Last archieved version" := false;
            PurchHeaderArchive_LT.Modify();
            PurchLineArchive_LT.SetRange("Document Type", PurchHeaderArchive_LT."Document Type");
            PurchLineArchive_LT.SetRange("Document No.", PurchHeaderArchive_LT."No.");
            PurchLineArchive_LT.SetRange("Doc. No. Occurrence", PurchHeaderArchive_LT."Doc. No. Occurrence");
            PurchLineArchive_LT.SetRange("Version No.", PurchHeaderArchive_LT."Version No.");
            if not PurchHeaderArchive_LT.IsEmpty() then
                PurchLineArchive_LT.ModifyAll("Last archieved version", false);
        end;
    end;

    [Scope('OnPrem')]
    procedure ResetLastSalesArchiv_FN(var SalesHeaderArchive_PT: Record "Sales Header Archive")
    var
        SalesLineArchive_LT: Record "Sales Line Archive";
        SalesHeaderArchive_LT: Record "Sales Header Archive";
    begin
        // beterna SKe 17.07.2019
        // "Letzte archivierte Version" setzen
        SalesHeaderArchive_LT.LockTable();
        if SalesHeaderArchive_LT.Get(SalesHeaderArchive_PT."Document Type",
          SalesHeaderArchive_PT."No.",
          SalesHeaderArchive_PT."Doc. No. Occurrence",
          SalesHeaderArchive_PT."Version No." - 1) then begin

            SalesHeaderArchive_LT."Last archieved version" := false;
            SalesHeaderArchive_LT.Modify();
            SalesLineArchive_LT.SetRange("Document Type", SalesHeaderArchive_LT."Document Type");
            SalesLineArchive_LT.SetRange("Document No.", SalesHeaderArchive_LT."No.");
            SalesLineArchive_LT.SetRange("Doc. No. Occurrence", SalesHeaderArchive_LT."Doc. No. Occurrence");
            SalesLineArchive_LT.SetRange("Version No.", SalesHeaderArchive_LT."Version No.");
            if not SalesLineArchive_LT.IsEmpty() then
                SalesLineArchive_LT.ModifyAll("Last archieved version", false);
        end;
    end;
}

