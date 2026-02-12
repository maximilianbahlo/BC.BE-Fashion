/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079421 "BET FN Release Purch Doc Funcs"
{
    Access = Public;
    Permissions = tabledata "Purchase Line" = rm,
                  tabledata "BET FN Fashion Setup" = r;

    /// <summary>
    /// SetStatusOnPurchLinesOnReopen_FN.
    /// </summary>
    /// <param name="PurchHeader_PT">Record "Purchase Header".</param>
    procedure SetStatusOnPurchLinesOnReopen_FN(PurchHeader_PT: Record "Purchase Header")
    var
        PurchLine_LT: Record "Purchase Line";
    begin
        // Status auf Purchase Lines setzen (Reopen)
        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
        PurchLine_LT.ModifyAll("BET FN Status", PurchHeader_PT.Status);
    end;

    /// <summary>
    /// SetStatusOnPurchLinesOnRelease_FN.
    /// </summary>
    /// <param name="PurchHeader_PT">Record "Purchase Header".</param>
    /// <param name="LinesWereModified_P">VAR Boolean.</param>
    procedure SetStatusOnPurchLinesOnRelease_FN(PurchHeader_PT: Record "Purchase Header"; var LinesWereModified_P: Boolean)
    var
        PurchLine_LT: Record "Purchase Line";
    begin
        // Status auf Purchase Lines setzen (Release)
        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
        PurchLine_LT.ModifyAll("BET FN Status", PurchHeader_PT.Status);
        LinesWereModified_P := true;
    end;

    procedure CheckDirectUnitCostExists_FN(PurchHeader_PT: Record "Purchase Header")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        PurchLine_LT: Record "Purchase Line";
        IsHandled: Boolean;
        NoXForDocumentNoErr: Label 'No %5 for Document No. %1 Line No. %2 (Item No. %3, Variant %4).', Comment = '%1 %2 %3 %4 %5';
    begin
        OnBeforeCheckDirectUnitCostExists_FN(PurchHeader_PT, IsHandled);
        if IsHandled then
            exit;

        if PurchHeader_PT."BET FN Created From Commission" then
            exit;

        if not FashionSetup_LT.Get() then
            exit;

        if not FashionSetup_LT."Check Purch Direct Unit Cost" then
            exit;

        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No.");
        PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
        PurchLine_LT.SetFilter(Type, '<>%1', PurchLine_LT.Type::" ");
        PurchLine_LT.SetFilter("No.", '<>%1', '');
        PurchLine_LT.SetFilter(Quantity, '<>%1', 0);
        PurchLine_LT.SetFilter("Direct Unit Cost", '=%1', 0);

        if not PurchLine_LT.IsEmpty() then begin
            PurchLine_LT.FindFirst();
            Error(NoXForDocumentNoErr,
                  PurchLine_LT."Document No.",
                  PurchLine_LT."Line No.",
                  PurchLine_LT."No.",
                  PurchLine_LT."Variant Code",
                  PurchLine_LT.FieldCaption("Direct Unit Cost"));
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckDirectUnitCostExists_FN(PurchHeader_PT: Record "Purchase Header"; var IsHandled: Boolean)
    begin
    end;
}

