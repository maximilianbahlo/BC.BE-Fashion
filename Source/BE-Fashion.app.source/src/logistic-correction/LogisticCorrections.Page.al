page 5407657 "Logistic Corrections"
{
    Caption = 'Logistic Corrections';
    CardPageID = "Logistic Correction";
    Editable = false;
    PageType = List;
    SourceTable = "Logistic Correction Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Entry Type"; "Entry Type")
                {
                }
                field("Reason Code"; "Reason Code")
                {
                }
                field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("Created by User"; "Created by User")
                {
                }
                field("Qty. Positive Adjustment"; "Qty. Positive Adjustment")
                {
                }
                field("Qty. Negative Adjustment"; "Qty. Negative Adjustment")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control63012; Links)
            {
                Visible = false;
            }
            systempart(Control63013; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action(Dimensions)
            {
                AccessByPermission = TableData Dimension = R;
                Caption = 'Dimensions';
                Image = Dimensions;
                ShortCutKey = 'Shift+Ctrl+D';

                trigger OnAction()
                begin
                    ShowDocDim();
                    CurrPage.SaveRecord();
                end;
            }
        }
    }
}

