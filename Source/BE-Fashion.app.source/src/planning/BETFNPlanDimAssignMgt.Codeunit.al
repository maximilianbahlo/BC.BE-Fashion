codeunit 5079354 "BET FN Plan. Dim. Assign. Mgt."
{


    procedure CheckSingleBufferIndex(var IndexOK_P: Boolean; PlanDoc_PT: Record "BET FN Planning Document"; PlanLevel_PT: Record "BET FN Planning Level"; PlanType_PT: Record "BET FN Planning Type"; Index_P: Code[20])
    var
        PlanDimAssign_LT: Record "BET FN Plan. Dim. Assign.";
        RecRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
    begin
        // prüft für ein einzufügendes Bufferelement, ob es laut Zuordnungstabelle gültig ist (optional Filter auf Einkäufercode)

        // Element ist bereits ungültig:
        if not IndexOK_P then
            exit;

        // Planungstyp benötigt keine Prüfung der Zuordnung:
        if not PlanType_PT."Check Dim. Assign. Table" then
            exit;

        // Ebene benötigt keine Prüfung der Zuordnung:
        if not PlanLevel_PT."Check Dim. Assign. Table" then
            exit;

        // Feld muß hinterlegt sein:
        PlanLevel_PT.TestField("Dim. Assign. Field No.");

        Clear(PlanDimAssign_LT);
        if PlanType_PT."Dim. Assign. per Purchaser" then begin
            PlanDoc_PT.TestField("Purchaser Code");
            PlanDimAssign_LT.SetRange("Purchaser Code", PlanDoc_PT."Purchaser Code");
        end;

        RecRef_LRR.GetTable(PlanDimAssign_LT);

        FieldRef_LFR := RecRef_LRR.Field(PlanLevel_PT."Dim. Assign. Field No.");
        FieldRef_LFR.SetRange(Index_P);

        IndexOK_P := RecRef_LRR.FindFirst();
    end;
}
