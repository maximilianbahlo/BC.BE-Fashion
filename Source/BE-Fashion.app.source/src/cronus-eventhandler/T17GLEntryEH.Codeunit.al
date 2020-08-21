/// <summary>
/// Codeunit contains event subscribers for table 17 G/L Entry".
/// </summary>
codeunit 5407800 "T_17_G/L Entry_EH"
{
    [EventSubscriber(ObjectType::Table, Database::"G/L Entry", 'OnAfterCopyGLEntryFromGenJnlLine', '', false, false)]
    local procedure OnAfterCopyGLEntryFromGenJnlLine(var GLEntry: Record "G/L Entry"; var GenJournalLine: Record "Gen. Journal Line")
    begin
        CopyICFieldsFN(GLEntry, GenJournalLine);
    end;

    local procedure CopyICFieldsFN(var GLEntry: Record "G/L Entry"; var GenJournalLine: Record "Gen. Journal Line")
    begin
        GLEntry."IC Transaction No." := GenJournalLine."IC Transaction No.";  // Fashion IC
    end;
}

