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
    Extensible = true;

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
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38558: replaced by BET FN GTIN Code. Switch to the new field immediately.';
                    ObsoleteTag = '26.3';
                }
                field("BET FN GTIN Code"; Rec."BET FN GTIN Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("BET FN Colour"; Rec."BET FN Colour")
                {
                    Editable = false;
                }
                field("BET FN Size Run"; Rec."BET FN Size Run")
                {
                    Editable = false;
                }
                field("BET FN Size"; Rec."BET FN Size")
                {
                    Editable = false;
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
