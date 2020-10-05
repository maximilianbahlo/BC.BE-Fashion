/// <summary>
/// Codeunit contains event subscribers for codeunit 81 "Sales-Post (Yes/No)".
/// Modules: [intercompany]
/// </summary>
codeunit 5407838 C_81_SalesPostYesNo_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post (Yes/No)", 'OnBeforeConfirmSalesPost', '', false, false)]
    local procedure OnBeforeConfirmSalesPost_FN(var SalesHeader: Record "Sales Header"; var HideDialog: Boolean; var IsHandled: Boolean)
    var
        SalesPostYesNoFunctions_LC: Codeunit "Sales-PostYesNo Functions";

        SalesPostICPostingFunct_LC: Codeunit "Sales-Post IC-Posting Funct.";
    begin
        // [intercompany] Check if sales header can be posted via intercompany.
        SalesPostICPostingFunct_LC.CheckICDocument(SalesHeader);

        // [cronus-object-functions] Call cod 80 Sales-Post without commit.
        SalesPostYesNoFunctions_LC.SalesPostYesNo_FN(SalesHeader, HideDialog, IsHandled);
    end;
}

