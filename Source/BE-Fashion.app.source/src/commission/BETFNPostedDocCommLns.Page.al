/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5232632 "BET FN Posted Doc Comm Lns"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Posted Document Commission Lines';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Posted Document Comm Ln";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Source Document Type"; Rec."Source Document Type")
                {
                    ToolTip = 'Specifies the Source Document Type.';
                }
                field("Source Document No."; Rec."Source Document No.")
                {
                    ToolTip = 'Specifies the Source Document No.';
                }
                field("Source Document Line No."; Rec."Source Document Line No.")
                {
                    ToolTip = 'Specifies the Source Document Line No.';
                }
                field("Agent No."; Rec."Agent No.")
                {
                    ToolTip = 'Specifies the Agent No.';
                }
                field("Agent Name"; Rec."Agent Name")
                {
                    ToolTip = 'Specifies the Agent Name.';
                }
                field("Main Agent"; Rec."Main Agent")
                {
                    ToolTip = 'Specifies the Main Agent.';
                }
                field("Posted Document No."; Rec."Posted Document No.")
                {
                    ToolTip = 'Specifies the Posted Document No.';
                }
                field("Posted Document Line No."; Rec."Posted Document Line No.")
                {
                    ToolTip = 'Specifies the Posted Document Line No.';
                }
                field("Commission Code"; Rec."Commission Code")
                {
                    ToolTip = 'Specifies the Commission Code.';
                }
                field("Commission %"; Rec."Commission %")
                {
                    ToolTip = 'Specifies the Commission.';
                }
                field("Manual Commission"; Rec."Manual Commission")
                {
                    ToolTip = 'Specifies the Manual Commission.';
                }
                field("Original Commission %"; Rec."Original Commission %")
                {
                    ToolTip = 'Specifies the Original Commission.';
                }
                field("Original Commission Code"; Rec."Original Commission Code")
                {
                    ToolTip = 'Specifies the Original Commission Code.';
                }
                field("Changed by"; Rec."Changed by")
                {
                    ToolTip = 'Specifies the Changed by.';
                }
                field("Changing Date"; Rec."Changing Date")
                {
                    ToolTip = 'Specifies the Changing Date.';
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

