page 5594066 "BET FN Whse. Cockpit Pickings"
{
    Caption = 'Whse. Pick Orders';
    Editable = false;
    PageType = ListPart;
    SourceTable = "Warehouse Activity Header";
    SourceTableView = where(Type = const(Pick));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Type.';
                    Editable = false;
                    StyleExpr = LineStyle_G;
                    Visible = false;
                }
                field(No; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No.';
                    Editable = false;
                    StyleExpr = LineStyle_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        Page.Run(Page::"Warehouse Pick", Rec);
                    end;
                }
                field(LocationCode; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Location Code.';
                    Editable = false;
                    StyleExpr = LineStyle_G;
                }
                field(AssignedUserID; Rec."Assigned User ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Assigned User ID.';
                    StyleExpr = LineStyle_G;
                }
                field(AssignmentDate; Rec."Assignment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Assignment Date.';
                    StyleExpr = LineStyle_G;
                    Visible = false;
                }
                field(AssignmentTime; Rec."Assignment Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Assignment Time.';
                    StyleExpr = LineStyle_G;
                    Visible = false;
                }
                field(WhseDocumentNo; Rec."BET FN Whse Document No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Whse. Document No.';
                    StyleExpr = LineStyle_G;
                }
                field(SortingMethod; Rec."Sorting Method")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sorting Method.';
                    StyleExpr = LineStyle_G;
                    Visible = false;
                }
                field(NoOfLines; Rec."No. of Lines")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No. of Lines.';
                    StyleExpr = LineStyle_G;
                    Visible = false;
                }
                field(ShipmentDate; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Shipment Date.';
                    StyleExpr = LineStyle_G;
                }
                field(ExternalDocumentNo; Rec."External Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the External Document No.';
                    StyleExpr = LineStyle_G;
                }
                field(ExternalDocumentNo2; Rec."External Document No.2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the External Document No.2.';
                    StyleExpr = LineStyle_G;
                }
                field(ProcessType; Rec."BET FN Process Type")
                {
                    StyleExpr = LineStyle_G;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Process Type.';
                }
                field(TotalQuantityOutstanding; Rec."BET FN Total Quantity Outstd")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Total Quantity Outstanding.';
                    StyleExpr = LineStyle_G;
                    Visible = false;
                }
                field(TotalQuantity; Rec."BET FN Total Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Total Quantity.';
                    StyleExpr = LineStyle_G;
                    Visible = false;
                }
                field(TotalQuantityTake; Rec."BET FN Total Quantity Take")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Total Quantity Take.';
                    StyleExpr = LineStyle_G;
                }
                field(TotalQuantityPlace; Rec."BET FN Total Quantity Place")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Total Quantity.';
                    StyleExpr = LineStyle_G;
                    Visible = false;
                }
                field(TotalQuantityOutstandTake; Rec."BET FN Total Qty Outstd Take")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Total Quantity Outstand. Take.';
                    StyleExpr = LineStyle_G;
                }
                field(TotalQuantityOutstandPlace; Rec."BET FN Total Qty Outstd Plc")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Total Quantity Outstand. Place.';
                    StyleExpr = LineStyle_G;
                    Visible = false;
                }
                field(DestinationType; Rec."Destination Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Destination Type.';
                    StyleExpr = LineStyle_G;
                }
                field(DestinationNo; Rec."Destination No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Destination No.';
                    StyleExpr = LineStyle_G;
                }
                field(CreatedDate; Rec."BET FN Created Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Created Date.';
                    StyleExpr = LineStyle_G;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#15009 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '22.4';
                }
                field(CreatedTime; Rec."BET FN Created Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Created Time.';
                    StyleExpr = LineStyle_G;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#15009 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '22.4';
                }
                field(CreatedByUser; Rec."BET FN Created by user")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Created by user.';
                    StyleExpr = LineStyle_G;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#15009 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '22.4';
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Created at date and time.';
                    StyleExpr = LineStyle_G;
                }
                field(SystemCreatedByUser; Rec.SystemCreatedBy)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Created by user.';
                    StyleExpr = LineStyle_G;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        SetLineStyle();
    end;

    var
        LineStyle_G: Text;

    local procedure SetLineStyle()
    begin
        LineStyle_G := 'Standard';
    end;

    procedure UpdateFilters(LocationCode_P: Code[10])
    begin
        Rec.FilterGroup(2);
        if LocationCode_P <> Rec.GetFilter("Location Code") then begin
            Rec.Reset();
            Rec.FilterGroup(2);
            Rec.SetFilter("Location Code", LocationCode_P);
        end;
        Rec.FilterGroup(0);

        if Rec.FindFirst() then;

        CurrPage.Update(false);
    end;
}

