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
                    ToolTip = 'Specifies the Item No..';
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Item No. 2.';
                }
                field(ItemDescription; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour Code.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the value of the Size field.';
                }
                field(ColourDescription; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field(SizeRun; Rec."Size Run")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Size Run Code.';
                }
                field(FromLocationCode; Rec."From-Location Code")
                {
                    ToolTip = 'Specifies the From-Location Code.';
                }
                field(FromLocationName; Rec."From-Location Name")
                {
                    ToolTip = 'Specifies the From-Location Name.';
                }
                field(FromLocationAddress; Rec."From-Location Address")
                {
                    ToolTip = 'Specifies the From-Location Address.';
                }
                field(FromLocationCity; Rec."From-Location City")
                {
                    ToolTip = 'Specifies the From-Location City.';
                }
                field(Inventory; Rec.Inventory)
                {
                    ToolTip = 'Specifies the Inventory.';
                }
                field(QtyInTransfer; Rec."Qty. in Transfer")
                {
                    ToolTip = 'Specifies the Qty. in Transfer (out).';
                }
                field(OutboundQtyCalc; Rec."Outbound Qty. (calc.)")
                {
                    Editable = false;
                    Style = Attention;
                    StyleExpr = true;
                    ToolTip = 'Specifies the Qty. to distribute (calc.).';
                }
                field(QtyToDistribute; Rec."Qty. to distribute")
                {
                    Editable = (not Rec."To Ignore") and (Rec."Variant Code" <> '');
                    ToolTip = 'Specifies the Qty. to distribute.';

                    trigger OnValidate()
                    begin
                        Rec.CheckMaxDistrQty(Rec."Qty. to distribute", xRec."Qty. to distribute");
                        CurrPage.Update(false);
                    end;
                }
                field(ToDistribute; Rec."To distribute")
                {
                    Editable = (not Rec."To Ignore") and (Rec."Variant Code" <> '');
                    ToolTip = 'Specifies the To distribute.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(ToIgnore; Rec."To Ignore")
                {
                    ToolTip = 'Specifies the To Ignore.';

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
                            BETFNRestackingOutbound.LockTable();
                            BETFNRestackingOutbound.ModifyAll("To Ignore", Rec."To Ignore");
                        end;
                        CurrPage.Update(false);
                    end;
                }
                field(SortingOfSequence; Rec."Sorting of Sequence")
                {
                    ToolTip = 'Specifies the Sorting of Sequence.';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteTag = '21.4';
                    ObsoleteReason = 'Page is a tree view an cannot be sorted.';
                }
                field(FirstToLocation; Rec."First To-Location")
                {
                    ToolTip = 'Specifies the First To-Location.';
                }
                field(ToLocationCount; Rec."No. of To-Locations")
                {
                    ToolTip = 'Specifies the No. of To-Locations.';
                }
                field(OutboundQty; Rec."Outbound Qty.")
                {
                    ToolTip = 'Specifies the Outbound Qty..';
                }
                field(SalesRateColourFromLoc; Rec."Sales Rate Colour From-Loc.")
                {
                    ToolTip = 'Specifies the Sales Rate Colour From-Loc..';
                }
                field(FirstReceiptDate; Rec."First Receipt Date")
                {
                    ToolTip = 'Specifies the First Receipt Date.';
                }
                field(NoOfWeeksFirstReeipt; Rec."No. of Weeks First Reeipt")
                {
                    ToolTip = 'Specifies the No. of Weeks First Reeipt.';
                }
                field(QtyCentralWhse; Rec."Qty. Central Whse.")
                {
                    ToolTip = 'Specifies the Qty. Central Whse..';
                }
                field(GrossSalesPrice; Rec."Gross Sales Price")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Gross Sales Price.';
                }
                field(DirectUnitCost; Rec."Direct Unit Cost")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Direct Unit Cost.';
                }
                field(SalesMargin; Rec."Sales Margin")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Sales Margin.';
                }
                field(SalesMargin2; Rec."Sales Margin %")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Sales Margin Percentage.';
                }
                field(CustPriceGroup; Rec."Cust. Price Group")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Customer Price Group.';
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
        CurrPage.Update();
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

