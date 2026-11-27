/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5232632 "BET FN Posted Doc Comm Lns"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#36047. Pending removal - moved to separate app (will be removed in 31.0)';
    ObsoleteTag = '29.0';
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Posted Document Commission Lines';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Posted Document Comm Ln";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Source Document Type"; Rec."Source Document Type")
                {
                }
                field("Source Document No."; Rec."Source Document No.")
                {
                }
                field("Source Document Line No."; Rec."Source Document Line No.")
                {
                }
                field("Agent No."; Rec."Agent No.")
                {
                }
                field("Agent Name"; Rec."Agent Name")
                {
                }
                field("Main Agent"; Rec."Main Agent")
                {
                }
                field("Posted Document No."; Rec."Posted Document No.")
                {
                }
                field("Posted Document Line No."; Rec."Posted Document Line No.")
                {
                }
                field("Commission Code"; Rec."Commission Code 20")
                {
                }
                field("Commission %"; Rec."Commission %")
                {
                }
                field("Manual Commission"; Rec."Manual Commission")
                {
                }
                field("Original Commission %"; Rec."Original Commission %")
                {
                }
                field("Original Commission Code"; Rec."Original Commission Code 20")
                {
                }
                field("Changed by"; Rec."Changed by")
                {
                }
                field("Changing Date"; Rec."Changing Date")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079211; Links)
            {
                Visible = false;
            }
            systempart(Control5079206; Notes)
            {

            }
        }
    }

    actions
    {
    }
}

