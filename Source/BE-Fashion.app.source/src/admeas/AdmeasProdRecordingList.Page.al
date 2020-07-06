page 5407794 "Admeas. Prod. Recording List"
{
    Caption = 'Admeas. Prod. Recording List';
    CardPageID = "Admeas. Prod. Recording";
    Editable = false;
    PageType = List;
    SourceTable = "Admeas. Prod. Recording Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Admeas. Prod. Dev. Doc. No."; "Admeas. Prod. Dev. Doc. No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Admeas. Prod. Dev. Doc. No.';
                }
                field("Recording No."; "Recording No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Recording No.';
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field("Sample Type"; "Sample Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sample Type.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Status; Status)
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

