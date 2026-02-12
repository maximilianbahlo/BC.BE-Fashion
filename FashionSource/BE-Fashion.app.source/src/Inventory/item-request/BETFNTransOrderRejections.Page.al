/// <summary>
/// [item-request]
/// Modules: 
/// </summary>
page 5232659 "BET FN Trans Order Rejections"
{
    Caption = 'Transfer Order Rejections';
    PageType = List;
    SourceTable = "BET FN Trans Order Rejection";
    UsageCategory = None;
    DeleteAllowed = false;
    InsertAllowed = false;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ToolTip = 'Specifies the creation date.';
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    Editable = false;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    Editable = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    Editable = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    Editable = false;
                    DecimalPlaces = 5 : 0;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Editable = false;
                }
                field("Document No."; Rec."Document No.")
                {
                    Editable = false;
                }
                field("Source Document Type"; Rec."Source Document Type")
                {
                    Editable = false;
                }
                field("Source No"; Rec."Source No.")
                {
                    Editable = false;
                }
                field("Cancel Reason Code"; Rec."Cancel Reason Code")
                {
                    Editable = false;
                }
                field(Exlude; Rec.Exlude)
                {
                }
            }
        }
    }
}
