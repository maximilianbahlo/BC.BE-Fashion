/// <summary>
/// [whse-receipt-matrix]
/// Modules: 
/// </summary>
page 5079281 "Warehouse Receipt Matrix Subf."
{
    // beterna ROP 13.06.18 - #1141, "Field 21".."Field 40"

    AutoSplitKey = true;
    Caption = 'Matrix';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "Warehouse Receipt Line Matrix";
    SourceTableView = SORTING("Warehouse Receipt No.", "Skip Line")
                      WHERE("Skip Line" = CONST(false));

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                FreezeColumn = "Total Quantity";
                ShowCaption = false;
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    Editable = false;
                    Visible = false;
                }
                field(Location; "Location Code" + ' ' + "Location Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location.';
                    Caption = 'Location';
                    Editable = false;
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                    Visible = false;
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Visible = false;
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Visible = false;
                }
                field("Line Type"; "Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                    Editable = false;
                    Visible = false;
                }
                field(Date; Date)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date.';
                    Editable = false;
                }
                field("<Line Type_>"; "Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                    Editable = false;
                }
                field("Line No."; "Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    Editable = false;
                    Visible = false;
                }
                field("Total Quantity"; "Total Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Quantity.';
                    BlankZero = true;
                    Editable = false;
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Field 1"; "Field 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 1.';
                    CaptionClass = GetCaptionClassValue(1);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 2"; "Field 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 2.';
                    CaptionClass = GetCaptionClassValue(2);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 3"; "Field 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 3.';
                    CaptionClass = GetCaptionClassValue(3);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 4"; "Field 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 4.';
                    CaptionClass = GetCaptionClassValue(4);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 5"; "Field 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 5.';
                    CaptionClass = GetCaptionClassValue(5);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 6"; "Field 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 6.';
                    CaptionClass = GetCaptionClassValue(6);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 7"; "Field 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 7.';
                    CaptionClass = GetCaptionClassValue(7);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 8"; "Field 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 8.';
                    CaptionClass = GetCaptionClassValue(8);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 9"; "Field 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 9.';
                    CaptionClass = GetCaptionClassValue(9);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 10"; "Field 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 10.';
                    CaptionClass = GetCaptionClassValue(10);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 11"; "Field 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 11.';
                    CaptionClass = GetCaptionClassValue(11);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 12"; "Field 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 12.';
                    CaptionClass = GetCaptionClassValue(12);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 13"; "Field 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 13.';
                    CaptionClass = GetCaptionClassValue(13);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 14"; "Field 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 14.';
                    CaptionClass = GetCaptionClassValue(14);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 15"; "Field 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 15.';
                    CaptionClass = GetCaptionClassValue(15);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 16"; "Field 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 16.';
                    CaptionClass = GetCaptionClassValue(16);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 17"; "Field 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 17.';
                    CaptionClass = GetCaptionClassValue(17);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 18"; "Field 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 18.';
                    CaptionClass = GetCaptionClassValue(18);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 19"; "Field 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 19.';
                    CaptionClass = GetCaptionClassValue(19);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 20"; "Field 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 20.';
                    CaptionClass = GetCaptionClassValue(20);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 21"; "Field 21")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 21.';
                    CaptionClass = GetCaptionClassValue(21);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 22"; "Field 22")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 22.';
                    CaptionClass = GetCaptionClassValue(22);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 23"; "Field 23")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 23.';
                    CaptionClass = GetCaptionClassValue(23);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 24"; "Field 24")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 24.';
                    CaptionClass = GetCaptionClassValue(24);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 25"; "Field 25")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 25.';
                    CaptionClass = GetCaptionClassValue(25);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 26"; "Field 26")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 26.';
                    CaptionClass = GetCaptionClassValue(26);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 27"; "Field 27")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 27.';
                    CaptionClass = GetCaptionClassValue(27);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 28"; "Field 28")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 28.';
                    CaptionClass = GetCaptionClassValue(28);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 29"; "Field 29")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 29.';
                    CaptionClass = GetCaptionClassValue(29);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 30"; "Field 30")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 30.';
                    CaptionClass = GetCaptionClassValue(30);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 31"; "Field 31")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 31.';
                    CaptionClass = GetCaptionClassValue(31);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 32"; "Field 32")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 32.';
                    CaptionClass = GetCaptionClassValue(32);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 33"; "Field 33")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 33.';
                    CaptionClass = GetCaptionClassValue(33);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 34"; "Field 34")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 34.';
                    CaptionClass = GetCaptionClassValue(34);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 35"; "Field 35")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 35.';
                    CaptionClass = GetCaptionClassValue(35);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 36"; "Field 36")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 36.';
                    CaptionClass = GetCaptionClassValue(36);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 37"; "Field 37")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 37.';
                    CaptionClass = GetCaptionClassValue(37);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 38"; "Field 38")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 38.';
                    CaptionClass = GetCaptionClassValue(38);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 39"; "Field 39")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 39.';
                    CaptionClass = GetCaptionClassValue(39);
                    Editable = Editable_G;
                    StyleExpr = SizeFieldsStyle_G;

                    trigger OnValidate()
                    begin
                        FieldOnAfterValidate();
                    end;
                }
                field("Field 40"; "Field 40")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 40.';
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
        WarehouseReceiptLineMatrix_GT.SetRange("Warehouse Receipt No.", "Warehouse Receipt No.");
        WarehouseReceiptLineMatrix_GT.SetRange("Item No.", "Item No.");
        WarehouseReceiptLineMatrix_GT.SetRange("Size Run", "Size Run");
        WarehouseReceiptLineMatrix_GT.SetRange("Line Type", "Line Type"::Size);
        if WarehouseReceiptLineMatrix_GT.Find('-') then
            ShowSize(WarehouseReceiptLineMatrix_GT);

        SetFieldsEditable();
        SizeFieldsStyle_G := SetStyle(Rec);
    end;

    trigger OnAfterGetRecord()
    begin
        CalcFields("Location Name");
        SizeFieldsStyle_G := SetStyle(Rec);
    end;

    trigger OnClosePage()
    begin
        //Fashion BEDAV FLB 12.01.06...
        CheckInsertedLinesForDelete();
        ReleaseOpenedPurchDocs();
        //...Fashion BEDAV FLB 12.01.06
    end;

    var
        WarehouseReceiptLineMatrix_GT: Record "Warehouse Receipt Line Matrix";
        WhseReceiptLineMatrixMgmt_GC: Codeunit "Whse Receipt Line Matrix Mgmt.";
        SizeCaption_G: array[40] of Text[30];
        LocationFilter_G: Text[1024];
        DocumentNoFilter_G: Text[1024];
        DateFilter_G: Text[1024];
        SizeFieldsStyle_G: Text;
        [InDataSet]
        Editable_G: Boolean;

    [Scope('OnPrem')]
    procedure ShowSize(WarehouseReceiptLineMatrix_PT: Record "Warehouse Receipt Line Matrix")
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
        FieldTab_L.SetRange(TableNo, Database::"Warehouse Receipt Line Matrix");
        FieldTab_L.SetFilter(FieldName, 'Field*');
        if FieldTab_L.Find('-') then
            repeat
                Counter_L := Counter_L + 1;
                FR_L := RR_L.Field(FieldTab_L."No.");
                SizeCaption_G[Counter_L] := '11,' + WarehouseReceiptLineMatrix_PT."Size Run" + ',' + Format(Counter_L) + ',' + Format(FR_L.Value());
            until FieldTab_L.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure SetShipZero()
    begin
        WhseReceiptLineMatrixMgmt_GC.SetShipToZero(Rec);
    end;

    [Scope('OnPrem')]
    procedure SetFirstComplete()
    begin
        WhseReceiptLineMatrixMgmt_GC.SetShipToFirstDate(Rec);
    end;

    [Scope('OnPrem')]
    procedure SetAllQuantities()
    begin
        WhseReceiptLineMatrixMgmt_GC.SetShipToAllQuantities(Rec, LocationFilter_G, DocumentNoFilter_G, DateFilter_G);
    end;

    [Scope('OnPrem')]
    procedure SetOrderQuantities()
    begin
        WhseReceiptLineMatrixMgmt_GC.SetShipToOrderQuantities(Rec, LocationFilter_G, DocumentNoFilter_G, DateFilter_G);
    end;

    [Scope('OnPrem')]
    procedure LineDisband(WHRL_R_L: Record "Warehouse Receipt Line")
    begin
        WhseReceiptLineMatrixMgmt_GC.DisbandReceiptLineMatrix(Rec, WHRL_R_L);
    end;

    [Scope('OnPrem')]
    procedure SetFilters(WHRL_LT: Record "Warehouse Receipt Line"; LocationFilter_L: Text[1024]; DocumentNoFilter_L: Text[1024]; DateFilter_L: Text[1024]): Boolean
    var
        WarehouseReceiptLineMatrix_LT: Record "Warehouse Receipt Line Matrix";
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

    local procedure FieldOnAfterValidate()
    begin
        CurrPage.Update(true); //BEDAV FD 16.09.09 TRUE
    end;

    local procedure SetFieldsEditable()
    begin
        if "Line Type" in ["Line Type"::Receipt, "Line Type"::"To Receive"] then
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

