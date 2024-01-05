/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5079327 "BET FN Commission Calcu Lt"
{
    ApplicationArea = All;
    Caption = 'Commission Calculation List';
    CardPageId = "BET FN Commission Calculation";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Commission Calcu Hdr";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
                    Editable = false;
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Created by User"; Rec."Created by User")
                {
                    ToolTip = 'Specifies if Created by User.';
                    Editable = false;
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Agent No."; Rec."Agent No.")
                {
                    ToolTip = 'Specifies the Agent No.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                }
                field("Applies to Document Type"; Rec."Applies to Document Type")
                {
                    ToolTip = 'Specifies the Applies to Document Type.';
                }
                field("Agent Name"; Rec."Agent Name")
                {
                    ToolTip = 'Specifies the Agent Name.';
                }
                field("Currency Code (Agent)"; Rec."Currency Code (Agent)")
                {
                    ToolTip = 'Specifies the Currency Code (Agent).';
                }
                field("Calculation Period"; Rec."Calculation Period")
                {
                    ToolTip = 'Specifies the Calculation Period.';
                    Editable = false;
                }
                field("Calculated Automatically"; Rec."Calculated Automatically")
                {
                    ToolTip = 'Specifies if the document was calculated automatically.';
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079211; Links)
            {
                Visible = false;
            }
            systempart(Control5079208; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

