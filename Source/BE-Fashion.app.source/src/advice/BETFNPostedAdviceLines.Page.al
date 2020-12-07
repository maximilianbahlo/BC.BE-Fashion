/// <summary>
/// [advice]
/// Modules: 
/// </summary>
page 5232629 "BET FN Posted Advice Lines"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Posted Advice Lines';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Posted Advice Line";

    layout
    {
        area(content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Line No."; "Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    Visible = false;
                }
                field("Posted Whse. Receipt No."; "Posted Whse. Receipt No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Whse. Receipt No.';
                }
                field("Posted Whse. Receipt Line No."; "Posted Whse. Receipt Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Whse. Receipt Line No.';
                }
                field("Source No."; "Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Source Line No."; "Source Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Line No.';
                }
                field("Expected Receipt Date"; "Expected Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date.';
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
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                    Visible = false;
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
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
                    Visible = false;
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field("EAN-Code"; "EAN-Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN-Code.';
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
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
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Avis)
            {
                Caption = 'Avis';
                action("Posted Advice")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Advice';
                    Tooltip = 'Posted Advice';
                    Image = View;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "BET FN Posted Advice";
                    RunPageLink = "No." = FIELD("Document No.");
                    ShortCutKey = 'Shift+F7';
                }
            }
        }
    }
}

