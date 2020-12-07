/// <summary>
/// [advice]
/// Modules: 
/// </summary>
page 5232561 "BET FN Posted Advice Lns Subp"
{
    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Posted Advice Line";

    layout
    {
        area(content)
        {
            repeater(Control1140000)
            {
                Editable = false;
                ShowCaption = false;
                field("Posted Whse. Receipt No."; "Posted Whse. Receipt No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Whse. Receipt No.';
                    Editable = false;
                }
                field("Posted Whse. Receipt Line No."; "Posted Whse. Receipt Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Whse. Receipt Line No.';
                    Editable = false;
                }
                field("Source No."; "Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                    Editable = false;
                }
                field("Source Line No."; "Source Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Line No.';
                    Editable = false;
                }
                field("Order Type (variable)"; "Order Type (variable)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type (variable).';
                }
                field("EAN-Code"; "EAN-Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN-Code.';
                    Editable = false;
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                }
                field("Item No. 2"; "Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Editable = false;
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = false;
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = false;
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Editable = false;
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Editable = false;
                }
                field("Quantity Received"; "Quantity Received")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the received quantity.';
                    Editable = false;
                }
                field("Qty. Received Part QM"; "Qty. Received Part QM")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the proportion of the quantity received that is intended for QM.';
                }
                field("Missing Qty. in Adv.Finished"; "Missing Qty. in Adv.Finished")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the missing quantity.';
                }
                field("Not orderd"; "Not orderd")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item was not ordered.';
                    Editable = false;
                }
                field(Canceled; Canceled)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the line is canceled.';
                    Editable = false;
                }
                field("Canceled Qty."; "Canceled Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the cancelled quantity.';
                    Editable = false;
                }
                field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the General Business Posting Group.';
                    Editable = false;
                }
                field("Reason Code"; "Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reason Code.';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }
}

