/// <summary>
/// [restacking]
/// </summary>
page 5594115 "BET FN Restacking Outbound"
{
    Caption = 'Restacking Outbound Quantity';
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Restacking Outbound";
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Restacking Outbound" = rm;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                ShowAsTree = true;
                IndentationColumn = Rec.Indentation;

                field(ItemNo; Rec."Item No.")
                {
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    Visible = false;
                }
                field(ItemDescription; Rec."Item Description")
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field(Size; Rec.Size)
                {
                }
                field(ColourDescription; Rec."Colour Description")
                {
                }
                field(SizeRun; Rec."Size Run")
                {
                    Visible = false;
                }
                field(FromLocationCode; Rec."From-Location Code")
                {
                }
                field(FromLocationName; Rec."From-Location Name")
                {
                }
                field(FromLocationAddress; Rec."From-Location Address")
                {
                }
                field(FromLocationCity; Rec."From-Location City")
                {
                }
                field(Inventory; Rec.Inventory)
                {
                }
                field(QtyInTransfer; Rec."Qty. in Transfer")
                {
                }
                field(OutboundQtyCalc; Rec."Outbound Qty. (calc.)")
                {
                    Editable = false;
                    Style = Attention;
                    StyleExpr = true;
                }
                field(QtyToDistribute; Rec."Qty. to distribute")
                {
                    Editable = (not Rec."To Ignore") and (Rec."Variant Code" <> '');
                    trigger OnValidate()
                    begin
                        Rec.CheckMaxDistrQty(Rec."Qty. to distribute", xRec."Qty. to distribute");
                        CurrPage.Update();
                    end;
                }
                field(ToDistribute; Rec."To distribute")
                {
                    Editable = (not Rec."To Ignore") and (Rec."Variant Code" <> '');
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(ToIgnore; Rec."To Ignore")
                {
                    trigger OnValidate()
                    var
                        BETFNRestackingOutbound: Record "BET FN Restacking Outbound";
                    begin
                        if (Rec."Variant Code" = '') and (Rec.Indentation = 0) then begin
                            BETFNRestackingOutbound.Reset();
                            BETFNRestackingOutbound.SetRange("Document No.", Rec."Document No.");
                            BETFNRestackingOutbound.SetRange("Item No.", Rec."Item No.");
                            BETFNRestackingOutbound.SetRange(Colour, Rec.Colour);
                            BETFNRestackingOutbound.SetRange("From-Location Code", Rec."From-Location Code");
                            BETFNRestackingOutbound.SetRange(Indentation, 1);

                            if not BETFNRestackingOutbound.IsEmpty() then
                                BETFNRestackingOutbound.ModifyAll("To Ignore", Rec."To Ignore");
                        end;
                        CurrPage.Update(false);
                    end;
                }
                field(FirstToLocation; Rec."First To-Location")
                {
                }
                field(ToLocationCount; Rec."No. of To-Locations")
                {
                }
                field(OutboundQty; Rec."Outbound Qty.")
                {
                }
                field(SalesRateColourFromLoc; Rec."Sales Rate Colour From-Loc.")
                {
                }
                field(FirstReceiptDate; Rec."First Receipt Date")
                {
                }
                field(NoOfWeeksFirstReeipt; Rec."No. of Weeks First Reeipt")
                {
                }
                field(QtyCentralWhse; Rec."Qty. Central Whse.")
                {
                }
                field(GrossSalesPrice; Rec."Gross Sales Price")
                {
                    Editable = false;
                }
                field(DirectUnitCost; Rec."Direct Unit Cost")
                {
                    Editable = false;
                }
                field(SalesMargin; Rec."Sales Margin")
                {
                    Editable = false;
                    Visible = false;
                }
                field(SalesMargin2; Rec."Sales Margin %")
                {
                    Editable = false;
                }
                field(CustPriceGroup; Rec."Cust. Price Group")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Only with Inventory")
            {
                Caption = 'Show with inventory';
                Image = "Filter";
                Visible = not ShowOnlyRelevantLines_G;
                ToolTip = 'Show with inventory.';

                trigger OnAction()
                begin
                    SetOnlyRelevant();
                end;
            }
            action("Show all Lines")
            {
                Caption = 'Show all lines';
                Image = ClearFilter;
                Visible = ShowOnlyRelevantLines_G;
                ToolTip = 'Show all lines.';

                trigger OnAction()
                begin
                    ShowAllLines();
                end;
            }
        }
    }

    trigger OnModifyRecord(): Boolean
    begin
        Rec."Modified manually" := true;
    end;

    trigger OnOpenPage()
    begin
        SetOnlyRelevant();
    end;

    var
        ShowOnlyRelevantLines_G: Boolean;

    local procedure FilterLines()
    begin
        if ShowOnlyRelevantLines_G then
            Rec.SetRange("To Ignore", false)
        else
            Rec.SetRange("To Ignore");
        CurrPage.Update(false);
    end;

    procedure SetOnlyRelevant()
    begin
        ShowOnlyRelevantLines_G := true;
        FilterLines();
    end;

    procedure ShowAllLines()
    begin
        ShowOnlyRelevantLines_G := false;
        FilterLines();
    end;
}

