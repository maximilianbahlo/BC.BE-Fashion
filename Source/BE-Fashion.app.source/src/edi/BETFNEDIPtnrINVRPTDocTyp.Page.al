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

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ToolTip = 'Specifies the EDI Partner Code.';
                    Visible = false;
                }
                field("INVRPT Document Type"; Rec."INVRPT Document Type")
                {
                    ToolTip = 'Specifies the INVRPT Document Type.';
                }
                field("Process Inventory"; Rec."Process Inventory")
                {
                    ToolTip = 'Specifies if Inventory is processed.';
                }
                field("Process Transfer"; Rec."Process Transfer")
                {
                    ToolTip = 'Specifies if the transfer was processed.';
                }
                field("Process Transit Transfer"; Rec."Process Transit Transfer")
                {
                    ToolTip = 'Specifies if Transit Transfer is processed.';
                }
                field("Process Inventory Correction"; Rec."Process Inventory Correction")
                {
                    ToolTip = 'Specifies if Inventory Correction is processed.';
                }
                field("Process Returned Quantity"; Rec."Process Returned Quantity")
                {
                    ToolTip = 'Specifies if Returned Quantity is processed.';
                }
                field("Process Inventory Withdraw"; Rec."Process Inventory Withdraw")
                {
                    ToolTip = 'Specifies if Inventory Withdraw is processed.';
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