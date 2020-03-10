codeunit 5232570 "Item Journal Template Fcts."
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

        with ItemJournalTemplate_PT do
            case Type of
                Type::Item:
                    begin
                        "Source Code" := SourceCodeSetup_PT."Item Journal";
                        "Page ID" := Page::"Item Journal Sale";
                    end;
            end;
    end;
}

