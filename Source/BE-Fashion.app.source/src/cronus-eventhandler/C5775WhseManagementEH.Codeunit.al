codeunit 5407904 C_5775_WhseManagement_EH
{
    // beterna SKe 24.07.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 5775, 'OnAfterGetSourceDocument', '', false, false)]
    local procedure OnAfterGetSourceDocument_FN(SourceType: Integer; SourceSubtype: Integer; var SourceDocument: Option; var IsHandled: Boolean)
    var
        WhseManagementFunctions_LC: Codeunit "Whse. Management Functions";
    begin
        // beterna SKe 24.07.2019
        // SourceDocument Aviszeilen
        WhseManagementFunctions_LC.HandleAdviceSourceType_FN(SourceType, SourceDocument, IsHandled);
    end;
}

