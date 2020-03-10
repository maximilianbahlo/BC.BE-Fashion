page 5407853 "Pick. Prop. Batch Setup List"
{
    // beterna MTH 28.09.2018 Objekt angelegt

    Caption = 'Picking Proposal Batch Setup List';
    CardPageID = "Pick. Prop. Batch Setup Card";
    Editable = false;
    PageType = List;
    SourceTable = "Picking Proposal Batch Setup";
    SourceTableView = SORTING(Sequence);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field(Active; Active)
                {
                }
                field("Processing Type"; "Processing Type")
                {
                }
                field(NextDocumentDate; NextDocumentDate)
                {
                }
                field("Last Executing"; "Last Executing")
                {
                }
                field(Sequence; Sequence)
                {
                }
                field(Interval; Interval)
                {
                }
                field("Create Whse.Ship for till %"; "Create Whse.Ship for till %")
                {
                }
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

