/// <summary>
/// [inventory-matrix]
/// Modules: 
/// </summary>
page 5079315 "BET FN Inventory Matrix Subp"
{
    // BEDAV   USC 19.04.12 InventoryMatrix_GTT ausgebaut, auf Rec mit SourceTableTemporary Yes umgebaut
    // BEDAV   USC 04.02.13 Feld Startdatum für Sollmengen entfernt
    // BEDAV   USC 04.09.13 Property BlankZero bei Feld 1 entfernt, da es bei einem Textfeld nicht funktioniert (Anwendung stürzt ab)
    // BEDAV   USC 28.03.14 Anzeige der Größen in den Spalten-Captions
    // BEDAV   USC 18.12.15 Quellcode aufgeräumt
    // BEDAV   SF  22.02.16 fkt. CallInventoryMatrixCreation um Parameter erw.ShowWhsShipment_P
    // beterna ROP 12.06.18 - #1141,"Field 21".."Field 40"

    AutoSplitKey = true;
    Caption = 'Inventory';
    DataCaptionFields = "Item No.";
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Inventory Matrix";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                FreezeColumn = "Total Quantity";
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                    Visible = false;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                    Editable = false;
                    Visible = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                    Editable = false;
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = false;
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = false;
                    Visible = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    Editable = false;
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Editable = false;
                    Width = 4;
                }
                field("Location Name"; Rec."Location Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Name.';
                }
                field("Line Type"; Rec."Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                    Editable = false;
                    StyleExpr = StyleTxt_G;
                }
                field(Text; Rec.Text)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Text.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = StyleTxt_G;
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 3;
                    Editable = false;
                    Style = Strong;
                }
                field("Field 1"; Rec."Field 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 1.';
                    CaptionClass = GetCaptionClassValue(1);
                    Editable = Field1Editable_G;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 2"; Rec."Field 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 2.';
                    CaptionClass = GetCaptionClassValue(2);
                    Editable = Field2Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 3"; Rec."Field 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 3.';
                    CaptionClass = GetCaptionClassValue(3);
                    Editable = Field3Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 4"; Rec."Field 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 4.';
                    CaptionClass = GetCaptionClassValue(4);
                    Editable = Field4Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 5"; Rec."Field 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 5.';
                    CaptionClass = GetCaptionClassValue(5);
                    Editable = Field5Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 6"; Rec."Field 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 6.';
                    CaptionClass = GetCaptionClassValue(6);
                    Editable = Field6Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 7"; Rec."Field 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 7.';
                    CaptionClass = GetCaptionClassValue(7);
                    Editable = Field7Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 8"; Rec."Field 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 8.';
                    CaptionClass = GetCaptionClassValue(8);
                    Editable = Field8Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 9"; Rec."Field 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 9.';
                    CaptionClass = GetCaptionClassValue(9);
                    Editable = Field9Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 10"; Rec."Field 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 10.';
                    CaptionClass = GetCaptionClassValue(10);
                    Editable = Field10Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 11"; Rec."Field 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 11.';
                    CaptionClass = GetCaptionClassValue(11);
                    Editable = Field11Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 12"; Rec."Field 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 12.';
                    CaptionClass = GetCaptionClassValue(12);
                    Editable = Field12Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 13"; Rec."Field 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 13.';
                    CaptionClass = GetCaptionClassValue(13);
                    Editable = Field13Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 14"; Rec."Field 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 14.';
                    CaptionClass = GetCaptionClassValue(14);
                    Editable = Field14Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 15"; Rec."Field 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 15.';
                    CaptionClass = GetCaptionClassValue(15);
                    Editable = Field15Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 16"; Rec."Field 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 16.';
                    CaptionClass = GetCaptionClassValue(16);
                    Editable = Field16Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 17"; Rec."Field 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 17.';
                    CaptionClass = GetCaptionClassValue(17);
                    Editable = Field17Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 18"; Rec."Field 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 18.';
                    CaptionClass = GetCaptionClassValue(18);
                    Editable = Field18Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 19"; Rec."Field 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 19.';
                    CaptionClass = GetCaptionClassValue(19);
                    Editable = Field19Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 20"; Rec."Field 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 20.';
                    CaptionClass = GetCaptionClassValue(20);
                    Editable = Field20Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 21"; Rec."Field 21")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 21.';
                    CaptionClass = GetCaptionClassValue(21);
                    Editable = Field21Editable_G;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 22"; Rec."Field 22")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 22.';
                    CaptionClass = GetCaptionClassValue(22);
                    Editable = Field22Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 23"; Rec."Field 23")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 23.';
                    CaptionClass = GetCaptionClassValue(23);
                    Editable = Field23Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 24"; Rec."Field 24")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 24.';
                    CaptionClass = GetCaptionClassValue(24);
                    Editable = Field24Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 25"; Rec."Field 25")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 25.';
                    CaptionClass = GetCaptionClassValue(25);
                    Editable = Field25Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 26"; Rec."Field 26")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 26.';
                    CaptionClass = GetCaptionClassValue(26);
                    Editable = Field26Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 27"; Rec."Field 27")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 27.';
                    CaptionClass = GetCaptionClassValue(27);
                    Editable = Field27Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 28"; Rec."Field 28")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 28.';
                    CaptionClass = GetCaptionClassValue(28);
                    Editable = Field28Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 29"; Rec."Field 29")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 29.';
                    CaptionClass = GetCaptionClassValue(29);
                    Editable = Field29Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 30"; Rec."Field 30")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 30.';
                    CaptionClass = GetCaptionClassValue(30);
                    Editable = Field30Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 31"; Rec."Field 31")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 31.';
                    CaptionClass = GetCaptionClassValue(31);
                    Editable = Field31Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 32"; Rec."Field 32")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 32.';
                    CaptionClass = GetCaptionClassValue(32);
                    Editable = Field32Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 33"; Rec."Field 33")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 33.';
                    CaptionClass = GetCaptionClassValue(33);
                    Editable = Field33Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 34"; Rec."Field 34")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 34.';
                    CaptionClass = GetCaptionClassValue(34);
                    Editable = Field34Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 35"; Rec."Field 35")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 35.';
                    CaptionClass = GetCaptionClassValue(35);
                    Editable = Field35Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 36"; Rec."Field 36")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 36.';
                    CaptionClass = GetCaptionClassValue(36);
                    Editable = Field36Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 37"; Rec."Field 37")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 37.';
                    CaptionClass = GetCaptionClassValue(37);
                    Editable = Field37Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 38"; Rec."Field 38")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 38.';
                    CaptionClass = GetCaptionClassValue(38);
                    Editable = Field38Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 39"; Rec."Field 39")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 39.';
                    CaptionClass = GetCaptionClassValue(39);
                    Editable = Field39Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 40"; Rec."Field 40")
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
        TempInventoryMatrix_LTT: Record "BET FN Inventory Matrix" temporary;
    begin
        TempInventoryMatrix_LTT.Copy(Rec, true);
        if TempInventoryMatrix_LTT.Get(Rec."Size Line No.") then
            ShowSize(TempInventoryMatrix_LTT);

        StartDateKeepinStockQtyEditable_G := Rec."Line Type" = Rec."Line Type"::"Keep in Stock Quantities";
    end;

    trigger OnAfterGetRecord()
    begin
        Clear(SizeCaption_G);
        // ShowSize(Rec);  // USC test
        SetFieldsEditable();
        StyleTxt_G := Rec.SetStyle(Rec);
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
        CreateInventoryMatrix_GC: Codeunit "BET FN Create Inventory Matrix";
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
        BETFNTypeofSortingGlobal: Enum "BET FN Type of Sorting";

    /// <summary>
    /// #region [store-manager]
    /// </summary>
    /// <param name="BETFNTypeofSorting"></param>
    procedure SetStoremanagerLocationSorting(BETFNTypeofSorting: Enum "BET FN Type of Sorting")
    begin
        BETFNTypeofSortingGlobal := BETFNTypeofSorting;
    end;

    procedure CallInventoryMatrixCreation(var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; ShowInventory_P: Boolean; ShowSale_P: Boolean; ShowPurchase_P: Boolean; ShowSalesOrder_P: Boolean; ShowPurchaseOrder_P: Boolean; ShowKeepInStockQty_P: Boolean; ShowWhsShipment_P: Boolean)
    var
        CreateInventoryMatrix_LC: Codeunit "BET FN Create Inventory Matrix";
    begin
        CreateInventoryMatrix_LC.SetItemsWithInventoryOnly(ItemsWithInventoryOnly_G);
        CreateInventoryMatrix_LC.SetStoremanagerLocationSorting(BETFNTypeofSortingGlobal);
        CreateInventoryMatrix_LC.StartCreateMatrix(InventoryMatrix_PT, Rec, ShowInventory_P, ShowSale_P, ShowPurchase_P,
                                                   ShowSalesOrder_P, ShowPurchaseOrder_P, ShowKeepInStockQty_P, ShowWhsShipment_P); //BEDAV SF 22.02.16 ShowWhsShipment_P

        OnAfterCallInventoryMatrixCreation(InventoryMatrix_PT, Rec, ShowInventory_P, ShowSale_P, ShowPurchase_P, ShowSalesOrder_P, ShowPurchaseOrder_P, ShowKeepInStockQty_P, ShowWhsShipment_P);
    end;

    procedure ShowSize(InvMatrix: Record "BET FN Inventory Matrix")
    var
        RecRef_L: RecordRef;
        I_L: Integer;
    begin
        if InvMatrix."Line Type" <> InvMatrix."Line Type"::Size then
            exit;

        Clear(SizeCaption_G);
        RecRef_L.GetTable(InvMatrix);
        for I_L := 1 to 40 do
            SizeCaption_G[I_L] := '11,' + ConvertStr(InvMatrix."Size Run", ',', '.') + ',' + Format(I_L) + ',' + Format(RecRef_L.Field(29 + I_L));
    end;

    procedure DeleteTmpLines()
    begin
        Rec.Reset();
        if not Rec.IsEmpty() then begin
            Rec.DeleteAll();
            CurrPage.Update();
        end;
    end;

    procedure GetTmpRec(var InventoryMatrix_PT: Record "BET FN Inventory Matrix")
    begin
        InventoryMatrix_PT.Reset();
        InventoryMatrix_PT.DeleteAll();
        Rec.Reset();
        if Rec.FindSet() then
            repeat
                InventoryMatrix_PT.Init();
                InventoryMatrix_PT.TransferFields(Rec);
                InventoryMatrix_PT.Insert();
            until Rec.Next() = 0;
        InventoryMatrix_PT.Reset();
    end;

    procedure GetTmpRecSingle(var InventoryMatrix_PT: Record "BET FN Inventory Matrix")
    begin
        InventoryMatrix_PT.Reset();
        InventoryMatrix_PT.DeleteAll();
        InventoryMatrix_PT.TransferFields(Rec);
    end;

    procedure CheckIfLineTypeEditable(var InventoryMatrix_PT: Record "BET FN Inventory Matrix"): Boolean
    begin
        if InventoryMatrix_PT."Line Type" <> InventoryMatrix_PT."Line Type"::"Keep in Stock Quantities" then
            exit(false)
        else
            exit(true);
    end;

    procedure SetItemsWithInventoryOnly(ItemsWithInventoryOnly_P: Boolean)
    begin
        ItemsWithInventoryOnly_G := ItemsWithInventoryOnly_P;
    end;

    procedure PrintInventoryMatrix()
    var
        PrintItemInfomatrix_LR: Report "BET FN Print Invt Info Mtx";
    begin
        PrintItemInfomatrix_LR.TypeToShow(Rec.GetFilter("Line Type"), Rec.GetFilter(Colour), Rec.GetFilter("Size Run"));
        PrintItemInfomatrix_LR.FillInventoryMatrixTable(Rec);
        PrintItemInfomatrix_LR.RunModal();
    end;

    procedure ColourForLineType(): Integer
    begin
        case Rec."Line Type" of
            Rec."Line Type"::Inventory:
                exit(0);                       // Black
            Rec."Line Type"::Sale:
                exit(16711680);                // Blue
            Rec."Line Type"::"Purch. Order":
                exit(255);                     // Red
            Rec."Line Type"::Purchase:
                exit(32768);                   // Green
        end;
    end;

    local procedure SetFieldsEditable()
    var
        LineEditable_L: Boolean;
    begin
        LineEditable_L := CheckIfLineTypeEditable(Rec);

        if Rec."Line No." = 0 then
            exit;

        Field1Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 1"));
        Field2Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 2"));
        Field3Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 3"));
        Field4Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 4"));
        Field5Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 5"));
        Field6Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 6"));
        Field7Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 7"));
        Field8Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 8"));
        Field9Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 9"));
        Field10Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 10"));
        Field11Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 11"));
        Field12Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 12"));
        Field13Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 13"));
        Field14Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 14"));
        Field15Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 15"));
        Field16Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 16"));
        Field17Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 17"));
        Field18Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 18"));
        Field19Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 19"));
        Field20Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 20"));

        //FN ROP 12.06.18...
        Field21Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 21"));
        Field22Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 22"));
        Field23Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 23"));
        Field24Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 24"));
        Field25Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 25"));
        Field26Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 26"));
        Field27Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 27"));
        Field28Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 28"));
        Field29Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 29"));
        Field30Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 30"));
        Field31Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 31"));
        Field32Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 32"));
        Field33Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 33"));
        Field34Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 34"));
        Field35Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 35"));
        Field36Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 36"));
        Field37Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 37"));
        Field38Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 38"));
        Field39Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 39"));
        Field40Editable_G := LineEditable_L and CreateInventoryMatrix_GC.FieldKeepInStockQtyIsEditable(Rec, Rec, Rec.FieldNo("Field 40"));
        // ...FN ROP 12.06.18
    end;

    procedure ShowDetails()
    var
        SalesLine_LT: Record "Sales Line";
        PurchaseLine_LT: Record "Purchase Line";
        SalesLines_LF: Page "Sales Lines";
        PurchaseLines_LF: Page "Purchase Lines";
        LineTypeErr: Label 'Line Type must be Sales Order or Purchase.';
    begin
        // if "Line Type" = "Line Type"::"Sales Order" then begin
        //     //!!  SalesLine_LT.SetCurrentKey("No.","Order Type (variable)",Colour,"Document Type",Type,"Shipment Date","Order Season",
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
        //         //!!  PurchaseLine_LT.SetCurrentKey("No.","Order Type (variable)",Colour,"Document Type",Type,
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
        case Rec."Line Type" of
            Rec."Line Type"::"Sales Order":
                begin
                    //!!  SalesLine_LT.SetCurrentKey("No.","Order Type (variable)",Colour,"Document Type",Type,"Shipment Date","Order Season",
                    //!!                             "Size Run","Sell-to Customer No.");
                    SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
                    SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                    SalesLine_LT.SetRange("No.", Rec."Item No.");
                    SalesLine_LT.SetRange("BET FN Colour", Rec.Colour);
                    SalesLine_LT.SetRange("BET FN Size Run", Rec."Size Run");
                    SalesLine_LT.SetRange("Location Code", Rec."Location Code");
                    SalesLine_LT.SetFilter("Outstanding Quantity", '>%1', 0);
                    SalesLine_LT.SetFilter("Shipment Date", Rec.GetFilter("Date Filter Sales Order"));
                    SalesLines_LF.SetTableView(SalesLine_LT);
                    SalesLines_LF.RunModal();
                end;
            Rec."Line Type"::"Purch. Order":
                begin
                    //!!  PurchaseLine_LT.SetCurrentKey("No.","Order Type (variable)",Colour,"Document Type",Type,
                    //!!                                "Expected Receipt Date","Order Season","Size Run");
                    PurchaseLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
                    PurchaseLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                    PurchaseLine_LT.SetRange("No.", Rec."Item No.");
                    PurchaseLine_LT.SetRange("BET FN Colour", Rec.Colour);
                    PurchaseLine_LT.SetRange("BET FN Size Run", Rec."Size Run");
                    PurchaseLine_LT.SetRange("Location Code", Rec."Location Code");
                    PurchaseLine_LT.SetFilter("Outstanding Quantity", '>%1', 0);
                    PurchaseLine_LT.SetFilter(PurchaseLine_LT."Expected Receipt Date", Rec.GetFilter("Date Filter Sales Order"));
                    PurchaseLines_LF.SetTableView(PurchaseLine_LT);
                    PurchaseLines_LF.RunModal();
                end;
            else
                Error(LineTypeErr);
        end;
    end;

    procedure GetCaptionClassValue(FieldNo_P: Integer): Text
    begin
        if SizeCaption_G[FieldNo_P] = '' then
            exit(' ')
        else
            exit(SizeCaption_G[FieldNo_P]);
    end;

    procedure ActivateFirstLine()
    begin
        if Rec.FindFirst() then
            CurrPage.Activate();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCallInventoryMatrixCreation(var BETFNInventoryMatrixFilter: Record "BET FN Inventory Matrix"; var BETFNInventoryMatrix: Record "BET FN Inventory Matrix" temporary; ShowInventory: Boolean; ShowSale: Boolean; ShowPurchase: Boolean; ShowSalesOrder: Boolean; ShowPurchaseOrder: Boolean; ShowKeepInStockQty: Boolean; ShowWhsShipment: Boolean)
    begin
    end;
}

