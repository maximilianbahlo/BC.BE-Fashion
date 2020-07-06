codeunit 5407744 C_700_PageManagement_EH
{
    // beterna CLI 17.05.19 Objekt angelegt, Code-Isolierung: FN-Code aus COD700 ausgelagert


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Page Management", 'OnAfterGetPageID', '', false, false)]
    local procedure OnAfterGetPageID(RecordRef: RecordRef; var PageID: Integer)
    var
        PageManagementFunctions_LC: Codeunit "Page Management Functions";
    begin
        // beterna CLI 17.05.19
        PageManagementFunctions_LC.GetPageID_FN(RecordRef, PageID);
    end;
}

