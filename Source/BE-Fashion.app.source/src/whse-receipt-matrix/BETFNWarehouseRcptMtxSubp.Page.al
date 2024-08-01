/// <summary>
/// [whse-receipt-matrix]
/// Modules: 
/// </summary>
page 5079281 "BET FN Warehouse Rcpt Mtx Subp"
{
    // beterna ROP 13.06.18 - #1141, "Field 21".."Field 40"

    AutoSplitKey = true;
    Caption = 'Matrix';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Warehouse Rcpt Ln Mtx";
    SourceTableView = sorting("Warehouse Receipt No.", "Skip Line")
                      where("Skip Line" = const(false));
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                FreezeColumn = "Total Quantity";
                ShowCaption = false;
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                    Editable = false;
                    Visible = false;
                }
                field(Location; Rec."Location Code" + ' ' + Rec."Location Name")
                {
                    Caption = 'Location';
                    ToolTip = 'Specifies the Location.';
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                    Editable = false;
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                    Visible = false;
                }
                field("Line Type"; Rec."Line Type")
                {
                    ToolTip = 'Specifies the Line Type.';
                    Editable = false;
                    Visible = false;
                }
                field(Date; Rec.Date)
                {
                    ToolTip = 'Specifies the Date.';
                    Editable = false;
                }
                field("<Line Type_>"; Rec."Line Type")
                {
                    ToolTip = 'Specifies the Line Type.';
                    Editable = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the Line No.';
                    Editable = false;
                    Visible = false;
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    ToolTip = 'Specifies the Total Quantity.';
                    BlankZero = true;
                    Editable = false;
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Field 1"; Rec."Field 1")
                {
                    ToolTip = 'Specifies the Field 1.';
                    CaptionClass = GetCaptionClassValue(1);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 2"; Rec."Field 2")
                {
                    ToolTip = 'Specifies the Field 2.';
                    CaptionClass = GetCaptionClassValue(2);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 3"; Rec."Field 3")
                {
                    ToolTip = 'Specifies the Field 3.';
                    CaptionClass = GetCaptionClassValue(3);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 4"; Rec."Field 4")
                {
                    ToolTip = 'Specifies the Field 4.';
                    CaptionClass = GetCaptionClassValue(4);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 5"; Rec."Field 5")
                {
                    ToolTip = 'Specifies the Field 5.';
                    CaptionClass = GetCaptionClassValue(5);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 6"; Rec."Field 6")
                {
                    ToolTip = 'Specifies the Field 6.';
                    CaptionClass = GetCaptionClassValue(6);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 7"; Rec."Field 7")
                {
                    ToolTip = 'Specifies the Field 7.';
                    CaptionClass = GetCaptionClassValue(7);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 8"; Rec."Field 8")
                {
                    ToolTip = 'Specifies the Field 8.';
                    CaptionClass = GetCaptionClassValue(8);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 9"; Rec."Field 9")
                {
                    ToolTip = 'Specifies the Field 9.';
                    CaptionClass = GetCaptionClassValue(9);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 10"; Rec."Field 10")
                {
                    ToolTip = 'Specifies the Field 10.';
                    CaptionClass = GetCaptionClassValue(10);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 11"; Rec."Field 11")
                {
                    ToolTip = 'Specifies the Field 11.';
                    CaptionClass = GetCaptionClassValue(11);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 12"; Rec."Field 12")
                {
                    ToolTip = 'Specifies the Field 12.';
                    CaptionClass = GetCaptionClassValue(12);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 13"; Rec."Field 13")
                {
                    ToolTip = 'Specifies the Field 13.';
                    CaptionClass = GetCaptionClassValue(13);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 14"; Rec."Field 14")
                {
                    ToolTip = 'Specifies the Field 14.';
                    CaptionClass = GetCaptionClassValue(14);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 15"; Rec."Field 15")
                {
                    ToolTip = 'Specifies the Field 15.';
                    CaptionClass = GetCaptionClassValue(15);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 16"; Rec."Field 16")
                {
                    ToolTip = 'Specifies the Field 16.';
                    CaptionClass = GetCaptionClassValue(16);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 17"; Rec."Field 17")
                {
                    ToolTip = 'Specifies the Field 17.';
                    CaptionClass = GetCaptionClassValue(17);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 18"; Rec."Field 18")
                {
                    ToolTip = 'Specifies the Field 18.';
                    CaptionClass = GetCaptionClassValue(18);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 19"; Rec."Field 19")
                {
                    ToolTip = 'Specifies the Field 19.';
                    CaptionClass = GetCaptionClassValue(19);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 20"; Rec."Field 20")
                {
                    ToolTip = 'Specifies the Field 20.';
                    CaptionClass = GetCaptionClassValue(20);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 21"; Rec."Field 21")
                {
                    ToolTip = 'Specifies the Field 21.';
                    CaptionClass = GetCaptionClassValue(21);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 22"; Rec."Field 22")
                {
                    ToolTip = 'Specifies the Field 22.';
                    CaptionClass = GetCaptionClassValue(22);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 23"; Rec."Field 23")
                {
                    ToolTip = 'Specifies the Field 23.';
                    CaptionClass = GetCaptionClassValue(23);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 24"; Rec."Field 24")
                {
                    ToolTip = 'Specifies the Field 24.';
                    CaptionClass = GetCaptionClassValue(24);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 25"; Rec."Field 25")
                {
                    ToolTip = 'Specifies the Field 25.';
                    CaptionClass = GetCaptionClassValue(25);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 26"; Rec."Field 26")
                {
                    ToolTip = 'Specifies the Field 26.';
                    CaptionClass = GetCaptionClassValue(26);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 27"; Rec."Field 27")
                {
                    ToolTip = 'Specifies the Field 27.';
                    CaptionClass = GetCaptionClassValue(27);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 28"; Rec."Field 28")
                {
                    ToolTip = 'Specifies the Field 28.';
                    CaptionClass = GetCaptionClassValue(28);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 29"; Rec."Field 29")
                {
                    ToolTip = 'Specifies the Field 29.';
                    CaptionClass = GetCaptionClassValue(29);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 30"; Rec."Field 30")
                {
                    ToolTip = 'Specifies the Field 30.';
                    CaptionClass = GetCaptionClassValue(30);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 31"; Rec."Field 31")
                {
                    ToolTip = 'Specifies the Field 31.';
                    CaptionClass = GetCaptionClassValue(31);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 32"; Rec."Field 32")
                {
                    ToolTip = 'Specifies the Field 32.';
                    CaptionClass = GetCaptionClassValue(32);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 33"; Rec."Field 33")
                {
                    ToolTip = 'Specifies the Field 33.';
                    CaptionClass = GetCaptionClassValue(33);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 34"; Rec."Field 34")
                {
                    ToolTip = 'Specifies the Field 34.';
                    CaptionClass = GetCaptionClassValue(34);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 35"; Rec."Field 35")
                {
                    ToolTip = 'Specifies the Field 35.';
                    CaptionClass = GetCaptionClassValue(35);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 36"; Rec."Field 36")
                {
                    ToolTip = 'Specifies the Field 36.';
                    CaptionClass = GetCaptionClassValue(36);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 37"; Rec."Field 37")
                {
                    ToolTip = 'Specifies the Field 37.';
                    CaptionClass = GetCaptionClassValue(37);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 38"; Rec."Field 38")
                {
                    ToolTip = 'Specifies the Field 38.';
                    CaptionClass = GetCaptionClassValue(38);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 39"; Rec."Field 39")
                {
                    ToolTip = 'Specifies the Field 39.';
                    CaptionClass = GetCaptionClassValue(39);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 40"; Rec."Field 40")
                {
                    ToolTip = 'Specifies the Field 40.';
                    CaptionClass = GetCaptionClassValue(40);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        WarehouseReceiptLineMatrix_GT.Reset();
        WarehouseReceiptLineMatrix_GT.SetRange("Warehouse Receipt No.", Rec."Warehouse Receipt No.");
        WarehouseReceiptLineMatrix_GT.SetRange("Item No.", Rec."Item No.");
        WarehouseReceiptLineMatrix_GT.SetRange("Size Run", Rec."Size Run");
        WarehouseReceiptLineMatrix_GT.SetRange("Line Type", Rec."Line Type"::Size);
        if WarehouseReceiptLineMatrix_GT.Find('-') then
            ShowSize(WarehouseReceiptLineMatrix_GT);

        SetFieldsEditable();
        SizeFieldsStyle_G := Rec.SetStyle(Rec);
    end;

    trigger OnAfterGetRecord()
    begin
        Rec.CalcFields("Location Name");
        SizeFieldsStyle_G := Rec.SetStyle(Rec);
    end;

    trigger OnClosePage()
    begin
        //Fashion BEDAV FLB 12.01.06...
        Rec.CheckInsertedLinesForDelete();
        Rec.ReleaseOpenedPurchDocs();
        //...Fashion BEDAV FLB 12.01.06
    end;

    var
        WarehouseReceiptLineMatrix_GT: Record "BET FN Warehouse Rcpt Ln Mtx";
        WhseReceiptLineMatrixMgmt_GC: Codeunit "BET FN Whse Rcpt Ln Mtx Mgt";
        Editable_G: Boolean;
        SizeFieldsStyle_G: Text;
        SizeCaption_G: array[40] of Text[30];
        DateFilter_G: Text;
        DocumentNoFilter_G: Text;
        LocationFilter_G: Text;

    procedure ShowSize(WarehouseReceiptLineMatrix_PT: Record "BET FN Warehouse Rcpt Ln Mtx")
    var
        FieldTab_L: Record "Field";
        RR_L: RecordRef;
        FR_L: FieldRef;
        Counter_L: Integer;
    begin
        Clear(SizeCaption_G);
        Clear(Counter_L);
        RR_L.GetTable(WarehouseReceiptLineMatrix_PT);
        FieldTab_L.Reset();
        FieldTab_L.SetRange(TableNo, Database::"BET FN Warehouse Rcpt Ln Mtx");
        FieldTab_L.SetFilter(FieldName, 'Field*');
        if FieldTab_L.Find('-') then
            repeat
                Counter_L := Counter_L + 1;
                FR_L := RR_L.Field(FieldTab_L."No.");
                SizeCaption_G[Counter_L] := '11,' + WarehouseReceiptLineMatrix_PT."Size Run" + ',' + Format(Counter_L) + ',' + Format(FR_L.Value());
            until FieldTab_L.Next() = 0;
    end;

    procedure SetShipZero()
    begin
        WhseReceiptLineMatrixMgmt_GC.SetShipToZero(Rec);
    end;

    procedure SetFirstComplete()
    begin
        WhseReceiptLineMatrixMgmt_GC.SetShipToFirstDate(Rec);
    end;

    procedure SetAllQuantities()
    begin
        WhseReceiptLineMatrixMgmt_GC.SetShipToAllQuantitiesNew(Rec, LocationFilter_G, DocumentNoFilter_G, DateFilter_G);
    end;

    procedure SetOrderQuantities()
    begin
        WhseReceiptLineMatrixMgmt_GC.SetShipToOrderQuantities(Rec, LocationFilter_G, DocumentNoFilter_G, DateFilter_G);
    end;

    procedure LineDisband(WHRL_R_L: Record "Warehouse Receipt Line")
    begin
        WhseReceiptLineMatrixMgmt_GC.DisbandReceiptLineMatrix(Rec, WHRL_R_L);
    end;

    [Obsolete('#32269 Pending removal - Parameter length 1024/100->Inf. ', '24.2')]
    procedure SetFilters(WHRL_LT: Record "Warehouse Receipt Line"; LocationFilter_L: Text[1024]; DocumentNoFilter_L: Text[1024]; DateFilter_L: Text[1024]): Boolean
    var
        WarehouseReceiptLineMatrix_LT: Record "BET FN Warehouse Rcpt Ln Mtx";
    begin
        LocationFilter_G := LocationFilter_L;
        DocumentNoFilter_G := DocumentNoFilter_L;
        DateFilter_G := DateFilter_L;

        WarehouseReceiptLineMatrix_LT.Reset();
        WarehouseReceiptLineMatrix_LT.SetRange("Warehouse Receipt No.", WHRL_LT."No.");
        if not WarehouseReceiptLineMatrix_LT.Find('-') then
            exit;
        WarehouseReceiptLineMatrix_LT.ModifyAll("Skip Line", true);

        WarehouseReceiptLineMatrix_LT.SetFilter("Location Code", LocationFilter_L);
        WarehouseReceiptLineMatrix_LT.SetFilter(Date, DateFilter_L);
        WarehouseReceiptLineMatrix_LT.SetFilter("Document No.", DocumentNoFilter_L);
        WarehouseReceiptLineMatrix_LT.ModifyAll("Skip Line", false);

        WarehouseReceiptLineMatrix_LT.SetRange("Location Code");
        WarehouseReceiptLineMatrix_LT.SetRange(Date);
        WarehouseReceiptLineMatrix_LT.SetRange("Document No.");
        WarehouseReceiptLineMatrix_LT.SetFilter("Line Type", '%1|%2', WarehouseReceiptLineMatrix_LT."Line Type"::Receipt,
                                                 WarehouseReceiptLineMatrix_LT."Line Type"::Outstanding);
        WarehouseReceiptLineMatrix_LT.ModifyAll("Skip Line", false);
    end;

    procedure SetFiltersNEW(WarehouseReceiptLine: Record "Warehouse Receipt Line"; LocationFilter: Text; DocumentNoFilter: Text; DateFilter: Text): Boolean
    var
        WarehouseReceiptLineMatrix: Record "BET FN Warehouse Rcpt Ln Mtx";
    begin
        LocationFilter_G := LocationFilter;
        DocumentNoFilter_G := DocumentNoFilter;
        DateFilter_G := DateFilter;

        WarehouseReceiptLineMatrix.Reset();
        WarehouseReceiptLineMatrix.SetRange("Warehouse Receipt No.", WarehouseReceiptLine."No.");
        if not WarehouseReceiptLineMatrix.Find('-') then
            exit;
        WarehouseReceiptLineMatrix.ModifyAll("Skip Line", true);

        WarehouseReceiptLineMatrix.SetFilter("Location Code", LocationFilter);
        WarehouseReceiptLineMatrix.SetFilter(Date, DateFilter);
        WarehouseReceiptLineMatrix.SetFilter("Document No.", DocumentNoFilter);
        WarehouseReceiptLineMatrix.ModifyAll("Skip Line", false);

        WarehouseReceiptLineMatrix.SetRange("Location Code");
        WarehouseReceiptLineMatrix.SetRange(Date);
        WarehouseReceiptLineMatrix.SetRange("Document No.");
        WarehouseReceiptLineMatrix.SetFilter("Line Type", '%1|%2', WarehouseReceiptLineMatrix."Line Type"::Receipt, WarehouseReceiptLineMatrix."Line Type"::Outstanding);
        WarehouseReceiptLineMatrix.ModifyAll("Skip Line", false);
    end;


    local procedure FieldOnAfterValidate()
    begin
        CurrPage.Update(true); //BEDAV FD 16.09.09 true
    end;

    local procedure SetFieldsEditable()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Receipt, Rec."Line Type"::"To Receive"] then
            Editable_G := true
        else
            Editable_G := false;
    end;

    local procedure GetCaptionClassValue(FieldNo_P: Integer): Text
    begin
        // LW 07.02.2013
        if SizeCaption_G[FieldNo_P] = '' then
            exit(' ')
        else
            exit(SizeCaption_G[FieldNo_P]);
    end;
}

