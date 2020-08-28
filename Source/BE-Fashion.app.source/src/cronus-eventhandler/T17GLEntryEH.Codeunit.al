/// <summary>
/// Codeunit contains event subscribers for table 17 G/L Entry".
/// Modules: [intercompany]
/// </summary>
codeunit 5407800 "T_17_G/L Entry_EH"
{
    [EventSubscriber(ObjectType::Table, Database::"G/L Entry", 'OnAfterCopyGLEntryFromGenJnlLine', '', false, false)]
    local procedure OnAfterCopyGLEntryFromGenJnlLine_FN(var GLEntry: Record "G/L Entry"; var GenJournalLine: Record "Gen. Journal Line")
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        // [intercompany] Copy IC Transaction No. to GLEntry.
        ICPostingMgt_LC.CopyICFieldsToGLEntry(GLEntry, GenJournalLine);
    end;
}

