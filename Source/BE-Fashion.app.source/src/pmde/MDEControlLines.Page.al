/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407715 "MDE Control Lines"
{
    Caption = 'MDE Control Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "MDE Control Line";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(WhichValues_G; WhichValues_G)
                {
                    ApplicationArea = All;
                    Caption = 'Display';
                    OptionCaption = 'Total,No. of Documents,Quantities,No. of Doc.Whse,Qty.Whse,No. of. Doc.Whse.Activity,Qty.Whse.Activity,No. Of Whse.Act. Positions';
                    ToolTip = 'Specifies current Display for the statistic.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
            }
            repeater(Group)
            {
                Editable = false;
                field(Company; Company)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current Company Name.';
                    Visible = false;
                }
                field("Picking Type"; "Picking Type")
                {
                    ApplicationArea = All;
                    StyleExpr = TotalStyle_G;
                    ToolTip = 'Specifies Picking Type. The Value were calculated with the Picking type.';
                }
                field("No.of.Whse.Shipments"; "No.of.Whse.Shipments")
                {
                    ApplicationArea = All;
                    StyleExpr = TotalStyle_G;
                    ToolTip = 'Specifies No Of. Warehouse Shipments in the System.';
                    Visible = IsDocWhsShip_G;
                }
                field("Qty.Whse.Shipments"; "Qty.Whse.Shipments")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies Quantity in Warehouse Shipments in the System.';
                    Visible = IsQtyWhsShip_G;
                }
                field("No.of.Whse.Shipments(open)"; "No.of.Whse.Shipments(open)")
                {
                    ApplicationArea = All;
                    StyleExpr = TotalStyle_G;
                    ToolTip = 'Specifies No Of. Warehouse Shipments in Status open in the System.';
                    Visible = IsDocWhsShip_G;
                }
                field("Qty.Whse.Shipments(open)"; "Qty.Whse.Shipments(open)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies Quantity in Warehouse Shipments in Status open in the System.';
                    Visible = IsQtyWhsShip_G;
                }
                field("No.of.Whse.Shipments(Released)"; "No.of.Whse.Shipments(Released)")
                {
                    ApplicationArea = All;
                    StyleExpr = TotalStyle_G;
                    ToolTip = 'Specifies No Of. Warehouse Shipments in Status released in the System.';
                    Visible = IsDocWhsShip_G;
                }
                field("Qty.Whse.Shipments(Released)"; "Qty.Whse.Shipments(Released)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies Quantity in Warehouse Shipments in Status released in the System.';
                    Visible = IsQtyWhsShip_G;
                }
                field("No.of.Whse.Shipments(InPick)"; "No.of.Whse.Shipments(InPick)")
                {
                    ApplicationArea = All;
                    StyleExpr = TotalStyle_G;
                    ToolTip = 'Specifies No Of. Warehouse Shipments in picking in the System.';
                    Visible = IsDocWhsShip_G;
                }
                field("Qty.Whse.Shipments(InPick)"; "Qty.Whse.Shipments(InPick)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies Quantity in Warehouse Shipments in picking in the System.';
                    Visible = IsQtyWhsShip_G;
                }
                field("No.of.Whse.Shipments(PickFin)"; "No.of.Whse.Shipments(PickFin)")
                {
                    ApplicationArea = All;
                    StyleExpr = TotalStyle_G;
                    ToolTip = 'Specifies No Of. Warehouse Shipments in picking is finished in the System.';
                    Visible = IsDocWhsShip_G;
                }
                field("Qty.Whse.Shipments(PickFin)"; "Qty.Whse.Shipments(PickFin)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies Quantity in Warehouse Shipments in picking finished in the System.';
                    Visible = IsQtyWhsShip_G;
                }
                field("No of.Whs.Activities"; "No of.Whs.Activities")
                {
                    Tooltip = 'Specifies the value of the No of.Whs.Activities field.';
                    ApplicationArea = All;
                    StyleExpr = TotalStyle_G;
                    Visible = IsDocWhsActivity_G;
                }
                field("Qty.in Whse.Activities"; "Qty.in Whse.Activities")
                {
                    Tooltip = 'Specifies the value of the Quantity in Whse.Activities field.';
                    ApplicationArea = All;
                    StyleExpr = TotalStyle_G;
                    Visible = IsQtyWhsActivity_G;
                }
                field("No of.Whs.Activities(not ass)"; "No of.Whs.Activities(not ass)")
                {
                    Tooltip = 'Specifies the value of the No of.Whs.Activities (not assigned) field.';
                    ApplicationArea = All;
                    StyleExpr = TotalStyle_G;
                    Visible = IsDocWhsActivity_G;
                }
                field("Qty.in Whse.Activities(notass)"; "Qty.in Whse.Activities(notass)")
                {
                    Tooltip = 'Specifies the value of the Quantity in Whse.Activities (not assigned) field.';
                    ApplicationArea = All;
                    StyleExpr = TotalStyle_G;
                    Visible = IsQtyWhsActivity_G;
                }
                field("No of.Whs.Activities(nstarted)"; "No of.Whs.Activities(nstarted)")
                {
                    Tooltip = 'Specifies the value of the No of.Whs.Activities (not started) field.';
                    ApplicationArea = All;
                    StyleExpr = TotalStyle_G;
                    Visible = IsDocWhsActivity_G;
                }
                field("Qty.inWhse.Activities(nstarted"; "Qty.inWhse.Activities(nstarted")
                {
                    Tooltip = 'Specifies the value of the Quantity in Whse.Activities (not started) field.';
                    ApplicationArea = All;
                    StyleExpr = TotalStyle_G;
                    Visible = IsQtyWhsActivity_G;
                }
                field("No of.Whs.Activities(started)"; "No of.Whs.Activities(started)")
                {
                    Tooltip = 'Specifies the value of the Quantity in Whse.Activities (not started) field.';
                    ApplicationArea = All;
                    StyleExpr = TotalStyle_G;
                    Visible = IsDocWhsActivity_G;
                }
                field("Qty.inWhse.Activities(started)"; "Qty.inWhse.Activities(started)")
                {
                    Tooltip = 'Specifies the value of the Quantity in Whse.Activities (started) field.';
                    ApplicationArea = All;
                    StyleExpr = TotalStyle_G;
                    Visible = IsQtyWhsActivity_G;
                }
                field("No of.POS Whs.Activities"; "No of.POS Whs.Activities")
                {
                    Tooltip = 'Specifies the value of the No of.Position Whs.Activities field.';
                    ApplicationArea = All;
                    Visible = IsNoWhseActPositions_G;
                }
                field("No of.POS Activities(not ass)"; "No of.POS Activities(not ass)")
                {
                    Tooltip = 'Specifies the value of the No of.Position Whs.Activities (not assigned) field.';
                    ApplicationArea = All;
                    Visible = IsNoWhseActPositions_G;
                }
                field("No of.POS Activities(nstarted)"; "No of.POS Activities(nstarted)")
                {
                    Tooltip = 'Specifies the value of the No of.Position Whs.Activities (not started) field.';
                    ApplicationArea = All;
                    Visible = IsNoWhseActPositions_G;
                }
                field("No of.POS Activities(started)"; "No of.POS Activities(started)")
                {
                    Tooltip = 'Specifies the value of the No of.Position Whs.Activities (started) field.';
                    ApplicationArea = All;
                    Visible = IsNoWhseActPositions_G;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        SetStyleExpression;
        SetShowFields;
    end;

    trigger OnOpenPage()
    begin
        MDEControlLineMgt_GC.CreateControlLines(Rec, true);
    end;

    var
        MDEControlLineMgt_GC: Codeunit "MDE Control Line Mgt.";
        TotalStyle_G: Text;
        WhichValues_G: Option Total,"No. of Documents",Quantities,"No. Of Doc.Whse","Qty.Whse","No Of. Doc.Whse.Activity","Qty.Whse.Activity","No.Of Positions";
        IsQtyWhsShip_G: Boolean;
        IsDocWhsShip_G: Boolean;
        IsQtyWhsActivity_G: Boolean;
        IsDocWhsActivity_G: Boolean;
        IsNoWhseActPositions_G: Boolean;

    local procedure SetStyleExpression()
    begin
        case "Picking Type" of
            "Picking Type"::Total:
                TotalStyle_G := 'Strong'
            else
                TotalStyle_G := '';

        end;
    end;

    local procedure SetShowFields()
    begin
        case WhichValues_G of
            WhichValues_G::Total:
                begin
                    IsDocWhsActivity_G := true;
                    IsDocWhsShip_G := true;
                    IsQtyWhsActivity_G := true;
                    IsQtyWhsShip_G := true;
                    IsNoWhseActPositions_G := true;
                end;
            WhichValues_G::"No. of Documents":
                begin
                    IsDocWhsActivity_G := true;
                    IsDocWhsShip_G := true;
                    IsQtyWhsActivity_G := false;
                    IsQtyWhsShip_G := false;
                    IsNoWhseActPositions_G := false;
                end;
            WhichValues_G::Quantities:
                begin
                    IsDocWhsActivity_G := false;
                    IsDocWhsShip_G := false;
                    IsQtyWhsActivity_G := true;
                    IsQtyWhsShip_G := true;
                    IsNoWhseActPositions_G := false;
                end;
            WhichValues_G::"No. Of Doc.Whse":
                begin
                    IsDocWhsActivity_G := false;
                    IsDocWhsShip_G := true;
                    IsQtyWhsActivity_G := false;
                    IsQtyWhsShip_G := false;
                    IsNoWhseActPositions_G := false;
                end;
            WhichValues_G::"No Of. Doc.Whse.Activity":
                begin
                    IsDocWhsActivity_G := true;
                    IsDocWhsShip_G := false;
                    IsQtyWhsActivity_G := false;
                    IsQtyWhsShip_G := false;
                    IsNoWhseActPositions_G := true;
                end;

            WhichValues_G::"Qty.Whse":
                begin
                    IsDocWhsActivity_G := false;
                    IsDocWhsShip_G := false;
                    IsQtyWhsActivity_G := false;
                    IsQtyWhsShip_G := true;
                    IsNoWhseActPositions_G := false;
                end;
            WhichValues_G::"Qty.Whse.Activity":
                begin
                    IsDocWhsActivity_G := false;
                    IsDocWhsShip_G := false;
                    IsQtyWhsActivity_G := true;
                    IsQtyWhsShip_G := false;
                    IsNoWhseActPositions_G := true;
                end;

            WhichValues_G::"No.Of Positions":
                begin
                    IsDocWhsActivity_G := false;
                    IsDocWhsShip_G := false;
                    IsQtyWhsActivity_G := false;
                    IsQtyWhsShip_G := false;
                    IsNoWhseActPositions_G := true;
                end;
        end;
    end;
}

