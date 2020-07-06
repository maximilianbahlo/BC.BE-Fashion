codeunit 5407747 C_42_CaptionManagement_EH
{
    // beterna CLI 16.05.19 - Objekt erstellt, Code-Isolierung: FN-Code aus alter COD42 in COD5079429 ausgelagert, je Caption Area ein Subscriber angelegt
    // beterna KWE 20.08.2019 - "OnResolveCaptionClassDefaultDimTranslate_FN" angelegt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Caption Class", 'OnResolveCaptionClass', '', false, false)]
    local procedure OnResolveCaptionClassGetSizeAndTranslate_FN(CaptionArea: Text; CaptionExpr: Text; Language: Integer; var Caption: Text; var Resolved: Boolean)
    var
        CaptionManagementFunctions_LC: Codeunit "CaptionManagement Functions";
    begin
        // beterna CLI 16.05.19
        if CaptionArea = '10' then begin
            Caption := CaptionManagementFunctions_LC.GetSizeAndTranslate_FN(CaptionExpr);
            Resolved := true;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Caption Class", 'OnResolveCaptionClass', '', false, false)]
    local procedure OnResolveCaptionClassSizeTranslate_FN(CaptionArea: Text; CaptionExpr: Text; Language: Integer; var Caption: Text; var Resolved: Boolean)
    var
        CaptionManagementFunctions_LC: Codeunit "CaptionManagement Functions";
    begin
        // beterna CLI 16.05.19
        if CaptionArea = '11' then begin
            Caption := CaptionManagementFunctions_LC.SizeTranslate_FN(CaptionExpr);
            Resolved := true;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Caption Class", 'OnResolveCaptionClass', '', false, false)]
    local procedure OnResolveCaptionClassDimTranslate_FN(CaptionArea: Text; CaptionExpr: Text; Language: Integer; var Caption: Text; var Resolved: Boolean)
    var
        CaptionManagementFunctions_LC: Codeunit "CaptionManagement Functions";
    begin
        // beterna CLI 16.05.19
        if CaptionArea = '12' then begin
            Caption := CaptionManagementFunctions_LC.DimTranslate_FN(CaptionExpr);
            Resolved := true;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Caption Class", 'OnResolveCaptionClass', '', false, false)]
    local procedure OnResolveCaptionClassGetPlanningIndexAndTran_FN(CaptionArea: Text; CaptionExpr: Text; Language: Integer; var Caption: Text; var Resolved: Boolean)
    var
        CaptionManagementFunctions_LC: Codeunit "CaptionManagement Functions";
    begin
        // beterna CLI 16.05.19
        if CaptionArea = '13' then begin
            Caption := CaptionManagementFunctions_LC.GetPlanningIndexAndTran_FN(CaptionExpr);
            Resolved := true;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Caption Class", 'OnResolveCaptionClass', '', false, false)]
    local procedure OnResolveCaptionClassDefaultDimTranslate_FN(CaptionArea: Text; CaptionExpr: Text; Language: Integer; var Caption: Text; var Resolved: Boolean)
    var
        CaptionManagementFunctions_LC: Codeunit "CaptionManagement Functions";
    begin
        // beterna KWE 20.08.2019
        if CaptionArea = '5079200' then begin
            Caption := CaptionManagementFunctions_LC.DimCaptionClassTranslate_FN(Language, CaptionExpr);
            Resolved := true;
        end;
    end;
}

