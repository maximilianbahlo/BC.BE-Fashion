/// <summary>
/// Codeunit contains event subscribers for table 17 G/L Entry".
/// Modules: [intercompany]
/// </summary>
codeunit 5407800 "BET FN T17GLEntryEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"G/L Entry", OnAfterCopyGLEntryFromGenJnlLine, '', false, false)]
    local procedure GLEntry_OnAfterCopyGLEntryFromGenJnlLine(var GLEntry: Record "G/L Entry"; var GenJournalLine: Record "Gen. Journal Line")
    var
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
    begin
        // [intercompany] Copy IC Transaction No. to GLEntry.
        ICPostingMgt_LC.CopyICFieldsToGLEntry(GLEntry, GenJournalLine);
    end;
}

