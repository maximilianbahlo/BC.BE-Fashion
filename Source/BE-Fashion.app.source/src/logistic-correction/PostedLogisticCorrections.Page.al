page 5407660 "Posted Logistic Corrections"
{
    Caption = 'Posted Logistic Corrections';
    CardPageID = "Posted Logistic Correction";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Posted Log. Correction Header";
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
                field("Posting Date"; "Posting Date")
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Entry Type"; "Entry Type")
                {
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("Creation Time"; "Creation Time")
                {
                    Visible = false;
                }
                field("Created by User"; "Created by User")
                {
                }
                field("Reason Code"; "Reason Code")
                {
                }
                field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                {
                }
                field("Source Document No."; "Source Document No.")
                {
                }
                field("Source No. Series"; "Source No. Series")
                {
                }
                field("Posted Date"; "Posted Date")
                {
                }
                field("Posted Time"; "Posted Time")
                {
                    Visible = false;
                }
                field("Posted by User"; "Posted by User")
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
            systempart(Control63019; Links)
            {
                Visible = false;
            }
            systempart(Control63003; Notes)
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
                    ShowDimensions();
                end;
            }
        }
        area(processing)
        {
            action("&Navigate")
            {
                Caption = '&Navigate';
                Image = Navigate;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Navigate();
                end;
            }
        }
    }
}

