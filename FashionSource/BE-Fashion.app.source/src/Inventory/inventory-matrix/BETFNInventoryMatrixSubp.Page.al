/// <summary>
/// [inventory-matrix]
/// Modules: 
/// </summary>
page 5079315 "BET FN Inventory Matrix Subp"
{
    AutoSplitKey = true;
    Caption = 'Lines';
    DataCaptionFields = "Item No.";
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Inventory Matrix";
    SourceTableTemporary = true;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Inventory Matrix" = r,
                      tabledata "BET FN Keep In Stock Qties" = r,
                      tabledata "Item Ledger Entry" = r,
                      tabledata "Purchase Line" = r,
                      tabledata "Sales Line" = r,
                      tabledata "Value Entry" = r,
                      tabledata "Warehouse Shipment Line" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                FreezeColumn = "Total Quantity";
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    Editable = false;
                    Visible = ItemNoVisible;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    Editable = false;
                    Visible = ItemNo2Visible;
                }
                field("Item Description"; Rec."Item Description")
                {
                    Editable = false;
                    Visible = ItemDescriptionVisible;
                }
                field("Size Run"; Rec."Size Run")
                {
                    Editable = false;
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    Editable = false;
                    Visible = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Editable = false;
                    Width = 4;
                }
                field("Location Name"; Rec."Location Name")
                {
                    Editable = false;
                    Visible = LocationNameVisible;
                }
                field("Line Type"; Rec."Line Type")
                {
                    Editable = false;
                    StyleExpr = StyleTxt_G;
                }
                field("Text"; Rec.Text)
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = StyleTxt_G;
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 3;
                    Editable = false;
                    Style = Strong;
                }
                field("Field 1"; Rec."Field 1")
                {
                    CaptionClass = GetCaptionClassValue(1);
                    Editable = Field1Editable_G;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 2"; Rec."Field 2")
                {
                    CaptionClass = GetCaptionClassValue(2);
                    Editable = Field2Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 3"; Rec."Field 3")
                {
                    CaptionClass = GetCaptionClassValue(3);
                    Editable = Field3Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 4"; Rec."Field 4")
                {
                    CaptionClass = GetCaptionClassValue(4);
                    Editable = Field4Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 5"; Rec."Field 5")
                {
                    CaptionClass = GetCaptionClassValue(5);
                    Editable = Field5Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 6"; Rec."Field 6")
                {
                    CaptionClass = GetCaptionClassValue(6);
                    Editable = Field6Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 7"; Rec."Field 7")
                {
                    CaptionClass = GetCaptionClassValue(7);
                    Editable = Field7Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 8"; Rec."Field 8")
                {
                    CaptionClass = GetCaptionClassValue(8);
                    Editable = Field8Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 9"; Rec."Field 9")
                {
                    CaptionClass = GetCaptionClassValue(9);
                    Editable = Field9Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 10"; Rec."Field 10")
                {
                    CaptionClass = GetCaptionClassValue(10);
                    Editable = Field10Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 11"; Rec."Field 11")
                {
                    CaptionClass = GetCaptionClassValue(11);
                    Editable = Field11Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 12"; Rec."Field 12")
                {
                    CaptionClass = GetCaptionClassValue(12);
                    Editable = Field12Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 13"; Rec."Field 13")
                {
                    CaptionClass = GetCaptionClassValue(13);
                    Editable = Field13Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 14"; Rec."Field 14")
                {
                    CaptionClass = GetCaptionClassValue(14);
                    Editable = Field14Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 15"; Rec."Field 15")
                {
                    CaptionClass = GetCaptionClassValue(15);
                    Editable = Field15Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 16"; Rec."Field 16")
                {
                    CaptionClass = GetCaptionClassValue(16);
                    Editable = Field16Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 17"; Rec."Field 17")
                {
                    CaptionClass = GetCaptionClassValue(17);
                    Editable = Field17Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 18"; Rec."Field 18")
                {
                    CaptionClass = GetCaptionClassValue(18);
                    Editable = Field18Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 19"; Rec."Field 19")
                {
                    CaptionClass = GetCaptionClassValue(19);
                    Editable = Field19Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 20"; Rec."Field 20")
                {
                    CaptionClass = GetCaptionClassValue(20);
                    Editable = Field20Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 21"; Rec."Field 21")
                {
                    CaptionClass = GetCaptionClassValue(21);
                    Editable = Field21Editable_G;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 22"; Rec."Field 22")
                {
                    CaptionClass = GetCaptionClassValue(22);
                    Editable = Field22Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 23"; Rec."Field 23")
                {
                    CaptionClass = GetCaptionClassValue(23);
                    Editable = Field23Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 24"; Rec."Field 24")
                {
                    CaptionClass = GetCaptionClassValue(24);
                    Editable = Field24Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 25"; Rec."Field 25")
                {
                    CaptionClass = GetCaptionClassValue(25);
                    Editable = Field25Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 26"; Rec."Field 26")
                {
                    CaptionClass = GetCaptionClassValue(26);
                    Editable = Field26Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 27"; Rec."Field 27")
                {
                    CaptionClass = GetCaptionClassValue(27);
                    Editable = Field27Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 28"; Rec."Field 28")
                {
                    CaptionClass = GetCaptionClassValue(28);
                    Editable = Field28Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 29"; Rec."Field 29")
                {
                    CaptionClass = GetCaptionClassValue(29);
                    Editable = Field29Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 30"; Rec."Field 30")
                {
                    CaptionClass = GetCaptionClassValue(30);
                    Editable = Field30Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 31"; Rec."Field 31")
                {
                    CaptionClass = GetCaptionClassValue(31);
                    Editable = Field31Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 32"; Rec."Field 32")
                {
                    CaptionClass = GetCaptionClassValue(32);
                    Editable = Field32Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 33"; Rec."Field 33")
                {
                    CaptionClass = GetCaptionClassValue(33);
                    Editable = Field33Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 34"; Rec."Field 34")
                {
                    CaptionClass = GetCaptionClassValue(34);
                    Editable = Field34Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 35"; Rec."Field 35")
                {
                    CaptionClass = GetCaptionClassValue(35);
                    Editable = Field35Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 36"; Rec."Field 36")
                {
                    CaptionClass = GetCaptionClassValue(36);
                    Editable = Field36Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 37"; Rec."Field 37")
                {
                    CaptionClass = GetCaptionClassValue(37);
                    Editable = Field37Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 38"; Rec."Field 38")
                {
                    CaptionClass = GetCaptionClassValue(38);
                    Editable = Field38Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 39"; Rec."Field 39")
                {
                    CaptionClass = GetCaptionClassValue(39);
                    Editable = Field39Editable_G;
                    Style = None;
                    StyleExpr = StyleTxt_G;
                    Width = 6;
                }
                field("Field 40"; Rec."Field 40")
                {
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
        area(Processing)
        {
            action("Show Details")
            {
                Caption = 'Show Details';
                ToolTip = 'Show the lines which are the basis for the calculation. (Ctrl+Shift+D)';
                Image = ViewDetails;
                Visible = true;
                ShortcutKey = 'Ctrl+Shift+D';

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

    end;

    trigger OnAfterGetRecord()
    begin
        Clear(SizeCaption_G);
        SetFieldsEditable();
        StyleTxt_G := Rec.SetStyle(Rec);
    end;

    trigger OnInit()
    begin
        Field1Editable_G := true;
        Field2Editable_G := true;
        Field3Editable_G := true;
        Field4Editable_G := true;
        Field5Editable_G := true;
        Field6Editable_G := true;
        Field7Editable_G := true;
        Field8Editable_G := true;
        Field9Editable_G := true;
        Field10Editable_G := true;
        Field11Editable_G := true;
        Field12Editable_G := true;
        Field13Editable_G := true;
        Field14Editable_G := true;
        Field15Editable_G := true;
        Field16Editable_G := true;
        Field17Editable_G := true;
        Field18Editable_G := true;
        Field19Editable_G := true;
        Field20Editable_G := true;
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
    end;

    var
        CreateInventoryMatrix_GC: Codeunit "BET FN Create Inventory Matrix";
        Field1Editable_G: Boolean;
        Field2Editable_G: Boolean;
        Field3Editable_G: Boolean;
        Field4Editable_G: Boolean;
        Field5Editable_G: Boolean;
        Field6Editable_G: Boolean;
        Field7Editable_G: Boolean;
        Field8Editable_G: Boolean;
        Field9Editable_G: Boolean;
        Field10Editable_G: Boolean;
        Field11Editable_G: Boolean;
        Field12Editable_G: Boolean;
        Field13Editable_G: Boolean;
        Field14Editable_G: Boolean;
        Field15Editable_G: Boolean;
        Field16Editable_G: Boolean;
        Field17Editable_G: Boolean;
        Field18Editable_G: Boolean;
        Field19Editable_G: Boolean;
        Field20Editable_G: Boolean;
        Field21Editable_G: Boolean;
        Field22Editable_G: Boolean;
        Field23Editable_G: Boolean;
        Field24Editable_G: Boolean;
        Field25Editable_G: Boolean;
        Field26Editable_G: Boolean;
        Field27Editable_G: Boolean;
        Field28Editable_G: Boolean;
        Field29Editable_G: Boolean;
        Field30Editable_G: Boolean;
        Field31Editable_G: Boolean;
        Field32Editable_G: Boolean;
        Field33Editable_G: Boolean;
        Field34Editable_G: Boolean;
        Field35Editable_G: Boolean;
        Field36Editable_G: Boolean;
        Field37Editable_G: Boolean;
        Field38Editable_G: Boolean;
        Field39Editable_G: Boolean;
        Field40Editable_G: Boolean;
        ItemsWithInventoryOnly_G: Boolean;
        SizeCaption_G: array[40] of Code[20];
        BETFNTypeofSortingGlobal: Enum "BET FN Type of Sorting";
        StyleTxt_G: Text;
        LocationNameVisible: Boolean;
        ItemNoVisible: Boolean;
        ItemNo2Visible: Boolean;
        ItemDescriptionVisible: Boolean;

    /// <summary>
    /// #region [store-manager]
    /// </summary>
    /// <param name="BETFNTypeofSorting"></param>
    [Obsolete('#36962 Pending removal - Not used', '25.3')]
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
                                                   ShowSalesOrder_P, ShowPurchaseOrder_P, ShowKeepInStockQty_P, ShowWhsShipment_P);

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
            CurrPage.Update(false);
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

    [Obsolete('#36962 Pending removal - Not used', '25.3')]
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

    [Obsolete('#36962 Pending removal - Not used anymore', '25.3')]
    procedure PrintInventoryMatrix()
    var
#pragma warning disable AL0432
        PrintItemInfomatrix_LR: Report "BET FN Print Invt Info Mtx";
#pragma warning restore AL0432
    begin
        PrintItemInfomatrix_LR.TypeToShow(CopyStr(Rec.GetFilter("Line Type"), 1, 250), CopyStr(Rec.GetFilter(Colour), 1, 30), CopyStr(Rec.GetFilter("Size Run"), 1, 30));
        PrintItemInfomatrix_LR.FillInventoryMatrixTable(Rec);
        PrintItemInfomatrix_LR.RunModal();
    end;

    [Obsolete('#36962 Pending removal - procdure not used', '25.3')]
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
    end;

    procedure ShowDetails()
    var
        PurchaseLine: Record "Purchase Line";
        SalesLine: Record "Sales Line";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        BETFNKeepInStockQties: Record "BET FN Keep In Stock Qties";
        ValueEntry: Record "Value Entry";
        PurchaseLines: Page "Purchase Lines";
        SalesLines: Page "Sales Lines";
        WhseShipmentLines: Page "Whse. Shipment Lines";
        ItemLedgerEntries: Page "Item Ledger Entries";
        KeepInStockQtyLt: Page "BET FN Keep In Stock Qty Lt";
        ValueEntries: Page "Value Entries";
        LineTypeErr: Label 'Line Type not implemented or there are no details.';
    begin
        case Rec."Line Type" of
            Rec."Line Type"::"Sales Order":
                begin
                    SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
                    SalesLine.SetRange(Type, SalesLine.Type::Item);
                    SalesLine.SetRange("No.", Rec."Item No.");
                    SalesLine.SetRange("BET FN Colour", Rec.Colour);
                    SalesLine.SetRange("BET FN Size Run", Rec."Size Run");
                    if Rec."Location Code" <> '' then
                        SalesLine.SetRange("Location Code", Rec."Location Code");
                    SalesLine.SetFilter("Outstanding Quantity", '>%1', 0);
                    if DateFilterSalesOrder <> '' then
                        SalesLine.SetFilter("Shipment Date", DateFilterSalesOrder);
                    SalesLines.SetTableView(SalesLine);
                    SalesLines.RunModal();
                end;
            Rec."Line Type"::"Purch. Order":
                begin
                    PurchaseLine.SetRange("Document Type", SalesLine."Document Type"::Order);
                    PurchaseLine.SetRange(Type, SalesLine.Type::Item);
                    PurchaseLine.SetRange("No.", Rec."Item No.");
                    PurchaseLine.SetRange("BET FN Colour", Rec.Colour);
                    PurchaseLine.SetRange("BET FN Size Run", Rec."Size Run");
                    if Rec."Location Code" <> '' then
                        PurchaseLine.SetRange("Location Code", Rec."Location Code");
                    PurchaseLine.SetFilter("Outstanding Quantity", '>%1', 0);
                    if DateFilterPurchaseOrder <> '' then
                        PurchaseLine.SetFilter("Expected Receipt Date", DateFilterPurchaseOrder);
                    PurchaseLines.SetTableView(PurchaseLine);
                    PurchaseLines.RunModal();
                end;
            Rec."Line Type"::"Keep in Stock Quantities":
                begin
                    BETFNKeepInStockQties.SetRange("Item No.", Rec."Item No.");
                    BETFNKeepInStockQties.SetRange("Colour", Rec.Colour);
                    BETFNKeepInStockQties.SetRange("Size Run", Rec."Size Run");
                    if Rec."Location Code" <> '' then
                        BETFNKeepInStockQties.SetRange("Location Code", Rec."Location Code");
                    KeepInStockQtyLt.SetTableView(BETFNKeepInStockQties);
                    KeepInStockQtyLt.RunModal();
                end;
            Rec."Line Type"::Inventory:
                begin
                    ItemLedgerEntry.SetRange("Item No.", Rec."Item No.");
                    ItemLedgerEntry.SetRange("BET FN Colour", Rec.Colour);
                    ItemLedgerEntry.SetRange("BET FN Size Run", Rec."Size Run");
                    if Rec."Location Code" <> '' then
                        ItemLedgerEntry.SetRange("Location Code", Rec."Location Code");
                    if DateFilterInventory <> 0D then
                        ItemLedgerEntry.SetFilter("Posting Date", '..%1', DateFilterInventory);
                    ItemLedgerEntries.SetTableView(ItemLedgerEntry);
                    ItemLedgerEntries.RunModal();
                end;
            Rec."Line Type"::Sale:
                begin
                    ValueEntry.SetRange("Item No.", Rec."Item No.");
                    ValueEntry.SetRange("BET FN Colour", Rec.Colour);
                    ValueEntry.SetRange("BET FN Size Run", Rec."Size Run");
                    if Rec."Location Code" <> '' then
                        ValueEntry.SetRange("Location Code", Rec."Location Code");
                    ValueEntry.SetRange("Item Ledger Entry Type", ValueEntry."Item Ledger Entry Type"::Sale);
                    if DateFilterSales <> '' then
                        ValueEntry.SetFilter("Posting Date", DateFilterSales);
                    ValueEntries.SetTableView(ValueEntry);
                    ValueEntries.RunModal();
                end;
            Rec."Line Type"::Purchase:
                begin
                    ValueEntry.SetRange("Item No.", Rec."Item No.");
                    ValueEntry.SetRange("BET FN Colour", Rec.Colour);
                    ValueEntry.SetRange("BET FN Size Run", Rec."Size Run");
                    if Rec."Location Code" <> '' then
                        ValueEntry.SetRange("Location Code", Rec."Location Code");
                    ValueEntry.SetRange("Item Ledger Entry Type", ValueEntry."Item Ledger Entry Type"::Purchase);
                    if DateFilterPurchase <> '' then
                        ValueEntry.SetFilter("Posting Date", DateFilterPurchase);
                    ValueEntries.SetTableView(ValueEntry);
                    ValueEntries.RunModal();
                end;
            Rec."Line Type"::"Whs.Shipment":
                begin
                    WarehouseShipmentLine.SetRange("Item No.", Rec."Item No.");
                    WarehouseShipmentLine.SetRange("BET FN Colour", Rec.Colour);
                    WarehouseShipmentLine.SetRange("BET FN Size Run", Rec."Size Run");
                    if Rec."Location Code" <> '' then
                        WarehouseShipmentLine.SetRange("Location Code", Rec."Location Code");
                    if DateFilterWarehouseShipment <> '' then
                        WarehouseShipmentLine.SetFilter("Shipment Date", DateFilterWarehouseShipment);
                    WhseShipmentLines.SetTableView(WarehouseShipmentLine);
                    WhseShipmentLines.RunModal();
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

    internal procedure SetGlobalFilterRec(DateFilterInventory_P: Date; DateFilterSales_P: Text; DateFilterPurchase_P: Text; DateFilterSalesOrder_P: Text; DateFilterWarehouseShipment_P: Text; DateFilterPurchaseOrder_P: Text)
    begin
        DateFilterInventory := DateFilterInventory_P;
        DateFilterSales := DateFilterSales_P;
        DateFilterPurchase := DateFilterPurchase_P;
        DateFilterSalesOrder := DateFilterSalesOrder_P;
        DateFilterWarehouseShipment := DateFilterWarehouseShipment_P;
        DateFilterPurchaseOrder := DateFilterPurchaseOrder_P;
    end;

    var
        DateFilterInventory: Date;
        DateFilterSales: Text;
        DateFilterPurchase: Text;
        DateFilterSalesOrder: Text;
        DateFilterWarehouseShipment: Text;
        DateFilterPurchaseOrder: Text;

    internal procedure SetVisibility(ItemNoVisible_P: Boolean; ItemNo2Visible_P: Boolean; ItemDescriptionVisible_P: Boolean; LocationNameVisible_P: Boolean)
    begin
        ItemNoVisible := ItemNoVisible_P;
        ItemNo2Visible := ItemNo2Visible_P;
        ItemDescriptionVisible := ItemDescriptionVisible_P;
        LocationNameVisible := LocationNameVisible_P;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCallInventoryMatrixCreation(var BETFNInventoryMatrixFilter: Record "BET FN Inventory Matrix"; var BETFNInventoryMatrix: Record "BET FN Inventory Matrix" temporary; ShowInventory: Boolean; ShowSale: Boolean; ShowPurchase: Boolean; ShowSalesOrder: Boolean; ShowPurchaseOrder: Boolean; ShowKeepInStockQty: Boolean; ShowWhsShipment: Boolean)
    begin
    end;
}

