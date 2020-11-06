/// <summary>
/// [fn-upgrade]
/// Modules: 
/// </summary>
report 5079202 "Add Sequence to Item Variant"
{
    Caption = 'ReportName';
    UsageCategory = Administration;
    ApplicationArea = All;
    ProcessingOnly = true;


    dataset
    {
        dataitem("Item Variant"; "Item Variant")
        {
            RequestFilterFields = "Item No.", Colour, "Size Run", Size;
            trigger OnAfterGetRecord()
            begin
                Evaluate(Sequence, Code);
                Modify();
            end;
        }
    }
    trigger OnPreReport()
    begin
        "Item Variant".setfilter(Sequence, '%1', 0);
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
