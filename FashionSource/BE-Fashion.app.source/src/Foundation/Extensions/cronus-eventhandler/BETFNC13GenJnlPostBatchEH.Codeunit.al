/// <summary>
/// Codeunit contains event subscribers for codeunit 13 "Gen. Jnl.-Post Batch".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407767 "BET FN C13GenJnlPostBatchEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Batch", OnPostAllocationsOnBeforeCopyFromGenJnlAlloc, '', false, false)]
    local procedure OnPostAllocationsOnBeforeCopyFromGenJnlAlloc(var GenJournalLine: Record "Gen. Journal Line"; var AllocateGenJournalLine: Record "Gen. Journal Line"; var Reversing: Boolean)
    var
        GenJnlLineFunctions_LC: Codeunit "BET FN General Jnl Ln Funcs";
    begin
        // [cronus-object-functions] Fill external document no.
        GenJnlLineFunctions_LC.FillExtDocNo(GenJournalLine, AllocateGenJournalLine);
    end;
}

