/// <summary>
/// [fn-upgrade]
/// Modules: 
/// </summary>
codeunit 5079212 "Pflege Statistikfarben"
{
    // USC neues Farbdatenmodell


    trigger OnRun()
    begin
        ModifyItemVariant();
        ModifyColoursAssigned();
        Message('fertig');
    end;

    var
        ItemVariant: Record "Item Variant";
        ColoursAssigned: Record "Colours Assigned";
        Colour: Record Colour;

    local procedure ModifyItemVariant()
    begin
        ItemVariant.Reset();
        if ItemVariant.Find('-') then
            repeat
                if Colour.Get(ItemVariant.Colour) then begin
                    ItemVariant."Statistic Colour Code" := Colour."Statistic Colour Code";
                    ItemVariant.Modify();
                end;
            until ItemVariant.Next() = 0;
    end;

    local procedure ModifyColoursAssigned()
    begin
        ColoursAssigned.Reset();
        if ColoursAssigned.Find('-') then
            repeat
                if Colour.Get(ColoursAssigned."Colour Code") then begin
                    ColoursAssigned."Statistic Colour Code" := Colour."Statistic Colour Code";
                    ColoursAssigned.Modify();
                end;
            until ColoursAssigned.Next() = 0;
    end;
}

