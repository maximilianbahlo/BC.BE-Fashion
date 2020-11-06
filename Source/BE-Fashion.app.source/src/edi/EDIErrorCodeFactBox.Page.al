/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407758 "EDI Error Code FactBox"
{
    Caption = 'EDI Error Code FactBox';
    PageType = ListPart;
    SourceTable = "EDI Error Codes Assigned";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Error Code"; "Error Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Code.';
                    Visible = false;
                }
                field("Error Description"; "Error Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Description.';
                }
                field("Field Caption"; "Field Caption")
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

