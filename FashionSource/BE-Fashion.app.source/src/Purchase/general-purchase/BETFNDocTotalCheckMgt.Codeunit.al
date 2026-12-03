/// <summary>
/// [cronus-object-functions]
/// Modules: [edi]
/// </summary>
codeunit 5407541 "BET FN Doc. Total Check Mgt"
{
    Access = Public;
    Permissions = tabledata "Purchases & Payables Setup" = r;

    procedure IsDocTotalCheckActive(PurchaseHeader: Record "Purchase Header"): Boolean
    var
        PurchSetup: Record "Purchases & Payables Setup";
    begin
        if not (PurchaseHeader."Document Type" in [PurchaseHeader."Document Type"::Invoice, PurchaseHeader."Document Type"::"Credit Memo"]) then
            exit(false);

        PurchSetup.GetRecordOnce();
        if not PurchSetup.ShouldDocumentTotalAmountsBeChecked(PurchaseHeader) then
            exit(false);

        exit(IsDocTypeInScope(PurchaseHeader."Document Type", PurchSetup."BET FN Doc. Total Check Scope"));
    end;

    procedure IsDocTypeInScope(DocumentType: Enum "Purchase Document Type"; Scope: Enum "BET FN Doc. Total Check Scope"): Boolean
    begin
        case DocumentType of
            Enum::"Purchase Document Type"::Invoice:
                exit(Scope in [Enum::"BET FN Doc. Total Check Scope"::"Invoice and Credit Memo", Enum::"BET FN Doc. Total Check Scope"::Invoice]);
            Enum::"Purchase Document Type"::"Credit Memo":
                exit(Scope in [Enum::"BET FN Doc. Total Check Scope"::"Invoice and Credit Memo", Enum::"BET FN Doc. Total Check Scope"::"Credit Memo"]);
        end;
        exit(false);
    end;

    procedure ClearDocTotalDifferences(var PurchaseHeader: Record "Purchase Header")
    begin
        if not (PurchaseHeader."Document Type" in [PurchaseHeader."Document Type"::Invoice, PurchaseHeader."Document Type"::"Credit Memo"]) then
            exit;

        PurchaseHeader."BET FN Doc. Amount Incl. VAT D" := 0;
        PurchaseHeader."BET FN Doc. Amount VAT D" := 0;
        // Speichern nötig: Das Reopen-Event läuft nach dem Modify des Belegs.
        PurchaseHeader.Modify(false);
    end;

    procedure CalcDocTotalDifferences(var PurchaseHeader: Record "Purchase Header")
    begin
        PurchaseHeader."BET FN Doc. Amount Incl. VAT D" := 0;
        PurchaseHeader."BET FN Doc. Amount VAT D" := 0;
        if not IsDocTotalCheckActive(PurchaseHeader) then
            exit;

        PurchaseHeader.CalcFields("Amount Including VAT", Amount);
        PurchaseHeader."BET FN Doc. Amount Incl. VAT D" := PurchaseHeader."Doc. Amount Incl. VAT" - PurchaseHeader."Amount Including VAT";
        PurchaseHeader."BET FN Doc. Amount VAT D" := PurchaseHeader."Doc. Amount VAT" - (PurchaseHeader."Amount Including VAT" - PurchaseHeader.Amount);
    end;

    procedure IsDocTotalDiffVisible(DocumentType: Enum "Purchase Document Type"): Boolean
    var
        PurchaseHeader: Record "Purchase Header";
    begin
        PurchaseHeader."Document Type" := DocumentType;
        exit(IsDocTotalCheckActive(PurchaseHeader));
    end;
}
