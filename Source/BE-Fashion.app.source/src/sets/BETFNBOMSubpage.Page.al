/// <summary>
/// [sets]
/// Modules: 
/// </summary>
page 5079367 "BET FN BOM Subpage"
{
    AutoSplitKey = true;
    Caption = 'Bill of Materials';
    DataCaptionFields = "Parent Item No.";
    PageType = ListPart;
    SourceTable = "BOM Component";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Parent Variant Code"; Rec."BET FN Parent Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Parent Variant Code.';
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                    Visible = true;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Quantity per"; Rec."Quantity per")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity per.';
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure Code.';
                }
                field("Installed in Item No."; Rec."Installed in Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Installed in Item No.';
                }
                field(Position; Rec.Position)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Position.';
                }
                field("Position 2"; Rec."Position 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Position 2.';
                    Visible = false;
                }
                field("Position 3"; Rec."Position 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Position 3.';
                    Visible = false;
                }
                field("Machine No."; Rec."Machine No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Machine No.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}

