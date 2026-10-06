/// <summary>
/// [sets]
/// Modules: 
/// </summary>
page 5079367 "BET FN BOM Subpage"
{
    ObsoleteState = Pending;
    ObsoleteReason = 'AB#49919: Pending removal - This module is no longer used.';
    ObsoleteTag = '28.4';
    AutoSplitKey = true;
    Caption = 'Bill of Materials';
    DataCaptionFields = "Parent Item No.";
    PageType = ListPart;
    SourceTable = "BOM Component";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Parent Variant Code"; Rec."BET FN Parent Variant Code")
                {
                }
                field(Type; Rec.Type)
                {
                    ToolTip = 'Specifies the Type.';
                }
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Variant Code.';
                    Visible = true;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Quantity per"; Rec."Quantity per")
                {
                    ToolTip = 'Specifies the Quantity per.';
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ToolTip = 'Specifies the Unit of Measure Code.';
                }
                field("Installed in Item No."; Rec."Installed in Item No.")
                {
                    ToolTip = 'Specifies the Installed in Item No.';
                }
                field(Position; Rec.Position)
                {
                    ToolTip = 'Specifies the Position.';
                }
                field("Position 2"; Rec."Position 2")
                {
                    ToolTip = 'Specifies the Position 2.';
                    Visible = false;
                }
                field("Position 3"; Rec."Position 3")
                {
                    ToolTip = 'Specifies the Position 3.';
                    Visible = false;
                }
                field("Machine No."; Rec."Machine No.")
                {
                    ToolTip = 'Specifies the Machine No.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}

