/// <summary>
/// [ingredient]
/// Modules: 
/// </summary>
page 5079409 "BET FN Ingredient Content Sub"
{
    ApplicationArea = All;
    Caption = 'Fibres';
    PageType = ListPart;
    SourceTable = "BET FN Ingredient Content Line";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control5079408)
            {
                ShowCaption = false;
                field(Fibre; Rec.Fibre)
                {
                }
                field("Fibre Description"; Rec."Fibre Description")
                {
                }
                field("Fibre %"; Rec."Fibre %")
                {
                }
            }
        }
    }

    actions
    {
    }
}
