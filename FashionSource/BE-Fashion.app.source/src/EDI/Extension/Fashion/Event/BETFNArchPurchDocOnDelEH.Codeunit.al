codeunit 5232666 "BET FN ArchPurchDoc. OnDel EH"
{
    Access = Internal;
    Permissions = tabledata "BET FN IN INVOIC Header" = rmd;

    /// <summary>
    /// Handles cleanup and deletion of related BET FN IN INVOIC Header records after storing a purchase document.
    /// </summary>
    /// <param name="PurchaseHeader">Record "Purchase Header".</param>
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforeDeleteAfterPosting, '', false, false)]
    local procedure PurchPost_OnBeforeDeleteAfterPosting(var PurchaseHeader: Record "Purchase Header")
    var
        BETFNININVOICHeader: Record "BET FN IN INVOIC Header";
    begin
        if (PurchaseHeader."Document Type" in [PurchaseHeader."Document Type"::Invoice, PurchaseHeader."Document Type"::"Credit Memo"]) and (PurchaseHeader."BET FN Source Type" in [Database::"BET FN IN INVOIC Header"]) and (PurchaseHeader."BET FN Source No" <> '') then begin
            BETFNININVOICHeader.ReadIsolation(BETFNININVOICHeader.ReadIsolation::UpdLock);

            if PurchaseHeader."BET FN Source Type" <> Database::"BET FN IN INVOIC Header" then
                exit;
            if BETFNININVOICHeader.Get(PurchaseHeader."BET FN Source No") then begin
                BETFNININVOICHeader."Posted Document No." := PurchaseHeader."Last Posting No.";
                BETFNININVOICHeader.Modify();

                BETFNININVOICHeader.Delete(true);
            end;
        end;
    end;
}