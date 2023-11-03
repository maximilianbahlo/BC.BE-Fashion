/// <summary>
/// [multi-channel]
/// Modules: 
/// </summary>
page 5407598 "BET FN S. Shpt Lns to Reverse"
{
    ApplicationArea = All;
    Caption = 'Sales Shipment Lines to Reverse';
    PageType = List;
    SourceTable = "Sales Shipment Line";
    SourceTableTemporary = true;
    UsageCategory = None;
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("BET FN Posted Whse Shpt No"; Rec."BET FN Posted Whse Shpt No")
                {
                    ToolTip = 'Specifies the Posted Warehouse Shipment number.';
                    Style = Strong;
                    StyleExpr = ShowDocNoStrong;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the value of the Posting Date field.';
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ToolTip = 'Specifies the value of the Shipment Date field.';
                    Visible = false;
                }
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the number of the item that has been shipped.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the description of the item on the line.';
                }
                field("BET FN Colour"; Rec."BET FN Colour")
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("BET FN Colour Description"; Rec."BET FN Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                    Visible = false;
                }
                field("BET FN Size Run"; Rec."BET FN Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field("BET FN Size"; Rec."BET FN Size")
                {
                    ToolTip = 'Specifies the Size.';
                }
                field("BET FN EAN Code"; Rec."BET FN EAN Code")
                {
                    ToolTip = 'Specifies the value of the EAN Code field.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the code of the location from which the items on the line were shipped.';
                    Visible = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the quantity that was shipped.';
                }
                field(ReversibleQuantity; Rec."BET FN Quantity To Package")
                {
                    Caption = 'Reversible Quantity';
                    ToolTip = 'Specified the quantity that was shipped and has not been returned yet.';
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ToolTip = 'Specifies how each unit of the item is measured, such as in pieces or pairs.';
                    Visible = false;
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ToolTip = 'Specifies the Unit Price.';
                }
                field("Line Discount %"; Rec."Line Discount %")
                {
                    ToolTip = 'Specifies the Line Discount %.';
                }
                field("BET FN Amount"; Rec."BET FN Amount")
                {
                    ToolTip = 'Specifies the Amount.';
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        ShowDocNoStrong := IsFirstDocLine();
    end;

    var
        ShowDocNoStrong: Boolean;

    procedure SetSourceRec(var TempSalesShipmentLine: Record "Sales Shipment Line")
    begin
        Rec.Copy(TempSalesShipmentLine, true);
    end;

    local procedure IsFirstDocLine(): Boolean;
    var
        PrevDocNo: Code[20];
        OwnDocNo: Code[20];
    begin
        OwnDocNo := Rec."BET FN Posted Whse Shpt No";

        if Rec.Next(-1) = 0 then
            exit(true)
        else begin
            PrevDocNo := Rec."BET FN Posted Whse Shpt No";
            Rec.Next();

            exit(PrevDocNo <> OwnDocNo);
        end;
    end;
}
