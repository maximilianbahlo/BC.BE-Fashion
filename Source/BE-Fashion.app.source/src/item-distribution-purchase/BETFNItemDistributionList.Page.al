/// <summary>
/// [item-distribution-purchase]
/// Modules: 
/// </summary>
page 5079312 "BET FN Item Distribution List"
{
    // BEDAV DAN #786 23.12.16 Aufruf Verteilerposten

    ApplicationArea = All;
    Caption = 'Item Distributions';
    CardPageId = "BET FN Item Distribution";
    DataCaptionFields = "Allocation Type", "No.";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Distribution Hdr Purch";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Allocation Type"; Rec."Allocation Type")
                {
                    ToolTip = 'Specifies the Allocation Type.';
                    Visible = false;
                }
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("Distribute %"; Rec."Distribute %")
                {
                    ToolTip = 'Specifies the percentage that will be distributed.';
                }
                field("Distribute from Location Code"; Rec."Distribute from Location Code")
                {
                    ToolTip = 'Specifies the location code from which will be distributed.';
                }
                field(Stored; Rec.Stored)
                {
                    ToolTip = 'Specifies "Stored".';
                }
                field("Distribution Option"; Rec."Distribution Option")
                {
                    ToolTip = 'Specifies the Distribution Option.';
                }
            }
        }
        area(FactBoxes)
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
        area(Navigation)
        {
            action(Verteilerposten)
            {
                Caption = 'Distribution Entries';
                ToolTip = 'Show Distribution Entries';
                Image = Entries;
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#22613 Pending removal - action will be replaced by new action Distribution Entries';
                ObsoleteTag = '21.3';
                RunObject = page "BET FN Distribution Entry List";
                RunPageLink = "Distribution No." = field("No."),
                              "Allocation Type" = field("Allocation Type");
                RunPageView = sorting("Distribution No.", "Item No.", "Variant Code", "Allocation Type");
            }
            action("Distribution Entries")
            {
                Caption = 'Distribution Entries';
                ToolTip = 'Distribution Entries';
                Image = Entries;
                RunObject = page "BET FN Distribution Entry List";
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

