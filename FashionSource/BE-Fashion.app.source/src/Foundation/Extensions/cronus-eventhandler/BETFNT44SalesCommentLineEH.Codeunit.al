/// <summary>
/// Codeunit contains event subscribers for table 44 "Sales Comment Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407636 "BET FN T44SalesCommentLineEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Sales Comment Line", OnBeforeInsertEvent, '', false, false)]
    local procedure SalesCommentLine_OnBeforeInsertEvent(var Rec: Record "Sales Comment Line"; RunTrigger: Boolean)
    var
        SalesCommentLineFunctions_LC: Codeunit "BET FN Sales Comment Ln Funcs";
    begin
        // [cronus-object-functions] Set FN categorization fields on Sales Comment Line.
        if RunTrigger then
            SalesCommentLineFunctions_LC.OnInsert_FN(Rec);
    end;
}

