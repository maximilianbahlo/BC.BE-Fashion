namespace BeTerna.Fashion.Inventory.ItemCorrection;

page 5594265 "Item Correction Entry"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Item Correction Entry';
    SourceTable = "Item Correction Entry";
    Editable = false;
    PageType = List;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control)
            {
                ShowCaption = false;
                field("Entry No."; Rec."Entry No.")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                }
                field("Change Field"; Rec."Change Field")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Old Value"; Rec."Old Value")
                {
                }
                field("New Value"; Rec."New Value")
                {
                }
                field("System Created At"; Rec.SystemCreatedAt)
                {
                    Caption = 'Created At';
                    ToolTip = 'Specifies when the record was created.';
                }
                field("Correction Done"; Rec."Correction Done")
                {
                }
                field("Correction Done From User"; Rec."Correction Done From User")
                {
                }
                field("Correction Done Date"; Rec."Correction Done Date")
                {
                }
                field("Correction Done Time"; Rec."Correction Done Time")
                {
                }
            }
        }
    }
}


