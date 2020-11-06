/// <summary>
/// [logistic-correction]
/// Modules: 
/// </summary>
page 5407662 "Posted Logistic Correction Sub"
{
    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "Posted Log. Correction Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry Type"; "Entry Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry Type.';
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item No. 2"; "Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                    Editable = false;
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                    Visible = false;
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Colour Text"; "Colour Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Text.';
                }
                field("EAN-Code"; "EAN-Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN-Code.';
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Reason Code"; "Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reason Code.';
                    Visible = false;
                }
                field("Reason Description"; "Reason Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reason Description.';
                    Visible = false;
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                    Visible = false;
                }
                field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the General Business Posting Group.';
                    Visible = false;
                }
                field("Unit Cost (LCY)"; "Unit Cost (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Cost (LCY).';
                    Visible = false;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shortcut Dimension 1 Code.';
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shortcut Dimension 2 Code.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Line)
            {
                Caption = 'Line';
                action(Dimensions)
                {
                    ApplicationArea = All;
                    AccessByPermission = TableData Dimension = R;
                    Caption = 'Dimensions';
                    Tooltip = 'Dimensions';
                    Image = Dimensions;
                    ShortCutKey = 'Shift+Ctrl+D';

                    trigger OnAction()
                    begin
                        ShowDimensions();
                    end;
                }
            }
        }
    }
}

