/// <summary>
/// [ingredient]
/// Modules: 
/// </summary>
codeunit 5079357 "BET FN Ingredient Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Fibre" = r,
                      tabledata "BET FN Ingredient Content" = rm,
                      tabledata "BET FN Ingredient Content Line" = r;

    /// <summary>
    /// Check if assigning of fibres is coreect.
    /// </summary>
    /// <param name="BETFNIngredientContent"></param>
    procedure CheckPercentageOfAssignedFibres(BETFNIngredientContent: Record "BET FN Ingredient Content")
    var
        BETFNIngredientContentLine: Record "BET FN Ingredient Content Line";
        FibreAssignedWithPercentageZeroErr: Label 'In Ingredient Content %1 Fibre assigned with percentage = 0.', Comment = '%1: BETFNIngredientContent.Code';
        FibreAssignedWithSumPercentageErr: Label 'In Ingredient Content %1 Sum of Fibre percentage is not equal to 100.', Comment = '%1: BETFNIngredientContent.Code';
    begin
        if BETFNIngredientContent.Code = '' then
            exit;

        BETFNIngredientContentLine.Reset();
        BETFNIngredientContentLine.SetRange("Ingredient Content", BETFNIngredientContent.Code);
        if BETFNIngredientContentLine.IsEmpty() then
            exit;

        BETFNIngredientContentLine.SetRange("Fibre %", 0);
        if not BETFNIngredientContentLine.IsEmpty() then
            Error(FibreAssignedWithPercentageZeroErr, BETFNIngredientContent.Code);

        BETFNIngredientContentLine.SetRange("Fibre %");
        BETFNIngredientContentLine.CalcSums("Fibre %");
        if BETFNIngredientContentLine."Fibre %" <> 100 then
            Error(FibreAssignedWithSumPercentageErr, BETFNIngredientContent.Code);
    end;

    /// <summary>
    /// Generate Ingredient Content Description.
    /// </summary>
    /// <param name="BETFNIngredientContent"></param>
    procedure GenerateIngredientContentDescription(var BETFNIngredientContent: Record "BET FN Ingredient Content")
    var
        BETFNIngredientContentLocal: Record "BET FN Ingredient Content";
        BETFNIngredientContentLine: Record "BET FN Ingredient Content Line";
        BETFNFibre: Record "BET FN Fibre";
        IsHandled: Boolean;
        IngredientText: Text;
    begin
        if not BETFNIngredientContentLocal.Get(BETFNIngredientContent.Code) then
            exit;

        OnBeforeGenerateIngredientContentDescription2(BETFNIngredientContent, BETFNIngredientContentLine, IsHandled);
        if IsHandled then
            exit;

        BETFNIngredientContentLine.Reset();
        BETFNIngredientContentLine.SetCurrentKey("Fibre %");
        BETFNIngredientContentLine.SetRange("Ingredient Content", BETFNIngredientContent.Code);
        BETFNIngredientContentLine.SetAscending("Fibre %", false);
        if BETFNIngredientContentLine.Find('-') then
            repeat
                BETFNFibre.Get(BETFNIngredientContentLine."Fibre");
                if IngredientText = '' then
                    IngredientText := Format(BETFNIngredientContentLine."Fibre %") + '% ' + BETFNFibre.Description
                else
                    IngredientText := IngredientText + ', ' + Format(BETFNIngredientContentLine."Fibre %") + '% ' + BETFNFibre.Description;
            until BETFNIngredientContentLine.Next() = 0;

        if BETFNIngredientContent.Description <> IngredientText then begin
            BETFNIngredientContent.Description := CopyStr(IngredientText, 1, MaxStrLen(BETFNIngredientContent.Description));
            BETFNIngredientContent.Modify();
        end;

        OnAfterGenerateIngredientContentDescription2(BETFNIngredientContent, IngredientText, BETFNIngredientContentLine);
    end;

    procedure CheckIngredientContentExist(BETFNIngredientContent: Record "BET FN Ingredient Content"): Text;
    var
        BETFNIngredientContentLocal: Record "BET FN Ingredient Content";
        InformationTextLbl: Label 'Fibre Assignement already exists in ingredient content %1.', Comment = '%1: BETFNIngredientContentLocal.Code';
    begin
        if BETFNIngredientContent.Description = '' then
            exit('');

        BETFNIngredientContentLocal.Reset();
        BETFNIngredientContentLocal.SetFilter("Code", '<>%1', BETFNIngredientContent.Code);
        BETFNIngredientContentLocal.SetRange("Description", BETFNIngredientContent.Description);
        if BETFNIngredientContentLocal.FindFirst() then
            exit(StrSubstNo(InformationTextLbl, BETFNIngredientContentLocal.Code));
    end;

    [Obsolete('Replaced by OnBeforeGenerateIngredientContentDescription2. Second Variable is false', '25.4')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeGenerateIngredientContentDescription(var Rec: Record "BET FN Ingredient Content"; var BETFNIngredientContent: Record "BET FN Ingredient Content"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('Replaced by OnAfterGenerateIngredientContentDescription2. Second Variable is false', '25.4')]
    [IntegrationEvent(false, false)]
    local procedure OnAfterGenerateIngredientContentDescription(var Rec: Record "BET FN Ingredient Content"; IngredientText: Text; var BETFNIngredientContent: Record "BET FN Ingredient Content")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGenerateIngredientContentDescription2(var Rec: Record "BET FN Ingredient Content"; var BETFNIngredientContentLine: Record "BET FN Ingredient Content Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGenerateIngredientContentDescription2(var Rec: Record "BET FN Ingredient Content"; IngredientText: Text; var BETFNIngredientContentLine: Record "BET FN Ingredient Content Line")
    begin
    end;

}