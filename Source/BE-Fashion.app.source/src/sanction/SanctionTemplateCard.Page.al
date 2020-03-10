page 5407668 "Sanction Template Card"
{
    Caption = 'Sanction Template Card';
    SourceTable = "Sanction Template Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit() then
                            CurrPage.Update();
                    end;
                }
                field(Description; Description)
                {
                }
                field("Default Template"; "Default Template")
                {
                }
            }
            part(Lines_Ctrl; "Sanction Template Subform")
            {
                Caption = 'Lines';
                SubPageLink = "Document No." = FIELD("No.");
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

