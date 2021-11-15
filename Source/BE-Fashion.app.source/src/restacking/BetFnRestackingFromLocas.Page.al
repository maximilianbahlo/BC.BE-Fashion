/// <summary>
/// [restacking]
/// </summary>
page 5594113 "BET FN Restacking From-Locas"
{
    Caption = 'Restacking From-Locations';
    PageType = ListPart;
    SourceTable = "BET FN Restacking From-Loc.";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(FromLocationCode; Rec."From-Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the From-Location Code.';
                }
                field(Name; Rec.Name)
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Name.';
                }
                field(Address; Rec.Address)
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Address.';
                }
                field(City; Rec.City)
                {
                    Enabled = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the City.';
                }
                field(AttachedToCompany; Rec."Attached to Company")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Attached to Company.';
                }
                field(CustomerPriceGroup; Rec."Customer Price Group")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Customer Price Group.';
                }
                field(MaxOutboundQty; Rec."Max. outbound Qty.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Max. outbound Qty..';
                }
                field(OutboundQty; Rec."Outbound Qty.")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Outbound Qty..';
                }
                field(OutboundQtyCalc; Rec."Outbound Qty. (calc.)")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Outbound Qty. (calc.).';
                }
                field(SalesQtyLast10Days; Rec."Sales Qty. last 10 Days")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sales Qty. last 10 Days.';
                }
                field(SalesQtyLast20Days; Rec."Sales Qty. last 20 Days")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sales Qty. last 20 Days.';
                }
                field(SalesQtyLast30Days; Rec."Sales Qty. last 30 Days")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sales Qty. last 30 Days.';
                }
                field(SalesMarginLast30Days; Rec."Sales Margin last 30 Days")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sales Margin last 30 Days.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(ShowSalesMarginCalculation)
            {
                Caption = 'Show sales margin calculation';
                ApplicationArea = All;
                ToolTip = 'Show sales margin calculation.';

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

