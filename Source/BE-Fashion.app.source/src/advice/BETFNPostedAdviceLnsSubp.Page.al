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
                field("Posted Whse. Receipt No."; Rec."Posted Whse. Receipt No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Whse. Receipt No.';
                    Editable = false;
                }
                field("Posted Whse. Receipt Line No."; Rec."Posted Whse. Receipt Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Whse. Receipt Line No.';
                    Editable = false;
                }
                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                    Editable = false;
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Line No.';
                    Editable = false;
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type (variable).';
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN-Code.';
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Editable = false;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Editable = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Editable = false;
                }
                field("Quantity Received"; Rec."Quantity Received")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the received quantity.';
                    Editable = false;
                }
                field("Qty. Received Part QM"; Rec."Qty. Received Part QM")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the proportion of the quantity received that is intended for QM.';
                }
                field("Missing Qty. in Adv.Finished"; Rec."Missing Qty. in Adv.Finished")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the missing quantity.';
                }
                field("Not orderd"; Rec."Not orderd")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item was not ordered.';
                    Editable = false;
                }
                field(Canceled; Rec.Canceled)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the line is canceled.';
                    Editable = false;
                }
                field("Canceled Qty."; Rec."Canceled Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the cancelled quantity.';
                    Editable = false;
                }
                field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the General Business Posting Group.';
                    Editable = false;
                }
                field("Reason Code"; Rec."Reason Code")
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

