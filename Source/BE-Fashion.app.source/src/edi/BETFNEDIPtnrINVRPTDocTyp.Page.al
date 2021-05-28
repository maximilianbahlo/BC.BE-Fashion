#if ONPREM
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
        area(content)
        {
            repeater(Group)
            {
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                    Visible = false;
                }
                field("INVRPT Document Type"; Rec."INVRPT Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the INVRPT Document Type.';
                }
                field("Process Inventory"; Rec."Process Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Inventory is processed.';
                }
                field("Process Transfer"; Rec."Process Transfer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the transfer was processed.';
                }
                field("Process Transit Transfer"; Rec."Process Transit Transfer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Transit Transfer is processed.';
                }
                field("Process Inventory Correction"; Rec."Process Inventory Correction")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Inventory Correction is processed.';
                }
                field("Process Returned Quantity"; Rec."Process Returned Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Returned Quantity is processed.';
                }
                field("Process Inventory Withdraw"; Rec."Process Inventory Withdraw")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Inventory Withdraw is processed.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control71005; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control71006; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}
#endif