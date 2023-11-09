/// <summary>
/// [restacking]
/// </summary>
page 5594115 "BET FN Restacking Outbound"
{
    Caption = 'Restacking Outbound Quantity';
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Restacking Outbound";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                ShowAsTree = true;
                IndentationColumn = Rec.Indentation;

                field(ItemNo; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No..';
                    ApplicationArea = All;
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Item No. 2.';
                    ApplicationArea = All;
                }
                field(ItemDescription; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                    ApplicationArea = All;
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour Code.';
                    ApplicationArea = All;
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size field.';
                }
                field(ColourDescription; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                    ApplicationArea = All;
                }
                field(SizeRun; Rec."Size Run")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Size Run Code.';
                    ApplicationArea = All;
                }
                field(FromLocationCode; Rec."From-Location Code")
                {
                    ToolTip = 'Specifies the From-Location Code.';
                    ApplicationArea = All;
                }
                field(FromLocationName; Rec."From-Location Name")
                {
                    ToolTip = 'Specifies the From-Location Name.';
                    ApplicationArea = All;
                }
                field(FromLocationAddress; Rec."From-Location Address")
                {
                    ToolTip = 'Specifies the From-Location Address.';
                    ApplicationArea = All;
                }
                field(FromLocationCity; Rec."From-Location City")
                {
                    ToolTip = 'Specifies the From-Location City.';
                    ApplicationArea = All;
                }
                field(Inventory; Rec.Inventory)
                {
                    ToolTip = 'Specifies the Inventory.';
                    ApplicationArea = All;
                }
                field(QtyInTransfer; Rec."Qty. in Transfer")
                {
                    ToolTip = 'Specifies the Qty. in Transfer (out).';
                    ApplicationArea = All;
                }
                field(OutboundQtyCalc; Rec."Outbound Qty. (calc.)")
                {
                    Editable = false;
                    Style = Attention;
                    StyleExpr = true;
                    ToolTip = 'Specifies the Qty. to distribute (calc.).';
                    ApplicationArea = All;
                }
                field(QtyToDistribute; Rec."Qty. to distribute")
                {
                    Editable = (not Rec."To Ignore") and (Rec."Variant Code" <> '');
                    ToolTip = 'Specifies the Qty. to distribute.';
                    ApplicationArea = All;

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
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(ToIgnore; Rec."To Ignore")
                {
                    ToolTip = 'Specifies the To Ignore.';
                    ApplicationArea = All;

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
                    ApplicationArea = All;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteTag = '21.4';
                    ObsoleteReason = 'Page is a tree view an cannot be sorted.';
                }
                field(FirstToLocation; Rec."First To-Location")
                {
                    ToolTip = 'Specifies the First To-Location.';
                    ApplicationArea = All;
                }
                field(ToLocationCount; Rec."No. of To-Locations")
                {
                    ToolTip = 'Specifies the No. of To-Locations.';
                    ApplicationArea = All;
                }
                field(OutboundQty; Rec."Outbound Qty.")
                {
                    ToolTip = 'Specifies the Outbound Qty..';
                    ApplicationArea = All;
                }
                field(SalesRateColourFromLoc; Rec."Sales Rate Colour From-Loc.")
                {
                    ToolTip = 'Specifies the Sales Rate Colour From-Loc..';
                    ApplicationArea = All;
                }
                field(FirstReceiptDate; Rec."First Receipt Date")
                {
                    ToolTip = 'Specifies the First Receipt Date.';
                    ApplicationArea = All;
                }
                field(NoOfWeeksFirstReeipt; Rec."No. of Weeks First Reeipt")
                {
                    ToolTip = 'Specifies the No. of Weeks First Reeipt.';
                    ApplicationArea = All;
                }
                field(QtyCentralWhse; Rec."Qty. Central Whse.")
                {
                    ToolTip = 'Specifies the Qty. Central Whse..';
                    ApplicationArea = All;
                }
                field(GrossSalesPrice; Rec."Gross Sales Price")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Gross Sales Price.';
                    ApplicationArea = All;
                }
                field(DirectUnitCost; Rec."Direct Unit Cost")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Direct Unit Cost.';
                    ApplicationArea = All;
                }
                field(SalesMargin; Rec."Sales Margin")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Sales Margin.';
                    ApplicationArea = All;
                }
                field(SalesMargin2; Rec."Sales Margin %")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Sales Margin Percentage.';
                    ApplicationArea = All;
                }
                field(CustPriceGroup; Rec."Cust. Price Group")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Customer Price Group.';
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Only with Inventory")
            {
                Caption = 'Show with inventory';
                Image = "Filter";
                Visible = not ShowOnlyRelevantLines_G;
                ApplicationArea = All;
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
                ApplicationArea = All;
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

