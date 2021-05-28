#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407758 "BET FN EDI Error Code FactBox"
{
    Caption = 'EDI Error Code FactBox';
    PageType = ListPart;
    SourceTable = "BET FN EDI Error Codes Assgd";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Error Code"; Rec."Error Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Code.';
                    Visible = false;
                }
                field("Error Description"; Rec."Error Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Description.';
                }
                field("Field Caption"; Rec."Field Caption")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field Caption.';
                }
            }
        }
    }

    actions
    {
    }
}
#endif