/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138704 "BET FN Get Src Doc Outbnd Func"
{
    Access = Public;
    Permissions = tabledata "Warehouse Request" = r,
                  tabledata "Warehouse Shipment Header" = rm;

    /// <summary>
    /// GetSingleOutboundDoc_FN.
    /// </summary>
    /// <param name="WhseShptHeader_PT">VAR Record "Warehouse Shipment Header".</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure GetSingleOutboundDoc_FN(var WhseShptHeader_PT: Record "Warehouse Shipment Header"; var IsHandled_P: Boolean)
    var
        WhseRqst_LT: Record "Warehouse Request";
        GetSourceDocuments_LR: Report "Get Source Documents";
        SourceDocSelection_LP: Page "Source Documents";
    begin
        Clear(GetSourceDocuments_LR);
        WhseShptHeader_PT.Find();

        WhseRqst_LT.FilterGroup(2);
        WhseRqst_LT.SetRange(Type, WhseRqst_LT.Type::Outbound);
        WhseRqst_LT.SetRange("Location Code", WhseShptHeader_PT."Location Code");
        WhseRqst_LT.FilterGroup(0);
        WhseRqst_LT.SetRange("Document Status", WhseRqst_LT."Document Status"::Released);
        WhseRqst_LT.SetRange("Completely Handled", false);

        if (WhseShptHeader_PT."BET FN Destination Type" = WhseShptHeader_PT."BET FN Destination Type"::Customer) and
       (WhseShptHeader_PT."BET FN Destination No" <> '') then begin
            WhseRqst_LT.FilterGroup(2);
            WhseRqst_LT.SetRange("Destination Type", WhseRqst_LT."Destination Type"::Customer);
            WhseRqst_LT.SetRange("Destination No.", WhseShptHeader_PT."BET FN Destination No");
            WhseRqst_LT.SetRange("BET FN Bill-to Customer No.", WhseShptHeader_PT."BET FN Bill-to Customer No.");
            WhseRqst_LT.FilterGroup(0);
        end;

        SourceDocSelection_LP.LookupMode(true);
        SourceDocSelection_LP.SetTableView(WhseRqst_LT);
        IsHandled_P := true;
        if SourceDocSelection_LP.RunModal() <> Action::LookupOK then
            exit;
        SourceDocSelection_LP.GetResult(WhseRqst_LT);

        GetSourceDocuments_LR.SetSuppressCommit(true);
        GetSourceDocuments_LR.SetOneCreatedShptHeader(WhseShptHeader_PT);
        GetSourceDocuments_LR.SetSkipBlocked(true);
        GetSourceDocuments_LR.UseRequestPage(false);
        WhseRqst_LT.SetRange("Location Code", WhseShptHeader_PT."Location Code");
        GetSourceDocuments_LR.SetTableView(WhseRqst_LT);
        GetSourceDocuments_LR.RunModal();

        WhseShptHeader_PT.Get(WhseShptHeader_PT."No.");

        WhseShptHeader_PT."Document Status" :=
          WhseShptHeader_PT.GetShipmentStatus(0);
        WhseShptHeader_PT.Modify();

        OnAfterGetSingleOutboundDoc_FN(WhseShptHeader_PT);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetSingleOutboundDoc_FN(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    begin
    end;
}

