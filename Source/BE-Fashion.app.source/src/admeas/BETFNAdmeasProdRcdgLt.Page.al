/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
//#pragma implicitwith disable
page 5407794 "BET FN Admeas Prod Rcdg Lt"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Admeas. Prod. Recording List';
    CardPageID = "BET FN Admeasurement Prod Rcdg";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Admeas Prod Rcdg Hdr";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Admeas. Prod. Dev. Doc. No."; Rec."Admeas. Prod. Dev. Doc. No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Admeas. Prod. Dev. Doc. No.';
                }
                field("Recording No."; Rec."Recording No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Recording No.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field("Sample Type"; Rec."Sample Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sample Type.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079211; Links)
            {
                ApplicationArea = All;
            }
            systempart(Control5079210; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

//#pragma implicitwith restore

