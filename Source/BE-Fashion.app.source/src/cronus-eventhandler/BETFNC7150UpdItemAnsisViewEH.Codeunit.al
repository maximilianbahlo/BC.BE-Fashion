/// <summary>
/// Codeunit contains event subscribers for codeunit 7150 "Update Item Analysis View".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407791 "BET FN C7150UpdItemAnsisViewEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Update Item Analysis View", 'OnBeforeUpdateAll', '', false, false)]
    local procedure OnBeforeUpdateAll(var IsHandled: Boolean)
    var
        ItemAnalysisFunctions_LC: Codeunit "BET FN Item Analysis Functions";
    begin
        // [cronus-object-functions]
        ItemAnalysisFunctions_LC.CheckItemAnalysisViewDisabled_FN(IsHandled);
    end;
}

