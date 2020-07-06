codeunit 5407636 T_44_SalesCommentLine_EH
{
    // beterna KWE 08.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Comment Line", 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsert(var Rec: Record "Sales Comment Line"; RunTrigger: Boolean)
    var
        SalesCommentLineFunctions_LC: Codeunit "Sales Comment Line Functions";
    begin
        // beterna KWE 08.08.2019
        // Set FN categorization fields on Sales Comment Line
        if RunTrigger then
            SalesCommentLineFunctions_LC.OnInsert_FN(Rec);
    end;
}

