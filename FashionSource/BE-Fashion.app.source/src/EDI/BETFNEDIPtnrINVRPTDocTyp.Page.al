/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407790 "BET FN EDI Ptnr INVRPT Doc Typ"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'EDI Partner INVRPT Doc. Types';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN EDI Ptnr INVRPT Doc Typ";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    Visible = false;
                }
                field("INVRPT Document Type"; Rec."INVRPT Document Type")
                {
                }
                field("Process Inventory"; Rec."Process Inventory")
                {
                }
                field("Process Transfer"; Rec."Process Transfer")
                {
                }
                field("Process Transit Transfer"; Rec."Process Transit Transfer")
                {
                }
                field("Process Inventory Correction"; Rec."Process Inventory Correction")
                {
                }
                field("Process Returned Quantity"; Rec."Process Returned Quantity")
                {
                }
                field("Process Inventory Withdraw"; Rec."Process Inventory Withdraw")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control71005; Notes)
            {
            }
            systempart(Control71006; Links)
            {
            }
        }
    }

    actions
    {
    }
}