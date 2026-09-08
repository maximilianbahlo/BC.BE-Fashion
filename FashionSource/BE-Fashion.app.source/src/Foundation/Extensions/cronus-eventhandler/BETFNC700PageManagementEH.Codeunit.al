/// <summary>
/// Codeunit contains event subscribers for codeunit 700 "Page Management".
/// Modules: [cronus-object-functions] 
/// </summary>

codeunit 5079366 "BET FN C700 PageManagement EH"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Page Management", OnConditionalCardPageIDNotFound, '', false, false)]
    local procedure PageManagement_OnConditionalCardPageIdNotFound(RecordRef: RecordRef; var CardPageID: Integer)
    var
        BETFNPageMgtFuncs: Codeunit "BET FN Page Mgt Funcs";
    begin
        BETFNPageMgtFuncs.GetConditionalCardPageID(RecordRef, CardPageID);
    end;
}