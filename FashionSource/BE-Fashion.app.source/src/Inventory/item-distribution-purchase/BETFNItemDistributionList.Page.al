/// <summary>
/// [item-distribution-purchase]
/// Modules: 
/// </summary>
page 5079312 "BET FN Item Distribution List"
{
    AccessByPermission = tabledata "BET FN Distribution Hdr Purch" = R;
    ApplicationArea = All;
    Caption = 'Item Distributions';
    CardPageId = "BET FN Item Distribution";
    DataCaptionFields = "Allocation Type", "No.";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Distribution Hdr Purch";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Allocation Type"; Rec."Allocation Type")
                {
                    Visible = false;
                }
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Distribute %"; Rec."Distribute %")
                {
                    ToolTip = 'Specifies the percentage that will be distributed.';
                }
                field("Distribute from Location Code"; Rec."Distribute from Location Code")
                {
                }
                field(Stored; Rec.Stored)
                {
                    ToolTip = 'Specifies "Stored".';
                }
                field("Distribution Option"; Rec."Distribution Option")
                {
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

                actionref("Distribution Entries_Promoted"; "Distribution Entries")
                {
                }
            }
        }
    }
}

