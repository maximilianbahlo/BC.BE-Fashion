/// <summary>
/// Codeunit contains event subscribers for codeunit 42 "CaptionManagement".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407747 "BET FN C42CaptionMgtEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Caption Class", OnResolveCaptionClass, '', false, false)]
    local procedure CaptionClass_OnResolveCaptionClass(CaptionArea: Text; CaptionExpr: Text; Language: Integer; var Caption: Text; var Resolved: Boolean)
    var
        BETFNCaptionMgtFuncs: Codeunit "BET FN Caption Mgt Funcs";
    begin
        BETFNCaptionMgtFuncs.GetCaptionFromCaptionArea(CaptionArea, CaptionExpr, Language, Caption, Resolved);
    end;
}

