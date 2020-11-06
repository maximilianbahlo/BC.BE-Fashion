/// <summary>
/// [sets]
/// Modules: 
/// </summary>
page 5079367 "Bill of Materials Subform"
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
                field("Parent Variant Code"; "Parent Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Parent Variant Code.';
                }
                field(Type; Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                    Visible = true;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Quantity per"; "Quantity per")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity per.';
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure Code.';
                }
                field("Installed in Item No."; "Installed in Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Installed in Item No.';
                }
                field(Position; Position)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Position.';
                }
                field("Position 2"; "Position 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Position 2.';
                    Visible = false;
                }
                field("Position 3"; "Position 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Position 3.';
                    Visible = false;
                }
                field("Machine No."; "Machine No.")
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

