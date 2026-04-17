/// <summary>
/// Codeunit BET FN Post Consumptions NAS (ID 5079391).
/// </summary>
codeunit 5079391 "BET FN Post Consumptions NAS"
{
    Access = Public;
    Permissions = tabledata "BET FN Post Consumptions" = rm;

    var
        ReceiptNoGlobal: Code[20];

    trigger OnRun()
    begin
        Post();
    end;

    local procedure Post()
    var
        BETFNPostConsumptions: Record "BET FN Post Consumptions";
        BETFNPostConsumptions2: Record "BET FN Post Consumptions";
        BETFNPostingCompProvMgt: Codeunit "BET FN Posting Comp Prov Mgt";
    begin
        BETFNPostConsumptions.Reset();
        BETFNPostConsumptions.SetCurrentKey(Posted, "Not Needed", "Has Error");
        BETFNPostConsumptions.SetRange(Posted, false);
        BETFNPostConsumptions.SetRange("Not Needed", false);
        BETFNPostConsumptions.SetRange("Has Error", false);
        if ReceiptNoGlobal <> '' then
            BETFNPostConsumptions.SetRange("Purch. Rcpt. No.", ReceiptNoGlobal);
        if BETFNPostConsumptions.FindSet(false) then
            repeat
                BETFNPostConsumptions2.Get(BETFNPostConsumptions."Purch. Rcpt. No.");
                Clear(BETFNPostingCompProvMgt);
                if not Codeunit.Run(Codeunit::"BET FN Posting Comp Prov Mgt", BETFNPostConsumptions2) then begin
                    //if not BETFNPostingCompProvMgt.Run(BETFNPostConsumptions2) then begin
                    //BETFNPostingCompProvMgt.Run(BETFNPostConsumptions2);
                    BETFNPostConsumptions2."Has Error" := true;
                    BETFNPostConsumptions2."Error Text" := CopyStr(GetLastErrorText(), 1, 250);
                    BETFNPostConsumptions2.Modify();
                end;
                Commit(); // persist the current changes before processing the next record
            until BETFNPostConsumptions.Next() = 0;
    end;

    /// <summary>
    /// SetReceiptNo.
    /// </summary>
    /// <param name="ReceiptNo">Code[20].</param>
    procedure SetReceiptNo(ReceiptNo: Code[20])
    begin
        ReceiptNoGlobal := ReceiptNo;
    end;

    /// <summary>
    /// ResetErrorsPostConsumptionEntry.
    /// </summary>
    /// <param name="BETFNPostConsumptions">Record "BET FN Post Consumptions".</param>
    procedure ResetErrorsPostConsumptionEntry(BETFNPostConsumptions: Record "BET FN Post Consumptions")
    begin
        BETFNPostConsumptions.TestField(Posted, false);
        BETFNPostConsumptions."Has Error" := false;
        BETFNPostConsumptions."Error Text" := '';
        BETFNPostConsumptions.Modify();
    end;
}