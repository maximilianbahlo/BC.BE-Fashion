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
    SourceTableView = WHERE("Document Type" = FILTER("Return Order"));

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the Description.';
                }
                field("BET FN EAN Code"; Rec."BET FN EAN Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the EAN Code.';
                }
                field("BET FN Colour"; Rec."BET FN Colour")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the Colour.';
                }
                field("BET FN Size Run"; Rec."BET FN Size Run")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the Size Run.';
                }
                field("BET FN Size"; Rec."BET FN Size")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the Size.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the Location Code.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    BlankZero = true;
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the unit of measure that is used to determine the value in the Unit Price field on the sales line.';
                }
                field("Return Reason Code"; Rec."Return Reason Code")
                {
                    ApplicationArea = All;
                    ShowMandatory = Rec.Type <> Rec.Type::" ";
                    ToolTip = 'Specifies the code explaining why the item was returned.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                    Editable = false;
                    BlankZero = true;
                    ToolTip = 'Specifies the Unit Price.';
                }
                field("Line Amount"; Rec."Line Amount")
                {
                    ApplicationArea = All;
                    Editable = false;
                    BlankZero = true;
                    ToolTip = 'Specifies the Amount.';
                }
            }
        }
    }
}
