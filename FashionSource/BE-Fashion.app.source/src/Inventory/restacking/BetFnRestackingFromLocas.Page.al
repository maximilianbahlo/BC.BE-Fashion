/// <summary>
/// [restacking]
/// </summary>
page 5594113 "BET FN Restacking From-Locas"
{
    Caption = 'Restacking From-Locations';
    PageType = ListPart;
    SourceTable = "BET FN Restacking From-Loc.";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(FromLocationCode; Rec."From-Location Code")
                {
                }
                field(Name; Rec.Name)
                {
                    Editable = false;
                }
                field(Address; Rec.Address)
                {
                    Editable = false;
                }
                field(City; Rec.City)
                {
                    Enabled = false;
                }
                field(AttachedToCompany; Rec."Attached to Company")
                {
                }
                field(CustomerPriceGroup; Rec."Customer Price Group")
                {
                    Editable = false;
                }
                field(MaxOutboundQty; Rec."Max. outbound Qty.")
                {
                }
                field(OutboundQty; Rec."Outbound Qty.")
                {
                    Editable = false;
                }
                field(OutboundQtyCalc; Rec."Outbound Qty. (calc.)")
                {
                    Editable = false;
                }
                field(SalesQtyLast10Days; Rec."Sales Qty. last 10 Days")
                {
                    Editable = false;
                }
                field(SalesQtyLast20Days; Rec."Sales Qty. last 20 Days")
                {
                    Editable = false;
                }
                field(SalesQtyLast30Days; Rec."Sales Qty. last 30 Days")
                {
                    Editable = false;
                }
                field(SalesMarginLast30Days; Rec."Sales Margin last 30 Days")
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
            action(ShowSalesMarginCalculation)
            {
                Caption = 'Show sales margin calculation';
                ToolTip = 'Show sales margin calculation.';
                Image = Calculate;

                trigger OnAction()
                var
                    RestackingMgt_LC: Codeunit "BET FN Restacking Mgt.";
                begin
                    Rec.TestField("From-Location Code");
                    if Rec."Calculation Date" <> 0D then begin
                        Rec.TestField("Calculation Date");
                        RestackingMgt_LC.CalcSalesMargin(Rec, Rec."Calculation Date" - 30, Rec."Calculation Date", true);
                    end else
                        RestackingMgt_LC.CalcSalesMargin(Rec, WorkDate() - 30, WorkDate(), true);
                end;
            }
        }
    }
}

