page 5232673 "Quality Check Setup"
{
    Caption = 'Quality Check Setup';
    PageType = Card;
    SourceTable = "Quality Check Setup";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Create QS Document by Whs.Rece"; "Create QS Document by Whs.Rece")
                {
                }
                field("Quality Check Document Nos."; "Quality Check Document Nos.")
                {
                }
                field("Quality Check Doc.PostingGroup"; "Quality Check Doc.PostingGroup")
                {
                }
                field("Disable Quality CheckDoc.Appr."; "Disable Quality CheckDoc.Appr.")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079200; Links)
            {
            }
            systempart(Control5079201; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

