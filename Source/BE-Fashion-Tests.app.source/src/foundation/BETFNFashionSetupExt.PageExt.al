pageextension 92000 "BET FN Fashion Setup Ext." extends "BET FN Fashion Setup"
{
    // TODO will be obsoleted!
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
                    // Grundlegende Fashion Einrichtung deaktivieren
                    DisableNChecks();
                end;
            }
        }
    }

    local procedure EnableFNChecks()
    begin
        // Grundlegende Fashion Einrichtung aktivieren
        // FashionSetupMgt.EnableFNChecksForTestingWithConfirm;
        //
    end;

    local procedure DisableNChecks()
    begin
        // Grundlegende Fashion Einrichtung deaktivieren
        // FashionSetupMgt.DisableFNChecksForTestingWithConfirm;
    end;

}
