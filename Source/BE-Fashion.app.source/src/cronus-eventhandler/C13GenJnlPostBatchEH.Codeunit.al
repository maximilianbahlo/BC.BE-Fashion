codeunit 5407767 C_13_GenJnlPostBatch_EH
{
    // beterna CLI 03.04.19 Objekt angelegt, Code-Isolierung: FN-Code aus COD13 ausgelagert
    // beterna CLI 15.05.19 Subscriber auf Event aus zukünftigem Release umgestellt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Batch", 'OnPostAllocationsOnBeforeCopyFromGenJnlAlloc', '', false, false)]
    local procedure OnPostAllocationsOnBeforeCopyFromGenJnlAlloc(var GenJournalLine: Record "Gen. Journal Line"; var AllocateGenJournalLine: Record "Gen. Journal Line"; var Reversing: Boolean)
    var
        GenJnlLineFunctions_LC: Codeunit "Gen. Jnl. Line Functions";
    begin
        // beterna CLI 15.05.19
        GenJnlLineFunctions_LC.OnPostAllocationsOnBeforeCopyFromGenJnlAlloc_FN(GenJournalLine, AllocateGenJournalLine);
    end;
}

