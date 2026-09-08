/// <summary>
/// Codeunit contains event subscribers for codeunit 81 "Sales-Post (Yes/No)".
/// Modules: [intercompany]
/// </summary>
codeunit 5407838 "BET FN C81SalesPostYesNoEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post (Yes/No)", OnBeforeConfirmSalesPost, '', false, false)]
    local procedure SalesPostYesNo_OnBeforeConfirmSalesPost(var SalesHeader: Record "Sales Header"; var HideDialog: Boolean; var IsHandled: Boolean)
    var
        SalesPostICPostingFunct_LC: Codeunit "BET FN Sales Post IC Post Func";
        SalesPostYesNoFunctions_LC: Codeunit "BET FN Sales Post Yes No Funcs";
    begin
        // [intercompany] Check if sales header can be posted via intercompany.
        SalesPostICPostingFunct_LC.CheckICDocument(SalesHeader);

        // [cronus-object-functions] Call cod 80 Sales-Post without commit.
        SalesPostYesNoFunctions_LC.SalesPostYesNo_FN(SalesHeader, HideDialog, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post (Yes/No)", OnBeforeOnRun, '', false, false)]
    local procedure SalesPostYesNo_OnBeforeOnRun(var SalesHeader: Record "Sales Header")
    var
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
    begin
        // [ic-drop-shipping]
        BETFNICDropShippingMgt.CheckAllowManualPost(SalesHeader);
    end;
}

