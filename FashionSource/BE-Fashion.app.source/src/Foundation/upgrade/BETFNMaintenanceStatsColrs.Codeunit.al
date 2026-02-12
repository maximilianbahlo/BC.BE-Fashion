/// <summary>
/// [fn-upgrade]
/// Modules: 
/// </summary>
codeunit 5079212 "BET FN Maintenance Stats Colrs"
{
    // USC neues Farbdatenmodell
    Access = Public;
    Permissions = tabledata "BET FN Colour" = r,
                      tabledata "BET FN Colours Assigned" = rm,
                      tabledata "Item Variant" = rm;

    trigger OnRun()
    begin
        ModifyItemVariant();
        ModifyColoursAssigned();
        Message('fertig');
    end;

    var
        Colour: Record "BET FN Colour";
        ColoursAssigned: Record "BET FN Colours Assigned";
        ItemVariant: Record "Item Variant";

    local procedure ModifyItemVariant()
    begin
        ItemVariant.Reset();
        if ItemVariant.Find('-') then
            repeat
                if Colour.Get(ItemVariant."BET FN Colour") then begin
                    ItemVariant."BET FN Statistic Colour Code" := Colour."Statistic Colour Code";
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

