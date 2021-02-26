/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5079327 "BET FN Commission Calcu Lt"
{
    ApplicationArea = All;
    Caption = 'Commission Calcualtion List';
    CardPageID = "BET FN Commission Calculation";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Commission Calcu Hdr";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Created by User"; Rec."Created by User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Created by User.';
                }
                field("Agent No."; Rec."Agent No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent No.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field("Applies to Document Type"; Rec."Applies to Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Applies to Document Type.';
                }
                field("Agent Name"; Rec."Agent Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent Name.';
                }
                field("Currency Code (Agent)"; Rec."Currency Code (Agent)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code (Agent).';
                }
                field("Calculation Period"; Rec."Calculation Period")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Period.';
                    Editable = false;
                }
                field("Calculated Automatically"; Rec."Calculated Automatically")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document was calculated automatically.';
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079211; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079208; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

