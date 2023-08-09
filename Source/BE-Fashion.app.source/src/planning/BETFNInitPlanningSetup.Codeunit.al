codeunit 5079353 "BET FN Init Planning Setup"
{
    trigger OnRun()
    begin
        InitAll();
    end;

    local procedure InitAll()
    begin
        // InitNoSeries();             // Nummernserie Planung
        // InitPlanPeriod();           // Planungsperioden
        // InitPlanLevels();           // Planungsebenen
        // InitPlanSetup();            // Planung Einrichtung
        // InitLayouts();              // Layouts
        // InitPlanTypes();            // Planungstypen
        // InitplanDimAssignment();    // Zuordnungstabelle
    end;
}
