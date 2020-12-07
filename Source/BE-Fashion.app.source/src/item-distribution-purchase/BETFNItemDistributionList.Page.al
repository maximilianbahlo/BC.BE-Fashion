/// <summary>
/// [item-distribution-purchase]
/// Modules: 
/// </summary>
page 5079312 "BET FN Item Distribution List"
{
    // BEDAV DAN #786 23.12.16 Aufruf Verteilerposten

    ApplicationArea = All;
    Caption = 'Item Distribution List';
    CardPageID = "BET FN Item Distribution";
    DataCaptionFields = "Allocation Type", "No.";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Distribution Hdr Purch";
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allocation Type.';
                    Visible = false;
                }
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Visible = false;
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Distribute %"; "Distribute %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the percentage that will be distributed.';
                }
                field("Distribute from Location Code"; "Distribute from Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the location code from which will be distributed.';
                }
                field(Stored; Stored)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "Stored".';
                }
                field("Distribution Option"; "Distribution Option")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Distribution Option.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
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
                ApplicationArea = All;
                Caption = 'Distribution Entries';
                Tooltip = 'Show Distribution Entries';
                Image = Entries;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                RunObject = Page "BET FN Distribution Entry List";
                RunPageLink = "Distribution No." = FIELD("No."),
                              "Allocation Type" = FIELD("Allocation Type");
                RunPageView = SORTING("Distribution No.", "Item No.", "Variant Code", "Allocation Type");
            }
        }
    }
}

