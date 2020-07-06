page 5079315 "Inventory Matrix Subform"
{
    // BEDAV   USC 19.04.12 InventoryMatrix_GTT ausgebaut, auf Rec mit SourceTableTemporary Yes umgebaut
    // BEDAV   USC 04.02.13 Feld Startdatum für Sollmengen entfernt
    // BEDAV   USC 04.09.13 Property BlankZero bei Feld 1 entfernt, da es bei einem Textfeld nicht funktioniert (Anwendung stürzt ab)
    // BEDAV   USC 28.03.14 Anzeige der Größen in den Spalten-Captions
    // BEDAV   USC 18.12.15 Quellcode aufgeräumt
    // BEDAV   SF  22.02.16 fkt. CallInventoryMatrixCreation um Parameter erw.ShowWhsShipment_P
    // beterna ROP 12.06.18 - #1141,"Field 21".."Field 40"

    AutoSplitKey = true;
    Caption = 'by calender week';
    DataCaptionFields = "Item No.";
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "Inventory Matrix";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                FreezeColumn = "Total Quantity";
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                    Visible = false;
                }
                field("Item No. 2"; "Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                    Editable = false;
                    Visible = false;
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                    Editable = false;
                    Visible = false;
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = false;
                    Visible = false;
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = false;
                    Visible = false;
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    Editable = false;
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Editable = false;
                    Width = 4;
                }
                field("Location Name"; "Location Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Name.';
                }
                field("Line Type"; "Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                    Editable = false;
                    StyleExpr = StyleTxt_G;
                }
                field(Text; Text)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Text.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = StyleTxt_G;
                }
                field("Total Quantity"; "Total Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 3;
                    Editable = false;
                    Style = Strong;
                }
                field("Field 1"; "Field 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 1.';
                    CaptionClass = GetCaptionClassValue(1);
                    Editable = Field1Editable_G;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 2"; "Field 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 2.';
                    CaptionClass = GetCaptionClassValue(2);
                    Editable = Field2Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 3"; "Field 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 3.';
                    CaptionClass = GetCaptionClassValue(3);
                    Editable = Field3Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 4"; "Field 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 4.';
                    CaptionClass = GetCaptionClassValue(4);
                    Editable = Field4Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 5"; "Field 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 5.';
                    CaptionClass = GetCaptionClassValue(5);
                    Editable = Field5Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 6"; "Field 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 6.';
                    CaptionClass = GetCaptionClassValue(6);
                    Editable = Field6Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 7"; "Field 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 7.';
                    CaptionClass = GetCaptionClassValue(7);
                    Editable = Field7Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 8"; "Field 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 8.';
                    CaptionClass = GetCaptionClassValue(8);
                    Editable = Field8Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 9"; "Field 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 9.';
                    CaptionClass = GetCaptionClassValue(9);
                    Editable = Field9Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 10"; "Field 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 10.';
                    CaptionClass = GetCaptionClassValue(10);
                    Editable = Field10Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 11"; "Field 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 11.';
                    CaptionClass = GetCaptionClassValue(11);
                    Editable = Field11Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 12"; "Field 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 12.';
                    CaptionClass = GetCaptionClassValue(12);
                    Editable = Field12Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 13"; "Field 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 13.';
                    CaptionClass = GetCaptionClassValue(13);
                    Editable = Field13Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 14"; "Field 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 14.';
                    CaptionClass = GetCaptionClassValue(14);
                    Editable = Field14Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 15"; "Field 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 15.';
                    CaptionClass = GetCaptionClassValue(15);
                    Editable = Field15Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 16"; "Field 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 16.';
                    CaptionClass = GetCaptionClassValue(16);
                    Editable = Field16Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 17"; "Field 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 17.';
                    CaptionClass = GetCaptionClassValue(17);
                    Editable = Field17Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 18"; "Field 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 18.';
                    CaptionClass = GetCaptionClassValue(18);
                    Editable = Field18Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 19"; "Field 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 19.';
                    CaptionClass = GetCaptionClassValue(19);
                    Editable = Field19Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 20"; "Field 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 20.';
                    CaptionClass = GetCaptionClassValue(20);
                    Editable = Field20Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 21"; "Field 21")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 21.';
                    CaptionClass = GetCaptionClassValue(21);
                    Editable = Field21Editable_G;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 22"; "Field 22")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 22.';
                    CaptionClass = GetCaptionClassValue(22);
                    Editable = Field22Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 23"; "Field 23")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 23.';
                    CaptionClass = GetCaptionClassValue(23);
                    Editable = Field23Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 24"; "Field 24")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 24.';
                    CaptionClass = GetCaptionClassValue(24);
                    Editable = Field24Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 25"; "Field 25")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 25.';
                    CaptionClass = GetCaptionClassValue(25);
                    Editable = Field25Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 26"; "Field 26")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 26.';
                    CaptionClass = GetCaptionClassValue(26);
                    Editable = Field26Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 27"; "Field 27")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 27.';
                    CaptionClass = GetCaptionClassValue(27);
                    Editable = Field27Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 28"; "Field 28")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 28.';
                    CaptionClass = GetCaptionClassValue(28);
                    Editable = Field28Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 29"; "Field 29")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 29.';
                    CaptionClass = GetCaptionClassValue(29);
                    Editable = Field29Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 30"; "Field 30")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 30.';
                    CaptionClass = GetCaptionClassValue(30);
                    Editable = Field30Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 31"; "Field 31")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 31.';
                    CaptionClass = GetCaptionClassValue(31);
                    Editable = Field31Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 32"; "Field 32")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 32.';
                    CaptionClass = GetCaptionClassValue(32);
                    Editable = Field32Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 33"; "Field 33")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 33.';
                    CaptionClass = GetCaptionClassValue(33);
                    Editable = Field33Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 34"; "Field 34")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 34.';
                    CaptionClass = GetCaptionClassValue(34);
                    Editable = Field34Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 35"; "Field 35")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 35.';
                    CaptionClass = GetCaptionClassValue(35);
                    Editable = Field35Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 36"; "Field 36")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 36.';
                    CaptionClass = GetCaptionClassValue(36);
                    Editable = Field36Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 37"; "Field 37")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 37.';
                    CaptionClass = GetCaptionClassValue(37);
                    Editable = Field37Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 38"; "Field 38")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 38.';
                    CaptionClass = GetCaptionClassValue(38);
                    Editable = Field38Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 39"; "Field 39")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 39.';
                    CaptionClass = GetCaptionClassValue(39);
                    Editable = Field39Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 40"; "Field 40")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 40.';
                    CaptionClass = GetCaptionClassValue(40);
                    Editable = Field40Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Show Details")
            {
                ApplicationArea = All;
                Caption = 'Show Details';
                Tooltip = 'Show Details';
                Image = ViewDetails;
                Visible = false;

                trigger OnAction()
                begin
                    ShowDetails();
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    var
        InventoryMatrix_LTT: Record "Inventory Matrix" temporary;
    begin
        InventoryMatrix_LTT.Copy(Rec, true);
        if InventoryMatrix_LTT.Get("Size Line No.") then
            ShowSize(InventoryMatrix_LTT);

        StartDateKeepinStockQtyEditable_G := "Line Type" = "Line Type"::"Keep in Stock Quantities";
    end;

    trigger OnAfterGetRecord()
    begin
        Clear(SizeCaption_G);
        // ShowSize(Rec);  // USC test
        SetFieldsEditable();
        StyleTxt_G := SetStyle(Rec);
    end;

    trigger OnInit()
    begin
        Field20Editable_G := true;
        Field19Editable_G := true;
        Field18Editable_G := true;
        Field17Editable_G := true;
        Field16Editable_G := true;
        Field15Editable_G := true;
        Field14Editable_G := true;
        Field13Editable_G := true;
        Field12Editable_G := true;
        Field11Editable_G := true;
        Field10Editable_G := true;
        Field9Editable_G := true;
        Field8Editable_G := true;
        Field7Editable_G := true;
        Field6Editable_G := true;
        Field5Editable_G := true;
        Field4Editable_G := true;
        Field3Editable_G := true;
        Field2Editable_G := true;
        Field1Editable_G := true;

        //FN ROP 12.06.18...
        Field21Editable_G := true;
        Field22Editable_G := true;
        Field23Editable_G := true;
        Field24Editable_G := true;
        Field25Editable_G := true;
        Field26Editable_G := true;
        Field27Editable_G := true;
        Field28Editable_G := true;
        Field29Editable_G := true;
        Field30Editable_G := true;
        Field31Editable_G := true;
        Field32Editable_G := true;
        Field33Editable_G := true;
        Field34Editable_G := true;
        Field35Editable_G := true;
        Field36Editable_G := true;
        Field37Editable_G := true;
        Field38Editable_G := true;
        Field39Editable_G := true;
        Field40Editable_G := true;
        // ...FN ROP 12.06.18
    end;

    var
        CreateInventoryMatrix_GC: Codeunit "Create Inventory Matrix";
        SizeCaption_G: array[40] of Code[20];
        ItemsWithInventoryOnly_G: Boolean;
        [InDataSet]
        StartDateKeepinStockQtyEditable_G: Boolean;
        [InDataSet]
        Field1Editable_G: Boolean;
        [InDataSet]
        Field2Editable_G: Boolean;
        [InDataSet]
        Field3Editable_G: Boolean;
        [InDataSet]
        Field4Editable_G: Boolean;
        [InDataSet]
        Field5Editable_G: Boolean;
        [InDataSet]
        Field6Editable_G: Boolean;
        [InDataSet]
        Field7Editable_G: Boolean;
        [InDataSet]
        Field8Editable_G: Boolean;
        [InDataSet]
        Field9Editable_G: Boolean;
        [InDataSet]
        Field10Editable_G: Boolean;
        [InDataSet]
        Field11Editable_G: Boolean;
        [InDataSet]
        Field12Editable_G: Boolean;
        [InDataSet]
        Field13Editable_G: Boolean;
        [InDataSet]
        Field14Editable_G: Boolean;
        [InDataSet]
        Field15Editable_G: Boolean;
        [InDataSet]
        Field16Editable_G: Boolean;
        [InDataSet]
        Field17Editable_G: Boolean;
        [InDataSet]
        Field18Editable_G: Boolean;
        [InDataSet]
        Field19Editable_G: Boolean;
        [InDataSet]
        Field20Editable_G: Boolean;
        StyleTxt_G: Text;
        [InDataSet]
        Field21Editable_G: Boolean;
        [InDataSet]
        Field22Editable_G: Boolean;
        [InDataSet]
        Field23Editable_G: Boolean;
        [InDataSet]
        Field24Editable_G: Boolean;
        [InDataSet]
        Field25Editable_G: Boolean;
        [InDataSet]
        Field26Editable_G: Boolean;
        [InDataSet]
        Field27Editable_G: Boolean;
        [InDataSet]
        Field28Editable_G: Boolean;
        [InDataSet]
        Field29Editable_G: Boolean;
        [InDataSet]
        Field30Editable_G: Boolean;
        [InDataSet]
        Field31Editable_G: Boolean;
        [InDataSet]
        Field32Editable_G: Boolean;
        [InDataSet]
        Field33Editable_G: Boolean;
        [InDataSet]
        Field34Editable_G: Boolean;
        [InDataSet]
        Field35Editable_G: Boolean;
        [InDataSet]
        Field36Editable_G: Boolean;
        [InDataSet]
        Field37Editable_G: Boolean;
        [InDataSet]
        Field38Editable_G: Boolean;
        [InDataSet]
        Field39Editable_G: Boolean;
        [InDataSet]
        Field40Editable_G: Boolean;

    [Scope('OnPrem')]
    procedure CallInventoryMatrixCreation(var InventoryMatrix_PT: Record "Inventory Matrix"; ShowInventory_P: Boolean; ShowSale_P: Boolean; ShowPurchase_P: Boolean; ShowSalesOrder_P: Boolean; ShowPurchaseOrder_P: Boolean; ShowKeepInStockQty_P: Boolean; ShowWhsShipment_P: Boolean)
    var
        CreateInventoryMatrix_LC: Codeunit "Create Inventory Matrix";
    begin
        CreateInventoryMatrix_LC.SetItemsWithInventoryOnly(ItemsWithInventoryOnly_G);
        CreateInventoryMatrix_LC.StartCreateMatrix(InventoryMatrix_PT, Rec, ShowInventory_P, ShowSale_P, ShowPurchase_P,
                                                   ShowSalesOrder_P, ShowPurchaseOrder_P, ShowKeepInStockQty_P, ShowWhsShipment_P); //BEDAV SF 22.02.16 ShowWhsShipment_P
    end;

    [Scope('OnPrem')]
    procedure ShowSize(InvMatrix: Record "Inventory Matrix")
    begin
        if InvMatrix."Line Type" <> InvMatrix."Line Type"::Size then
            exit;

        Clear(SizeCaption_G);
        SizeCaption_G[1] := InvMatrix."Field 1";
        SizeCaption_G[2] := InvMatrix."Field 2";
        SizeCaption_G[3] := InvMatrix."Field 3";
        SizeCaption_G[4] := InvMatrix."Field 4";
        SizeCaption_G[5] := InvMatrix."Field 5";
        SizeCaption_G[6] := InvMatrix."Field 6";
        SizeCaption_G[7] := InvMatrix."Field 7";
        SizeCaption_G[8] := InvMatrix."Field 8";
        SizeCaption_G[9] := InvMatrix."Field 9";
        SizeCaption_G[10] := InvMatrix."Field 10";
        SizeCaption_G[11] := InvMatrix."Field 11";
        SizeCaption_G[12] := InvMatrix."Field 12";
        SizeCaption_G[13] := InvMatrix."Field 13";
        SizeCaption_G[14] := InvMatrix."Field 14";
        SizeCaption_G[15] := InvMatrix."Field 15";
        SizeCaption_G[16] := InvMatrix."Field 16";
        SizeCaption_G[17] := InvMatrix."Field 17";
        SizeCaption_G[18] := InvMatrix."Field 18";
        SizeCaption_G[19] := InvMatrix."Field 19";
        SizeCaption_G[20] := InvMatrix."Field 20";

        //FN ROP 12.06.18...
        SizeCaption_G[21] := InvMatrix."Field 21";
        SizeCaption_G[22] := InvMatrix."Field 22";
        SizeCaption_G[23] := InvMatrix."Field 23";
        SizeCaption_G[24] := InvMatrix."Field 24";
        SizeCaption_G[25] := InvMatrix."Field 25";
        SizeCaption_G[26] := InvMatrix."Field 26";
        SizeCaption_G[27] := InvMatrix."Field 27";
        SizeCaption_G[28] := InvMatrix."Field 28";
        SizeCaption_G[29] := InvMatrix."Field 29";
        SizeCaption_G[30] := InvMatrix."Field 30";
        SizeCaption_G[31] := InvMatrix."Field 31";
        SizeCaption_G[32] := InvMatrix."Field 32";
        SizeCaption_G[33] := InvMatrix."Field 33";
        SizeCaption_G[34] := InvMatrix."Field 34";
        SizeCaption_G[35] := InvMatrix."Field 35";
        SizeCaption_G[36] := InvMatrix."Field 36";
        SizeCaption_G[37] := InvMatrix."Field 37";
        SizeCaption_G[38] := InvMatrix."Field 38";
        SizeCaption_G[39] := InvMatrix."Field 39";
        SizeCaption_G[40] := InvMatrix."Field 40";
        // ...FN ROP 12.06.18
    end;

    [Scope('OnPrem')]
    procedure DeleteTmpLines()
    begin
        Reset();
        if not IsEmpty() then begin
            DeleteAll();
            CurrPage.Update();
        end;
    end;

    [Scope('OnPrem')]
    procedure GetTmpRec(var InventoryMatrix_PT: Record "Inventory Matrix")
    begin
        InventoryMatrix_PT.DeleteAll();
        Reset();
        if Find('-') then
            repeat
                InventoryMatrix_PT.Init();
                InventoryMatrix_PT.TransferFields(Rec);
                InventoryMatrix_PT.Insert();
            until Next() = 0;
        InventoryMatrix_PT.Reset();
    end;

    [Scope('OnPrem')]
    procedure GetTmpRecSingle(var InventoryMatrix_PT: Record "Inventory Matrix")
    begin
        InventoryMatrix_PT := Rec;
    end;

    [Scope('OnPrem')]
    procedure CheckIfLineTypeEditable(var InventoryMatrix_PT: Record "Inventory Matrix"): Boolean
    begin
        if InventoryMatrix_PT."Line Type" <> InventoryMatrix_PT."Line Type"::"Keep in Stock Quantities" then
            exit(false)
        else
            exit(true);
    end;

    [Scope('OnPrem')]
    procedure SetItemsWithInventoryOnly(ItemsWithInventoryOnly_P: Boolean)
    begin
        ItemsWithInventoryOnly_G := ItemsWithInventoryOnly_P;
    end;

    [Scope('OnPrem')]
    procedure PrintInventoryMatrix()
    var
        PrintItemInfomatrix_LR: Report "Print Inventory Inform. Matrix";
    begin
        PrintItemInfomatrix_LR.TypeToShow(GetFilter("Line Type"), GetFilter(Colour), GetFilter("Size Run"));
        PrintItemInfomatrix_LR.FillInventoryMatrixTable(Rec);
        PrintItemInfomatrix_LR.RunModal();
    end;

    [Scope('OnPrem')]
    procedure ColourForLineType(): Integer
    begin
        case "Line Type" of
            "Line Type"::Inventory:
                exit(0);                       // Black
            "Line Type"::Sale:
                exit(16711680);                // Blue
            "Line Type"::"Purch. Order":
                exit(255);                     // Red
            "Line Type"::Purchase:
                exit(32768);                   // Green
        end;
    end;

    local procedure SetFieldsEditable()
    var
        LineEditable_L: Boolean;
    begin
        LineEditable_L := CheckIfLineTypeEditable(Rec);

        if "Line No." = 0 then
            exit;

        Field1Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 1"));
        Field2Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 2"));
        Field3Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 3"));
        Field4Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 4"));
        Field5Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 5"));
        Field6Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 6"));
        Field7Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 7"));
        Field8Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 8"));
        Field9Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 9"));
        Field10Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 10"));
        Field11Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 11"));
        Field12Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 12"));
        Field13Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 13"));
        Field14Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 14"));
        Field15Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 15"));
        Field16Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 16"));
        Field17Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 17"));
        Field18Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 18"));
        Field19Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 19"));
        Field20Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 20"));

        //FN ROP 12.06.18...
        Field21Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 21"));
        Field22Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 22"));
        Field23Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 23"));
        Field24Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 24"));
        Field25Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 25"));
        Field26Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 26"));
        Field27Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 27"));
        Field28Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 28"));
        Field29Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 29"));
        Field30Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 30"));
        Field31Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 31"));
        Field32Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 32"));
        Field33Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 33"));
        Field34Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 34"));
        Field35Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 35"));
        Field36Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 36"));
        Field37Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 37"));
        Field38Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 38"));
        Field39Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 39"));
        Field40Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, FieldNo("Field 40"));
        // ...FN ROP 12.06.18
    end;

    [Scope('OnPrem')]
    procedure ShowDetails()
    var
        SalesLine_LT: Record "Sales Line";
        PurchaseLine_LT: Record "Purchase Line";
        SalesLines_LF: Page "Sales Lines";
        PurchaseLines_LF: Page "Purchase Lines";
        LineTypeErr: Label 'Line Type must be Sales Order or Purchase.';
    begin
        // if "Line Type" = "Line Type"::"Sales Order" then begin
        //     //!!  SalesLine_LT.SETCURRENTKEY("No.","Order Type (variable)",Colour,"Document Type",Type,"Shipment Date","Order Season",
        //     //!!                             "Size Run","Sell-to Customer No.");
        //     SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
        //     SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        //     SalesLine_LT.SetRange("No.", "Item No.");
        //     SalesLine_LT.SetRange(Colour, Colour);
        //     SalesLine_LT.SetRange("Size Run", "Size Run");
        //     SalesLine_LT.SetRange("Location Code", "Location Code");
        //     SalesLine_LT.SetFilter("Outstanding Quantity", '>%1', 0);
        //     SalesLine_LT.SetFilter("Shipment Date", GetFilter("Date Filter Sales Order"));
        //     SalesLines_LF.SetTableView(SalesLine_LT);
        //     SalesLines_LF.RunModal();
        // end else
        //     if "Line Type" = "Line Type"::"Purch. Order" then begin
        //         //!!  PurchaseLine_LT.SETCURRENTKEY("No.","Order Type (variable)",Colour,"Document Type",Type,
        //         //!!                                "Expected Receipt Date","Order Season","Size Run");
        //         PurchaseLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
        //         PurchaseLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        //         PurchaseLine_LT.SetRange("No.", "Item No.");
        //         PurchaseLine_LT.SetRange(Colour, Colour);
        //         PurchaseLine_LT.SetRange("Size Run", "Size Run");
        //         PurchaseLine_LT.SetRange("Location Code", "Location Code");
        //         PurchaseLine_LT.SetFilter("Outstanding Quantity", '>%1', 0);
        //         PurchaseLine_LT.SetFilter(PurchaseLine_LT."Expected Receipt Date", GetFilter("Date Filter Sales Order"));
        //         PurchaseLines_LF.SetTableView(PurchaseLine_LT);
        //         PurchaseLines_LF.RunModal();
        //     end else
        //         Error(LineTypeErr);
        case "Line Type" of
            "Line Type"::"Sales Order":
                begin
                    //!!  SalesLine_LT.SETCURRENTKEY("No.","Order Type (variable)",Colour,"Document Type",Type,"Shipment Date","Order Season",
                    //!!                             "Size Run","Sell-to Customer No.");
                    SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
                    SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                    SalesLine_LT.SetRange("No.", "Item No.");
                    SalesLine_LT.SetRange(Colour, Colour);
                    SalesLine_LT.SetRange("Size Run", "Size Run");
                    SalesLine_LT.SetRange("Location Code", "Location Code");
                    SalesLine_LT.SetFilter("Outstanding Quantity", '>%1', 0);
                    SalesLine_LT.SetFilter("Shipment Date", GetFilter("Date Filter Sales Order"));
                    SalesLines_LF.SetTableView(SalesLine_LT);
                    SalesLines_LF.RunModal();
                end;
            "Line Type"::"Purch. Order":
                begin
                    //!!  PurchaseLine_LT.SETCURRENTKEY("No.","Order Type (variable)",Colour,"Document Type",Type,
                    //!!                                "Expected Receipt Date","Order Season","Size Run");
                    PurchaseLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
                    PurchaseLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                    PurchaseLine_LT.SetRange("No.", "Item No.");
                    PurchaseLine_LT.SetRange(Colour, Colour);
                    PurchaseLine_LT.SetRange("Size Run", "Size Run");
                    PurchaseLine_LT.SetRange("Location Code", "Location Code");
                    PurchaseLine_LT.SetFilter("Outstanding Quantity", '>%1', 0);
                    PurchaseLine_LT.SetFilter(PurchaseLine_LT."Expected Receipt Date", GetFilter("Date Filter Sales Order"));
                    PurchaseLines_LF.SetTableView(PurchaseLine_LT);
                    PurchaseLines_LF.RunModal();
                end;
            else
                Error(LineTypeErr);
        end;
    end;

    [Scope('OnPrem')]
    procedure GetCaptionClassValue(FieldNo_P: Integer): Text
    begin
        if SizeCaption_G[FieldNo_P] = '' then
            exit(' ')
        else
            exit(SizeCaption_G[FieldNo_P]);
    end;

    [Scope('OnPrem')]
    procedure ActivateFirstLine()
    begin
        if FindFirst() then
            CurrPage.Activate();
    end;
}

