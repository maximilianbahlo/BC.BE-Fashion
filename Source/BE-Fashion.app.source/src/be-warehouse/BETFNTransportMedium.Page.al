/// <summary>
/// [be-warehouse]
/// Modules: 
/// </summary>
page 5079299 "BET FN Transport Medium"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Transport Medium';
    PageType = List;
    SourceTable = "BET FN Transport Medium";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
#pragma warning disable AL0432
                field("In Use in Whse. Act. Header"; Rec."In Use in Whse. Act. Header")
                {
                    ToolTip = 'Specifies if the Transport Medium is used in Warehouse Activity documents.';
                    ObsoleteState = Pending;
                    ObsoleteReason = 'field In Use in Whse. Act. Header removed';
                    ObsoleteTag = '23.0';
                    Enabled = false;
                    Visible = false;
                }
#pragma warning restore AL0432
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079205; Links)
            {
            }
            systempart(Control5079206; MyNotes)
            {
            }
        }
    }

    actions
    {
    }
}

