pageextension 92000 "Fashion Setup Ext." extends "Fashion Setup"
{

    actions
    {
        addlast(processing)
        {
            action("Restore Default Values")
            {
                Caption = 'Activate Default Values';
                Image = "Action";

                trigger OnAction()
                begin
                    // beterna SKe 29.05.2019
                    // Grundlegende Fashion Einrichtung aktivieren
                    EnableFNChecks;
                end;
            }
            action("Deactivate Default Values")
            {
                Caption = 'Deactivate Default Values';
                Image = "Action";

                trigger OnAction()
                begin
                    // beterna SKe 29.05.2019
                    // Grundlegende Fashion Einrichtung deaktivieren
                    DisableNChecks;
                end;
            }
        }
    }

    local procedure EnableFNChecks()
    begin
        // beterna SKe 29.05.2019
        // Grundlegende Fashion Einrichtung aktivieren
        // FashionSetupMgt_LC.EnableFNChecksForTestingWithConfirm;
        //
    end;

    local procedure DisableNChecks()
    begin
        // beterna SKe 29.05.2019
        // Grundlegende Fashion Einrichtung deaktivieren
        // FashionSetupMgt_LC.DisableFNChecksForTestingWithConfirm;
    end;

}