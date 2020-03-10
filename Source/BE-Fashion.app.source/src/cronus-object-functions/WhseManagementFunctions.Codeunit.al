codeunit 5138688 "Whse. Management Functions"
{
    // beterna SKe 24.07.2019 - erstellt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure HandleAdviceSourceType_FN(SourceType_P: Integer; var SourceDocument_P: Option ,"S. Order","S. Invoice","S. Credit Memo","S. Return Order","P. Order","P. Invoice","P. Credit Memo","P. Return Order","Inb. Transfer","Outb. Transfer","Prod. Consumption","Item Jnl.","Phys. Invt. Jnl.","Reclass. Jnl.","Consumption Jnl.","Output Jnl.","BOM Jnl.","Serv. Order","Job Jnl.","Assembly Consumption","Assembly Order"; var IsHandled_P: Boolean)
    begin
        // beterna SKe 24.07.2019
        // SourceDocument Aviszeilen
        case SourceType_P of
            Database::"Advice Line":
                begin
                    SourceDocument_P := SourceDocument_P::"Outb. Transfer";
                    IsHandled_P := true;
                end;
        end;
    end;
}

