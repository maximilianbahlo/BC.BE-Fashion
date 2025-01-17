pageextension 92000 "BET FN Fashion Setup Ext." extends "BET FN Fashion Setup"
{

    actions
    {
        addlast(processing)
        {
            action("BET FN Restore Default Values")
            {
                ApplicationArea = All;
                Caption = 'Activate Default Values';
                ToolTip = 'Enables the default setup values for BE-terna Fashion';
                Image = "Action";

                trigger OnAction()
                begin
                    // beterna SKe 29.05.2019
                    // Grundlegende Fashion Einrichtung aktivieren
                    EnableFNChecks();
                end;
            }
            action("BET FN Deactivate Default Values")
            {
                ApplicationArea = All;
                Caption = 'Deactivate Default Values';
                ToolTip = 'Disables the default setup values for BE-terna Fashion';
                Image = "Action";

                trigger OnAction()
                begin
                    // beterna SKe 29.05.2019
                    // Grundlegende Fashion Einrichtung deaktivieren
                    DisableNChecks();
                end;
            }
        }
    }

    local procedure EnableFNChecks()
    begin
        // beterna SKe 29.05.2019
        // Grundlegende Fashion Einrichtung aktivieren
        // FashionSetupMgt.EnableFNChecksForTestingWithConfirm;
        //
    end;

    local procedure DisableNChecks()
    begin
        // beterna SKe 29.05.2019
        // Grundlegende Fashion Einrichtung deaktivieren
        // FashionSetupMgt.DisableFNChecksForTestingWithConfirm;
    end;

}
