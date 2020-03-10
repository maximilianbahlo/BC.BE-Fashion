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
                    Visible = false;
                }
                field("Error Description"; "Error Description")
                {
                }
                field("Field Caption"; "Field Caption")
                {
                }
            }
        }
    }

    actions
    {
    }
}

