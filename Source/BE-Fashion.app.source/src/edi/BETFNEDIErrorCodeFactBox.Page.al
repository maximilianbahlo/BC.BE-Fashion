/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407758 "BET FN EDI Error Code FactBox"
{
    Caption = 'EDI Error Code FactBox';
    PageType = ListPart;
    SourceTable = "BET FN EDI Error Codes Assgd";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Error Code"; Rec."Error Code")
                {
                    ToolTip = 'Specifies the Error Code.';
                    Visible = false;
                }
                field("Error Description"; Rec."Error Description")
                {
                    ToolTip = 'Specifies the Error Description.';
                }
                field("Field Caption"; Rec."Field Caption")
                {
                    ToolTip = 'Specifies the Field Caption.';
                }
            }
        }
    }

    actions
    {
    }
}