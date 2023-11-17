/// <summary>
/// [multi-channel]
/// Modules: 
/// </summary>
page 5407597 "BET FN Store S. Ret. Order Sub"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Store Sales Return Order Sub';
    InsertAllowed = false;
    LinksAllowed = false;
    PageType = ListPart;
    SourceTable = "Sales Line";
    SourceTableView = where("Document Type" = filter("Return Order"));

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    Editable = false;
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    Editable = false;
                    ToolTip = 'Specifies the Description.';
                }
                field("BET FN EAN Code"; Rec."BET FN EAN Code")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the EAN Code.';
                }
                field("BET FN Colour"; Rec."BET FN Colour")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Colour.';
                }
                field("BET FN Size Run"; Rec."BET FN Size Run")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Size Run.';
                }
                field("BET FN Size"; Rec."BET FN Size")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Size.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Location Code.';
                }
                field(Quantity; Rec.Quantity)
                {
                    BlankZero = true;
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    Editable = false;
                    ToolTip = 'Specifies the unit of measure that is used to determine the value in the Unit Price field on the sales line.';
                }
                field("Return Reason Code"; Rec."Return Reason Code")
                {
                    ShowMandatory = Rec.Type <> Rec.Type::" ";
                    ToolTip = 'Specifies the code explaining why the item was returned.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    Editable = false;
                    BlankZero = true;
                    ToolTip = 'Specifies the Unit Price.';
                }
                field("Line Amount"; Rec."Line Amount")
                {
                    Editable = false;
                    BlankZero = true;
                    ToolTip = 'Specifies the Amount.';
                }
            }
        }
    }
}
