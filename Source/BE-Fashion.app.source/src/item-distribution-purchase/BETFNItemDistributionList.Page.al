/// <summary>
/// [item-distribution-purchase]
/// Modules: 
/// </summary>
page 5079312 "BET FN Item Distribution List"
{
    // BEDAV DAN #786 23.12.16 Aufruf Verteilerposten

    ApplicationArea = All;
    Caption = 'Item Distributions';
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
                field("Allocation Type"; Rec."Allocation Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allocation Type.';
                    Visible = false;
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Distribute %"; Rec."Distribute %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the percentage that will be distributed.';
                }
                field("Distribute from Location Code"; Rec."Distribute from Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the location code from which will be distributed.';
                }
                field(Stored; Rec.Stored)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "Stored".';
                }
                field("Distribution Option"; Rec."Distribution Option")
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
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#22613 Pending removal - action will be replaced by new action Distribution Entries';
                ObsoleteTag = '21.3';
                RunObject = Page "BET FN Distribution Entry List";
                RunPageLink = "Distribution No." = field("No."),
                              "Allocation Type" = field("Allocation Type");
                RunPageView = sorting("Distribution No.", "Item No.", "Variant Code", "Allocation Type");
            }
            action("Distribution Entries")
            {
                ApplicationArea = All;
                Caption = 'Distribution Entries';
                Tooltip = 'Distribution Entries';
                Image = Entries;
                RunObject = Page "BET FN Distribution Entry List";
                RunPageLink = "Distribution No." = field("No."),
                              "Allocation Type" = field("Allocation Type");
                RunPageView = sorting("Distribution No.", "Item No.", "Variant Code", "Allocation Type");
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

#pragma warning disable AL0432
                actionref(Verteilerposten_Promoted; Verteilerposten)
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22613 Pending removal - action will be replaced by new action Distribution Entries';
                    ObsoleteTag = '21.3';
                }
#pragma warning restore AL0432
                actionref("Distribution Entries_Promoted"; "Distribution Entries")
                {
                }
            }
        }
    }
}

