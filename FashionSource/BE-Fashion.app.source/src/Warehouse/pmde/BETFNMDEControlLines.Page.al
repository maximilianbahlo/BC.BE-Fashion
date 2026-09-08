/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407715 "BET FN MDE Control Lines"
{
    AccessByPermission = tabledata "BET FN MDE Control Line" = r;
    Caption = 'MDE Control Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN MDE Control Line";
    SourceTableTemporary = true;
    UsageCategory = Lists;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field(WhichValues_G; WhichValues_G)
                {
                    Caption = 'Display';
                    OptionCaption = 'Total,No. of Documents,Quantities,No. of Doc.Whse,Qty.Whse,No. of. Doc.Whse.Activity,Qty.Whse.Activity,No. Of Whse.Act. Positions';
                    ToolTip = 'Specifies current Display for the statistic.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
            }
            repeater(Group)
            {
                Editable = false;
                field(Company; Rec.Company)
                {
                    Visible = false;
                }
                field("Picking Type"; Rec."Picking Type")
                {
                    StyleExpr = TotalStyle_G;
                }
                field("No.of.Whse.Shipments"; Rec."No.of.Whse.Shipments")
                {
                    StyleExpr = TotalStyle_G;
                    Visible = IsDocWhsShip_G;
                }
                field("Qty.Whse.Shipments"; Rec."Qty.Whse.Shipments")
                {
                    Visible = IsQtyWhsShip_G;
                }
                field("No.of.Whse.Shipments(open)"; Rec."No.of.Whse.Shipments(open)")
                {
                    StyleExpr = TotalStyle_G;
                    Visible = IsDocWhsShip_G;
                }
                field("Qty.Whse.Shipments(open)"; Rec."Qty.Whse.Shipments(open)")
                {
                    Visible = IsQtyWhsShip_G;
                }
                field("No.of.Whse.Shipments(Released)"; Rec."No.of.Whse.Shipments(Released)")
                {
                    StyleExpr = TotalStyle_G;
                    Visible = IsDocWhsShip_G;
                }
                field("Qty.Whse.Shipments(Released)"; Rec."Qty.Whse.Shipments(Released)")
                {
                    Visible = IsQtyWhsShip_G;
                }
                field("No.of.Whse.Shipments(InPick)"; Rec."No.of.Whse.Shipments(InPick)")
                {
                    StyleExpr = TotalStyle_G;
                    Visible = IsDocWhsShip_G;
                }
                field("Qty.Whse.Shipments(InPick)"; Rec."Qty.Whse.Shipments(InPick)")
                {
                    Visible = IsQtyWhsShip_G;
                }
                field("No.of.Whse.Shipments(PickFin)"; Rec."No.of.Whse.Shipments(PickFin)")
                {
                    StyleExpr = TotalStyle_G;
                    Visible = IsDocWhsShip_G;
                }
                field("Qty.Whse.Shipments(PickFin)"; Rec."Qty.Whse.Shipments(PickFin)")
                {
                    Visible = IsQtyWhsShip_G;
                }
                field("No of.Whs.Activities"; Rec."No of.Whs.Activities")
                {
                    StyleExpr = TotalStyle_G;
                    Visible = IsDocWhsActivity_G;
                }
                field("Qty.in Whse.Activities"; Rec."Qty.in Whse.Activities")
                {
                    StyleExpr = TotalStyle_G;
                    Visible = IsQtyWhsActivity_G;
                }
                field("No of.Whs.Activities(not ass)"; Rec."No of.Whs.Activities(not ass)")
                {
                    StyleExpr = TotalStyle_G;
                    Visible = IsDocWhsActivity_G;
                }
                field("Qty.in Whse.Activities(notass)"; Rec."Qty.in Whse.Activities(notass)")
                {
                    StyleExpr = TotalStyle_G;
                    Visible = IsQtyWhsActivity_G;
                }
                field("No of.Whs.Activities(nstarted)"; Rec."No of.Whs.Activities(nstarted)")
                {
                    StyleExpr = TotalStyle_G;
                    Visible = IsDocWhsActivity_G;
                }
                field("Qty.inWhse.Activities(nstarted"; Rec."Qty.inWhse.Activities(nstarted")
                {
                    StyleExpr = TotalStyle_G;
                    Visible = IsQtyWhsActivity_G;
                }
                field("No of.Whs.Activities(started)"; Rec."No of.Whs.Activities(started)")
                {
                    StyleExpr = TotalStyle_G;
                    Visible = IsDocWhsActivity_G;
                }
                field("Qty.inWhse.Activities(started)"; Rec."Qty.inWhse.Activities(started)")
                {
                    StyleExpr = TotalStyle_G;
                    Visible = IsQtyWhsActivity_G;
                }
                field("No of.POS Whs.Activities"; Rec."No of.POS Whs.Activities")
                {
                    Visible = IsNoWhseActPositions_G;
                }
                field("No of.POS Activities(not ass)"; Rec."No of.POS Activities(not ass)")
                {
                    Visible = IsNoWhseActPositions_G;
                }
                field("No of.POS Activities(nstarted)"; Rec."No of.POS Activities(nstarted)")
                {
                    Visible = IsNoWhseActPositions_G;
                }
                field("No of.POS Activities(started)"; Rec."No of.POS Activities(started)")
                {
                    Visible = IsNoWhseActPositions_G;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        SetStyleExpression();
        SetShowFields();
    end;

    trigger OnOpenPage()
    begin
        MDEControlLineMgt_GC.CreateControlLines(Rec, true);
    end;

    var
        MDEControlLineMgt_GC: Codeunit "BET FN MDE Control Line Mgt";
        IsDocWhsActivity_G: Boolean;
        IsDocWhsShip_G: Boolean;
        IsNoWhseActPositions_G: Boolean;
        IsQtyWhsActivity_G: Boolean;
        IsQtyWhsShip_G: Boolean;
        WhichValues_G: Option Total,"No. of Documents",Quantities,"No. Of Doc.Whse","Qty.Whse","No Of. Doc.Whse.Activity","Qty.Whse.Activity","No.Of Positions";
        TotalStyle_G: Text;

    local procedure SetStyleExpression()
    begin
        case Rec."Picking Type" of
            Rec."Picking Type"::Total:
                TotalStyle_G := Format(PageStyle::Strong);
            else
                TotalStyle_G := Format(PageStyle::None);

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

