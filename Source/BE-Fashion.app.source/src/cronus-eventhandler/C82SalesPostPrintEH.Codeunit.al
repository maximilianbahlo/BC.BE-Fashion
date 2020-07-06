codeunit 5407839 C_82_SalesPostPrint_EH
{
    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post + Print", 'OnBeforeConfirmPost', '', false, false)]
    local procedure OnBeforeConfirmPost_FN(var SalesHeader: Record "Sales Header"; var HideDialog: Boolean; var IsHandled: Boolean; var SendReportAsEmail: Boolean; var DefaultOption: Integer)
    var
        SalesPostPrintFN_LC: Codeunit "Sales-Post + Print FN";
    begin
        // beterna SKe 12.07.2019
        // Ersetzt Cronus COD82 Sales-Post + Print
        SalesPostPrintFN_LC.Code(SalesHeader, HideDialog, IsHandled, SendReportAsEmail, DefaultOption);
    end;
}

