/// <summary>
/// [item-journal]
/// Modules: 
/// </summary>
codeunit 5232570 "BET FN Item Jnl Tmplt Funcs"
{
    // beterna KWE 30.08.2019 - angelegt
    // beterna KWE 06.01.2020 - Event angepasst


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateType(ItemJournalTemplate_PT: Record "Item Journal Template"; SourceCodeSetup_PT: Record "Source Code Setup")
    begin
        // beterna KWE 30.08.2019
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

