/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407754 "BET FN EDI Error Codes"
{
    AccessByPermission = tabledata "BET FN EDI Setup" = R;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'EDI Error Codes';
    PageType = List;
    SourceTable = "BET FN EDI Error Codes";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Error Code"; Rec."Error Code")
                {
                }
                field("Message Type"; Rec."Message Type")
                {
                }
                field("Error Description"; Rec."Error Description")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control71506; Notes)
            {
            }
            systempart(Control71507; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("EDI Error Codes Setup")
            {
                Caption = 'EDI Error Codes Setup';
                ToolTip = 'EDI ErrorCodes Setup';
                Image = Setup;
                RunObject = page "BET FN EDI Error Codes Setup";
            }
        }
        area(Creation)
        {
            action("Init EDI Error Codes")
            {
                Image = Default;
                Caption = 'Init EDI Error Codes';
                ToolTip = 'Init EDI Error Codes';

                trigger OnAction()
                begin
                    Rec.CreateEdiErrorCodes();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Init EDI Error Codes_Promoted"; "Init EDI Error Codes")
                {
                }
                actionref("EDI Error Codes Setup_Promoted"; "EDI Error Codes Setup")
                {
                }
            }
        }
    }
}