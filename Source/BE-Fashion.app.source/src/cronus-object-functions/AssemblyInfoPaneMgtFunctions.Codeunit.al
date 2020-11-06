/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079455 "AssemblyInfoPaneMgt. Functions"
{
    // beterna CLI 17.05.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD915 ausgelagert
    // beterna KWE 22.07.2019 - "LookupItem_FN" OpenItemDetailsPage() auf COD ItemFunctions umgestellt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure LookupItem_FN(AsmLine_PT: Record "Assembly Line"; var IsHandled_P: Boolean)
    var
        Item_LT: Record Item;
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna CLI 17.05.19 analog COD915
        AsmLine_PT.TestField(Type, AsmLine_PT.Type::Item);
        AsmLine_PT.TestField("No.");
        GetItem_FN(AsmLine_PT, Item_LT);
        ItemFunctions_LC.OpenItemDetailsPage(Item_LT);
        IsHandled_P := true;
    end;

    local procedure GetItem_FN(AsmLine_PT: Record "Assembly Line"; var Item_PT: Record Item): Boolean
    begin
        // beterna CLI 17.05.19 analog COD915
        if (AsmLine_PT.Type <> AsmLine_PT.Type::Item) or (AsmLine_PT."No." = '') then
            exit(false);

        if AsmLine_PT."No." <> Item_PT."No." then
            Item_PT.Get(AsmLine_PT."No.");
        exit(true);

    end;
}

