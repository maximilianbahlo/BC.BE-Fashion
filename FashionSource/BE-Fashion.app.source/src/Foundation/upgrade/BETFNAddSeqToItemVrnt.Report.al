/// <summary>
/// [fn-upgrade]
/// Modules: 
/// </summary>
report 5079202 "BET FN Add Seq To Item Vrnt"
{
    Caption = 'Item Variants Sequence';
    UsageCategory = None;
    ApplicationArea = All;
    ProcessingOnly = true;
    Extensible = true;
    Permissions = tabledata "Item Variant" = rm;

    dataset
    {
        dataitem("Item Variant"; "Item Variant")
        {
            RequestFilterFields = "Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Size";
            trigger OnAfterGetRecord()
            begin
                Evaluate("BET FN Sequence", Code);
                Modify();
            end;
        }
    }
    trigger OnPreReport()
    begin
        "Item Variant".SetFilter("BET FN Sequence", '%1', 0);
        Dia.Open(AddSequenceLbl);
    end;

    trigger OnPostReport()
    begin
        Dia.Close();
    end;

    var
        Dia: Dialog;
        AddSequenceLbl: Label 'Add sequence to item variants';
}
