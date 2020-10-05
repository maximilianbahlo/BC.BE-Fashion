/// <summary>
/// Codeunit contains event subscribers for codeunit 42 "CaptionManagement".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407747 C_42_CaptionManagement_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Caption Class", 'OnResolveCaptionClass', '', false, false)]
    local procedure OnResolveCaptionClassGetSizeAndTranslate_FN(CaptionArea: Text; CaptionExpr: Text; Language: Integer; var Caption: Text; var Resolved: Boolean)
    var
        CaptionManagementFunctions_LC: Codeunit "CaptionManagement Functions";
    begin
        // [cronus-object-functions] Get sizes of size run as caption
        CaptionManagementFunctions_LC.CallGetSizeAndTranslate(CaptionArea, CaptionExpr, Language, Caption, Resolved)
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Caption Class", 'OnResolveCaptionClass', '', false, false)]
    local procedure OnResolveCaptionClassSizeTranslate_FN(CaptionArea: Text; CaptionExpr: Text; Language: Integer; var Caption: Text; var Resolved: Boolean)
    var
        CaptionManagementFunctions_LC: Codeunit "CaptionManagement Functions";
    begin
        // [cronus-object-functions] Get size as caption
        CaptionManagementFunctions_LC.CallSizeTranslate(CaptionArea, CaptionExpr, Language, Caption, Resolved)
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Caption Class", 'OnResolveCaptionClass', '', false, false)]
    local procedure OnResolveCaptionClassDimTranslate_FN(CaptionArea: Text; CaptionExpr: Text; Language: Integer; var Caption: Text; var Resolved: Boolean)
    var
        CaptionManagementFunctions_LC: Codeunit "CaptionManagement Functions";
    begin
        // [cronus-object-functions] Get FN dimension description as caption
        CaptionManagementFunctions_LC.CallDimTranslate(CaptionArea, CaptionExpr, Language, Caption, Resolved)
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Caption Class", 'OnResolveCaptionClass', '', false, false)]
    local procedure OnResolveCaptionClassGetPlanningIndexAndTran_FN(CaptionArea: Text; CaptionExpr: Text; Language: Integer; var Caption: Text; var Resolved: Boolean)
    var
        CaptionManagementFunctions_LC: Codeunit "CaptionManagement Functions";
    begin
        // [cronus-object-functions] Get planning document caption
        CaptionManagementFunctions_LC.CallGetPlanningIndexAndTran(CaptionArea, CaptionExpr, Language, Caption, Resolved)
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Caption Class", 'OnResolveCaptionClass', '', false, false)]
    local procedure OnResolveCaptionClassDefaultDimTranslate_FN(CaptionArea: Text; CaptionExpr: Text; Language: Integer; var Caption: Text; var Resolved: Boolean)
    var
        CaptionManagementFunctions_LC: Codeunit "CaptionManagement Functions";
    begin
        // [cronus-object-functions] Get shortcut/ global dimension as caption
        CaptionManagementFunctions_LC.CallDimCaptionClassTranslate(CaptionArea, CaptionExpr, Language, Caption, Resolved)
    end;
}

