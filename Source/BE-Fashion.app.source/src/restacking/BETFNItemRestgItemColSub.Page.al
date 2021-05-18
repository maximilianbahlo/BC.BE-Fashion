/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
page 5581072 "BET FN Item Restg Item Col Sub"
{
    Caption = 'Item Restacking Item Colours';
    DelayedInsert = true;
    PageType = ListPart;
    SourceTable = "BET FN Item Restg Item Colour";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Brand; Rec.Brand)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Brand field.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item No. field.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vendor Item No. field.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Description field.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Colour Code field.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Colour Description field.';
                }
                field("Keep in Stock Qty. existing"; Rec."Keep in Stock Qty. existing")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Keep in Stock Qty. existing field.';
                }
                field("Keep in Stock Qty."; Rec."Keep in Stock Qty.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Keep in Stock Qty. field.';
                }
            }
        }
    }

    actions
    {
    }
}

