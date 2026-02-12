/// <summary>
/// [item-journal]
/// Modules: 
/// </summary>
codeunit 5232570 "BET FN Item Jnl Tmplt Funcs"
{
    Access = Public;
    ObsoleteState = Pending;
    ObsoleteReason = '#47125 Pending removal - Use standard page Item Journal (40, Worksheet) (will be removed on version 30.0)';
    ObsoleteTag = '27.1';

    [Obsolete('#47125 Pending removal - Use standard page Item Journal (40, Worksheet) (will be removed on version 30.0)', '27.1')]
    procedure OnAfterValidateType(ItemJournalTemplate_PT: Record "Item Journal Template"; SourceCodeSetup_PT: Record "Source Code Setup")
    begin
        // Übernommen aus TAB82 "Item Journal Template" Type - OnValidate().

        case ItemJournalTemplate_PT.Type of
            ItemJournalTemplate_PT.Type::Item:
                begin
                    ItemJournalTemplate_PT."Source Code" := SourceCodeSetup_PT."Item Journal";
                    ItemJournalTemplate_PT."Page ID" := Page::"BET FN Item Journal Sale";
                end;
        end;
    end;
}

