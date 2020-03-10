page 5079312 "Item Distribution List"
{
    // BEDAV DAN #786 23.12.16 Aufruf Verteilerposten

    Caption = 'Item Distribution List';
    CardPageID = "Item Distribution";
    DataCaptionFields = "Allocation Type", "No.";
    Editable = false;
    PageType = List;
    SourceTable = "Distribution Header Purchase";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Allocation Type"; "Allocation Type")
                {
                    Visible = false;
                }
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                    Visible = false;
                }
                field("Item No."; "Item No.")
                {
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Colour; Colour)
                {
                }
                field("Distribute %"; "Distribute %")
                {
                }
                field("Distribute from Location Code"; "Distribute from Location Code")
                {
                }
                field(Stored; Stored)
                {
                }
                field("Distribution Option"; "Distribution Option")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action(Verteilerposten)
            {
                Caption = 'Verteilerposten';
                Image = Entries;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                RunObject = Page "Distribution Entry List";
                RunPageLink = "Distribution No." = FIELD("No."),
                              "Allocation Type" = FIELD("Allocation Type");
                RunPageView = SORTING("Distribution No.", "Item No.", "Variant Code", "Allocation Type");
            }
        }
    }
}

