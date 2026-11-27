/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5079327 "BET FN Commission Calcu Lt"
{
    AccessByPermission = tabledata "BET FN Commission" = r;
    ObsoleteState = Pending;
    ObsoleteReason = '#36047. Pending removal - moved to separate app (will be removed in 31.0)';
    ObsoleteTag = '29.0';
    ApplicationArea = All;
    Caption = 'Commission Calculation List';
    CardPageId = "BET FN Commission Calculation";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Commission Calcu Hdr";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field("Agent No."; Rec."Agent No.")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("Applies to Document Type"; Rec."Applies to Document Type")
                {
                }
                field("Agent Name"; Rec."Agent Name")
                {
                }
                field("Currency Code (Agent)"; Rec."Currency Code (Agent)")
                {
                    ToolTip = 'Specifies the Currency Code (Agent).';
                }
                field("Calculation Period"; Rec."Calculation Period")
                {
                    Editable = false;
                }
                field("Calculated Automatically"; Rec."Calculated Automatically")
                {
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

