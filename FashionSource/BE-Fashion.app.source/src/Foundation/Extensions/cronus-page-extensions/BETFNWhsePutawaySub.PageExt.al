pageextension 5079279 "BET FN Whse. Put-away Sub." extends "Whse. Put-away Subform"
{
    layout
    {
        modify(Description)
        {
            Visible = false;
        }

        modify("Due Date")
        {
            Visible = false;
        }

        addafter("Item No.")
        {
            field("BET FN Item No 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }

        addafter("Variant Code")
        {
            field("BET FN GTIN Code"; Rec."BET FN GTIN Code")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }

            field("BET FN Colour"; Rec."BET FN Colour")
            {
                Editable = false;
                ApplicationArea = All;
            }

            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                Editable = false;
                ApplicationArea = All;
            }

            field("BET FN Size"; Rec."BET FN Size")
            {
                Editable = false;
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        addlast(processing)
        {
            action("BET FN CancelPutAwayRemainingQty")
            {
                ApplicationArea = All;
                Caption = 'Cancel Remaining Quantity';
                Image = Cancel;
                ToolTip = 'Cancel the outstanding quantity as an inventory difference and move it to the adjustment bin.';

                trigger OnAction()
                var
                    WarehouseActivityLine: Record "Warehouse Activity Line";
                    BETFNMDEPickWhseMgt: Codeunit "BET FN MDE Pick Whse Mgt";
                begin
                    CurrPage.SetSelectionFilter(WarehouseActivityLine);
                    BETFNMDEPickWhseMgt.ProcessPutAwayShortfall(WarehouseActivityLine);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}