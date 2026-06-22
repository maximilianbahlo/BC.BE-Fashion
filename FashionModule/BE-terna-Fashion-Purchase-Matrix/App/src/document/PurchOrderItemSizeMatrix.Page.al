namespace BeTerna.Fashion.Purchase.OrderMatrix.Document;

using BeTerna.Fashion.Inventory.Lot.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Implementation;
using BeTerna.Fashion.Purchase.OrderMatrix.Utility;
using BeTerna.Fashion.Purchase.OrderMatrix.Interface.DistributeByWeightStep;
using BeTerna.Fashion.Purchase.OrderMatrix.Setup;
using Microsoft.Foundation.Enums;
using Microsoft.Inventory.Item;
using System.Diagnostics;
using System.Security.User;

page 5618867 "Purch Order Item Size Matrix"
{
    ApplicationArea = All;
    Caption = 'Matrix';
    PageType = ListPart;
    SourceTable = "Purch Matrix Line";
    SourceTableTemporary = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    UsageCategory = None;
    Extensible = true;
    Permissions =
        tabledata "BET FN Size Runs Assigned" = R,
        tabledata "Default Lot Header" = R,
        tabledata "Purch Matrix Line" = R,
        tabledata "User Setup" = R;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                FreezeColumn = Total;
                ShowAsTree = true;
                TreeInitialState = ExpandAll;
                IndentationColumn = Rec.Indentation;
                IndentationControls = "Line Type";

                field("Line Type"; Rec."Line Type")
                {
                    Editable = false;
                    StyleExpr = this.StyleCellDataGeneralInformation;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Editable = false;
                    StyleExpr = this.StyleCellDataGeneralInformation;
                }
                field("Location Name"; Rec."Location Name")
                {
                    StyleExpr = this.StyleCellDataGeneralInformation;
                }
                field("Direct Shipment"; Rec."Direct Shipment")
                {
                    Editable = Rec."Line Type" = Rec."Line Type"::Location;

                    trigger OnValidate()
                    begin
                        if Rec."Direct Shipment" <> xRec."Direct Shipment" then
                            this.ChangeMatrixLineData(Rec);
                    end;
                }
                field("Location Ranking"; Rec."Location Ranking")
                {
                    Editable = (Rec."Line Type" = Rec."Line Type"::Location) and this.LocationRankingVisible;
                    Visible = this.LocationRankingVisible;

                    trigger OnValidate()
                    begin
                        if Rec."Location Ranking" <> xRec."Location Ranking" then begin
                            this.PurchaseOrderMatrixMgt.ClearDistributionDataForItemColours(this.TempPurchMatrixHeader, Rec."Size Run", Rec.Colour, this.TempPurchaseOrderMatrixEntry);

                            this.ChangeMatrixLineData(Rec);
                            CurrPage.Update(false);
                        end;
                    end;

                }
                field(Colour; Rec.Colour)
                {
                    Editable = false;
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    Editable = false;
                    Visible = SizeRunVisible;
                    StyleExpr = this.StyleCellDataGeneralInformation;
                    HideValue = this.HideGeneralInformation;
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    Editable = false;
                    StyleExpr = this.StyleCellDataGeneralInformation;
                    HideValue = this.HideGeneralInformation;
                }
                field("Default Lot No."; Rec."Default Lot No.")
                {
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData1;
                    StyleExpr = this.StyleCellDataGeneralInformation;
                    Lookup = true;

                    trigger OnValidate()
                    var
                        POMErrorHelper: Codeunit "POM Error Helper";
                    begin
                        if not this.TempPurchMatrixHeader.Find('=') then
                            POMErrorHelper.ThrowPurchMatrixHeaderNotLoadedError();

                        if this.PurchOrderMatrixItemSize.ValidateDefaultLotCode(this.TempPurchMatrixHeader, Rec, this.TempItemVariant, xRec."Default Lot No.") then begin
                            this.PurchOrderMatrixItemSize.ValidateDefaultLotQuantity(this.TempPurchMatrixHeader, Rec, this.TempItemVariant, this.TempPurchaseOrderMatrixEntry);
                            this.PurchaseOrderMatrixMgt.ClearDistributionDataForItemColours(this.TempPurchMatrixHeader, Rec."Size Run", Rec.Colour, this.TempPurchaseOrderMatrixEntry);
                            this.ChangeMatrixLineData(Rec);
                            //CurrPage.Update();
                        end;
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        DefaultLotHeader: Record "Default Lot Header";
                        POMErrorHelper: Codeunit "POM Error Helper";
                        DefaultLotList: Page "Default Lot List";
                    begin
                        if not this.TempPurchMatrixHeader.Find('=') then
                            POMErrorHelper.ThrowPurchMatrixHeaderNotLoadedError();

                        DefaultLotHeader.Reset();
                        this.PurchOrderMatrixItemSize.GetDefaultLotFactBoxFilter(this.TempPurchMatrixHeader, Rec, this.TempItemVariant, DefaultLotHeader);

                        if Text <> '' then begin
                            DefaultLotHeader.SetRange("No.", Text);

                            if DefaultLotHeader.FindFirst() then; // Check if the default lot from the cell value is valid, if not, then do not show the lookup page and just return false.

                            DefaultLotHeader.SetRange("No.");
                        end;

                        Clear(DefaultLotList);
                        DefaultLotList.LookupMode := true;
                        DefaultLotList.SetTableView(DefaultLotHeader);

                        if DefaultLotList.RunModal() <> Action::LookupOK then
                            exit(false);

                        DefaultLotList.GetRecord(DefaultLotHeader);
                        Text := DefaultLotHeader."No.";

                        exit(true);
                    end;
                }

                field("Lot Quantity"; Rec."Lot Quantity")
                {
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData1;
                    StyleExpr = this.StyleCellDataGeneralInformation;

                    trigger OnValidate()
                    var
                        POMErrorHelper: Codeunit "POM Error Helper";
                    begin
                        if Rec."Lot Quantity" = xRec."Lot Quantity" then
                            exit;

                        if not this.TempPurchMatrixHeader.Find('=') then
                            POMErrorHelper.ThrowPurchMatrixHeaderNotLoadedError();

                        this.PurchOrderMatrixItemSize.ValidateDefaultLotQuantity(this.TempPurchMatrixHeader, Rec, this.TempItemVariant, this.TempPurchaseOrderMatrixEntry);
                        this.PurchaseOrderMatrixMgt.ClearDistributionDataForItemColours(this.TempPurchMatrixHeader, Rec."Size Run", Rec.Colour, this.TempPurchaseOrderMatrixEntry);
                        this.ChangeMatrixLineData(Rec);
                        //CurrPage.Update();
                    end;
                }

                field(Total; this.ValueSet[33])
                {
                    Caption = 'Total';
                    ToolTip = 'Specifies Total Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = false;
                    StyleExpr = this.StyleCellDataGeneralInformation;
                }
                field(ItemSize1; this.ValueSet[1])
                {
                    CaptionClass = GetCaptionClassValue(1);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData1;
                    StyleExpr = this.StyleCellData1;
                    Visible = this.VisibleCellData1;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(1);
                    end;
                }
                field(ItemSize2; this.ValueSet[2])
                {
                    CaptionClass = GetCaptionClassValue(2);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData2;
                    StyleExpr = this.StyleCellData2;
                    Visible = this.VisibleCellData2;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(2);
                    end;
                }
                field(ItemSize3; this.ValueSet[3])
                {
                    CaptionClass = GetCaptionClassValue(3);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData3;
                    StyleExpr = this.StyleCellData3;
                    Visible = this.VisibleCellData3;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(3);
                    end;
                }
                field(ItemSize4; this.ValueSet[4])
                {
                    CaptionClass = GetCaptionClassValue(4);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData4;
                    StyleExpr = this.StyleCellData4;
                    Visible = this.VisibleCellData4;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(4);
                    end;
                }
                field(ItemSize5; this.ValueSet[5])
                {
                    CaptionClass = GetCaptionClassValue(5);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData5;
                    StyleExpr = this.StyleCellData5;
                    Visible = this.VisibleCellData5;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(5);
                    end;
                }
                field(ItemSize6; this.ValueSet[6])
                {
                    CaptionClass = GetCaptionClassValue(6);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData6;
                    StyleExpr = this.StyleCellData6;
                    Visible = this.VisibleCellData6;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(6);
                    end;
                }
                field(ItemSize7; this.ValueSet[7])
                {
                    CaptionClass = GetCaptionClassValue(7);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData7;
                    StyleExpr = this.StyleCellData7;
                    Visible = this.VisibleCellData7;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(7);
                    end;
                }
                field(ItemSize8; this.ValueSet[8])
                {
                    CaptionClass = GetCaptionClassValue(8);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData8;
                    StyleExpr = this.StyleCellData8;
                    Visible = this.VisibleCellData8;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(8);
                    end;
                }
                field(ItemSize9; this.ValueSet[9])
                {
                    CaptionClass = GetCaptionClassValue(9);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData9;
                    StyleExpr = this.StyleCellData9;
                    Visible = this.VisibleCellData9;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(9);
                    end;
                }
                field(ItemSize10; this.ValueSet[10])
                {
                    CaptionClass = GetCaptionClassValue(10);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData10;
                    StyleExpr = this.StyleCellData10;
                    Visible = this.VisibleCellData10;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(10);
                    end;

                }
                field(ItemSize11; this.ValueSet[11])
                {
                    CaptionClass = GetCaptionClassValue(11);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData11;
                    StyleExpr = this.StyleCellData11;
                    Visible = this.VisibleCellData11;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(11);
                    end;
                }
                field(ItemSize12; this.ValueSet[12])
                {
                    CaptionClass = GetCaptionClassValue(12);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData12;
                    StyleExpr = this.StyleCellData12;
                    Visible = this.VisibleCellData12;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(12);
                    end;
                }
                field(ItemSize13; this.ValueSet[13])
                {
                    CaptionClass = GetCaptionClassValue(13);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData13;
                    StyleExpr = this.StyleCellData13;
                    Visible = this.VisibleCellData13;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(13);
                    end;
                }
                field(ItemSize14; this.ValueSet[14])
                {
                    CaptionClass = GetCaptionClassValue(14);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData14;
                    StyleExpr = this.StyleCellData14;
                    Visible = this.VisibleCellData14;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(14);
                    end;
                }
                field(ItemSize15; this.ValueSet[15])
                {
                    CaptionClass = GetCaptionClassValue(15);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData15;
                    StyleExpr = this.StyleCellData15;
                    Visible = this.VisibleCellData15;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(15);
                    end;
                }
                field(ItemSize16; this.ValueSet[16])
                {
                    CaptionClass = GetCaptionClassValue(16);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData16;
                    StyleExpr = this.StyleCellData16;
                    Visible = this.VisibleCellData16;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(16);
                    end;
                }
                field(ItemSize17; this.ValueSet[17])
                {
                    CaptionClass = GetCaptionClassValue(17);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData17;
                    StyleExpr = this.StyleCellData17;
                    Visible = this.VisibleCellData17;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(17);
                    end;
                }
                field(ItemSize18; this.ValueSet[18])
                {
                    CaptionClass = GetCaptionClassValue(18);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData18;
                    StyleExpr = this.StyleCellData18;
                    Visible = this.VisibleCellData18;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(18);
                    end;
                }
                field(ItemSize19; this.ValueSet[19])
                {
                    CaptionClass = GetCaptionClassValue(19);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData19;
                    StyleExpr = this.StyleCellData19;
                    Visible = this.VisibleCellData19;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(19);
                    end;
                }
                field(ItemSize20; this.ValueSet[20])
                {
                    CaptionClass = GetCaptionClassValue(20);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData20;
                    StyleExpr = this.StyleCellData20;
                    Visible = this.VisibleCellData20;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(20);
                    end;
                }
                field(ItemSize21; this.ValueSet[21])
                {
                    CaptionClass = GetCaptionClassValue(21);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData21;
                    StyleExpr = this.StyleCellData21;
                    Visible = this.VisibleCellData21;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(21);
                    end;
                }
                field(ItemSize22; this.ValueSet[22])
                {
                    CaptionClass = GetCaptionClassValue(22);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData22;
                    StyleExpr = this.StyleCellData22;
                    Visible = this.VisibleCellData22;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(22);
                    end;
                }
                field(ItemSize23; this.ValueSet[23])
                {
                    CaptionClass = GetCaptionClassValue(23);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData23;
                    StyleExpr = this.StyleCellData23;
                    Visible = this.VisibleCellData23;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(23);
                    end;
                }
                field(ItemSize24; this.ValueSet[24])
                {
                    CaptionClass = GetCaptionClassValue(24);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData24;
                    StyleExpr = this.StyleCellData24;
                    Visible = this.VisibleCellData24;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(24);
                    end;
                }
                field(ItemSize25; this.ValueSet[25])
                {
                    CaptionClass = GetCaptionClassValue(25);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData25;
                    StyleExpr = this.StyleCellData25;
                    Visible = this.VisibleCellData25;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(25);
                    end;
                }
                field(ItemSize26; this.ValueSet[26])
                {
                    CaptionClass = GetCaptionClassValue(26);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData26;
                    StyleExpr = this.StyleCellData26;
                    Visible = this.VisibleCellData26;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(26);
                    end;
                }
                field(ItemSize27; this.ValueSet[27])
                {
                    CaptionClass = GetCaptionClassValue(27);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData27;
                    StyleExpr = this.StyleCellData27;
                    Visible = this.VisibleCellData27;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(27);
                    end;
                }
                field(ItemSize28; this.ValueSet[28])
                {
                    CaptionClass = GetCaptionClassValue(28);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData28;
                    StyleExpr = this.StyleCellData28;
                    Visible = this.VisibleCellData28;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(28);
                    end;
                }
                field(ItemSize29; this.ValueSet[29])
                {
                    CaptionClass = GetCaptionClassValue(29);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData29;
                    StyleExpr = this.StyleCellData29;
                    Visible = this.VisibleCellData29;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(29);
                    end;
                }
                field(ItemSize30; this.ValueSet[30])
                {
                    CaptionClass = GetCaptionClassValue(30);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData30;
                    StyleExpr = this.StyleCellData30;
                    Visible = this.VisibleCellData30;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(30);
                    end;
                }
                field(ItemSize31; this.ValueSet[31])
                {
                    CaptionClass = GetCaptionClassValue(31);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData31;
                    StyleExpr = this.StyleCellData31;
                    Visible = this.VisibleCellData31;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(31);
                    end;
                }
                field(ItemSize32; this.ValueSet[32])
                {
                    CaptionClass = GetCaptionClassValue(32);
                    ToolTip = 'Specifies the Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    Editable = this.EditableCellData32;
                    StyleExpr = this.StyleCellData32;
                    Visible = this.VisibleCellData32;
                    trigger OnValidate()
                    begin
                        this.SaveValueFromMatrix(32);
                    end;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Previous Set")
            {
                Caption = 'Previous Set';
                Image = PreviousSet;
                ToolTip = 'Go to the previous set of data.';
                Enabled = (this.CurrStartIndex > 1);

                trigger OnAction()
                begin
                    this.GenerateSizeCaptionsForSizeRun("Matrix Page Step Type"::Previous);
                end;
            }
            action("Previous Column")
            {
                Caption = 'Previous Column';
                Image = PreviousRecord;
                ToolTip = 'Go to the previous column of data.';
                Enabled = (this.CurrStartIndex > 1);

                trigger OnAction()
                begin
                    this.GenerateSizeCaptionsForSizeRun("Matrix Page Step Type"::PreviousColumn);
                end;
            }
            action("Next Column")
            {
                Caption = 'Next Column';
                Image = NextRecord;
                ToolTip = 'Go to the next column of data.';
                Enabled = (this.CurrEndIndex < this.MaxSizeSequence);

                trigger OnAction()
                begin
                    this.GenerateSizeCaptionsForSizeRun("Matrix Page Step Type"::NextColumn);
                end;
            }
            action("Next Set")
            {
                Caption = 'Next Set';
                Image = NextSet;
                ToolTip = 'Go to the next set of data.';
                Enabled = (this.CurrEndIndex < this.MaxSizeSequence);

                trigger OnAction()
                begin
                    this.GenerateSizeCaptionsForSizeRun("Matrix Page Step Type"::Next);
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        this.GetItemSizeCodes(Rec);
    end;

    trigger OnAfterGetRecord()
    begin
        this.SetStyle(Rec);
        this.SetEditable(Rec);
        this.SetVisible();
        this.SetHideValue(Rec);
        this.GetItemSizeCodes(Rec);

        this.PurchOrderMatrixItemSize.CalculatePurchaseOrderMatrixValues(this.TempPurchMatrixHeader, Rec, this.ItemVariantCodes, this.TempPurchaseOrderMatrixEntry, this.ValueSet, this.TempItemVariant);
    end;

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
        POMErrorHelper: Codeunit "POM Error Helper";
        InvalidMaxColumnCountErr: Label 'The maximum matrix column count in User Setup must be between %1 and %2.', Comment = '%1 minimun, %2 maximum';
    begin
        if not UserSetup.Get(UserId()) then
            POMErrorHelper.ThrowUserSetupNotFoundError(CopyStr(UserId(), 1, 50));
        UserSetup.BETFNTestSetupField(UserSetup.FieldNo("BET FN Max. Mtx. Column Count"));

        if (UserSetup."BET FN Max. Mtx. Column Count" < 1) or (UserSetup."BET FN Max. Mtx. Column Count" > 32) then
            Error(InvalidMaxColumnCountErr, 1, 32);

        this.MaxColumnCount := UserSetup."BET FN Max. Mtx. Column Count";
        this.MaxSizeSequence := this.GetMaxSequenceSize(this.TempPurchMatrixHeader."Matrix Recording Type", this.TempPurchMatrixHeader."Item No.", this.TempPurchMatrixHeader.Colour);

        this.CalcNoOfShownSizes();

        this.CurrStartIndex := 1;
        this.CurrEndIndex := this.MaxColumnCount;
    end;


    internal procedure SetPurchMatrixHeaderTable(var PurchMatrixHeader: Record "Purch Matrix Header" temporary)
    var
        ColourChanged: Boolean;
    begin
        ColourChanged := (this.TempPurchMatrixHeader.Colour <> PurchMatrixHeader.Colour) and (this.TempPurchMatrixHeader.Colour <> '') and (PurchMatrixHeader.Colour <> '');
        this.TempPurchMatrixHeader.Copy(PurchMatrixHeader, true);

        if not ColourChanged then
            exit;

        // reset shift
        this.CurrStartIndex := 1;
        this.MaxSizeSequence := this.GetMaxSequenceSize(this.TempPurchMatrixHeader."Matrix Recording Type", this.TempPurchMatrixHeader."Item No.", this.TempPurchMatrixHeader.Colour);

        this.CalcNoOfShownSizes();

        this.CurrEndIndex := this.MaxColumnCount;

        CurrPage.Update(false);
    end;

    internal procedure SetChangeLog(var ChangeLogEntry: Record "Change Log Entry")
    begin
        ChangeLogEntry.Reset();
        TempChangeLogEntry.Copy(ChangeLogEntry, true);
    end;

    local procedure GetItemSizeCodes(PurchMatrixLine: Record "Purch Matrix Line")
    var
        Idx: Integer;
        MinimumSizeSequence: Integer;
        MaximumSizeSequence: Integer;
    begin
        Clear(this.ItemSizeCodes);
        Clear(this.ItemVariantCodes);

        this.PurchOrderMatrixItemSize.GetMinMaxSizeSequence(this.TempPurchMatrixHeader, Rec, this.TempItemVariant, this.CurrStartIndex, this.CurrEndIndex, MinimumSizeSequence, MaximumSizeSequence);

        this.TempItemVariant.Reset();
        this.TempItemVariant.SetRange("Item No.", PurchMatrixLine."Item No.");
        this.TempItemVariant.SetRange("BET FN Colour", PurchMatrixLine.Colour);
        this.TempItemVariant.SetRange("BET FN Sequence Size", MinimumSizeSequence, MaximumSizeSequence);

        if this.TempPurchMatrixHeader."Matrix Recording Type" = TempPurchMatrixHeader."Matrix Recording Type"::"Size Run Horizontal" then
            this.TempItemVariant.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Sequence Size")
        else begin
            Rec.TestField("Size Run");
            this.TempItemVariant.SetRange("BET FN Size Run", Rec."Size Run");
            this.TempItemVariant.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
        end;

        if not this.TempItemVariant.Find('-') then
            exit;

        Idx := 0;

        repeat
            Idx += 1;
            this.ItemSizeCodes[Idx] := this.TempItemVariant."BET FN Size";
            this.ItemVariantCodes[Idx] := this.TempItemVariant.Code;
        until (this.TempItemVariant.Next() = 0) or (Idx = ArrayLen(this.ItemSizeCodes));
    end;

    local procedure GetCaptionClassValue(Column: Integer): Text
    begin
        if this.ItemSizeCodes[Column] = '' then
            exit(' ')
        else
            exit(this.ItemSizeCodes[Column]);
    end;

    local procedure SaveValueFromMatrix(Idx: Integer)
    var
        POMErrorHelper: Codeunit "POM Error Helper";
    begin
        if not this.TempPurchMatrixHeader.Find('=') then
            POMErrorHelper.ThrowPurchMatrixHeaderNotLoadedError();

        if (Rec."Line Type" = Rec."Line Type"::"Quantity (Total)") and (this.TempPurchMatrixHeader."Distribution Direction" = this.TempPurchMatrixHeader."Distribution Direction"::"Top Down") then
            this.PurchaseOrderMatrixMgt.ClearDistributionDataForItemColours(this.TempPurchMatrixHeader, Rec."Size Run", Rec.Colour, this.TempPurchaseOrderMatrixEntry);

        this.PurchOrderMatrixItemSize.SaveValueFromMatrix(this.TempPurchMatrixHeader, Rec, this.ItemVariantCodes[Idx], this.ValueSet[Idx], this.TempPurchaseOrderMatrixEntry, true);
        PurchaseOrderMatrixMgt.WriteChangelog(TempChangeLogEntry);
        CurrPage.Update(false);
    end;

    local procedure ChangeMatrixLineData(var PurchMatrixLine: Record "Purch Matrix Line")
    begin
        this.PurchOrderMatrixItemSize.UpdatePurchMatrixEntries(PurchMatrixLine, this.TempPurchaseOrderMatrixEntry);
        this.PurchaseOrderMatrixMgt.WriteChangelog(this.TempChangeLogEntry);
    end;

    local procedure SetEditable(PurchMatrixLine: Record "Purch Matrix Line")
    var
        Idx: Integer;
        EditableCellData: array[32] of Boolean;
    begin
        for Idx := 1 to 32 do
            if this.TempPurchMatrixHeader."Distribution Direction" = this.TempPurchMatrixHeader."Distribution Direction"::"Top Down" then
                EditableCellData[Idx] := (PurchMatrixLine."Line Type" = PurchMatrixLine."Line Type"::"Quantity (Total)") and (this.ItemSizeCodes[Idx] <> '') and (Idx <= this.NoOfShownSizes)
            else
                EditableCellData[Idx] := (PurchMatrixLine."Line Type" = PurchMatrixLine."Line Type"::Location) and (this.ItemSizeCodes[Idx] <> '') and (Idx <= this.NoOfShownSizes);

        this.EditableCellData1 := EditableCellData[1];
        this.EditableCellData2 := EditableCellData[2];
        this.EditableCellData3 := EditableCellData[3];
        this.EditableCellData4 := EditableCellData[4];
        this.EditableCellData5 := EditableCellData[5];
        this.EditableCellData6 := EditableCellData[6];
        this.EditableCellData7 := EditableCellData[7];
        this.EditableCellData8 := EditableCellData[8];
        this.EditableCellData9 := EditableCellData[9];
        this.EditableCellData10 := EditableCellData[10];
        this.EditableCellData11 := EditableCellData[11];
        this.EditableCellData12 := EditableCellData[12];
        this.EditableCellData13 := EditableCellData[13];
        this.EditableCellData14 := EditableCellData[14];
        this.EditableCellData15 := EditableCellData[15];
        this.EditableCellData16 := EditableCellData[16];
        this.EditableCellData17 := EditableCellData[17];
        this.EditableCellData18 := EditableCellData[18];
        this.EditableCellData19 := EditableCellData[19];
        this.EditableCellData20 := EditableCellData[20];
        this.EditableCellData21 := EditableCellData[21];
        this.EditableCellData22 := EditableCellData[22];
        this.EditableCellData23 := EditableCellData[23];
        this.EditableCellData24 := EditableCellData[24];
        this.EditableCellData25 := EditableCellData[25];
        this.EditableCellData26 := EditableCellData[26];
        this.EditableCellData27 := EditableCellData[27];
        this.EditableCellData28 := EditableCellData[28];
        this.EditableCellData29 := EditableCellData[29];
        this.EditableCellData30 := EditableCellData[30];
        this.EditableCellData31 := EditableCellData[31];
        this.EditableCellData32 := EditableCellData[32];
    end;

    local procedure SetVisible()
    var
        Idx: Integer;
        VisibleCellData: array[32] of Boolean;
    begin
        for Idx := 1 to 32 do
            VisibleCellData[Idx] := Idx <= this.NoOfShownSizes;

        this.VisibleCellData1 := VisibleCellData[1];
        this.VisibleCellData2 := VisibleCellData[2];
        this.VisibleCellData3 := VisibleCellData[3];
        this.VisibleCellData4 := VisibleCellData[4];
        this.VisibleCellData5 := VisibleCellData[5];
        this.VisibleCellData6 := VisibleCellData[6];
        this.VisibleCellData7 := VisibleCellData[7];
        this.VisibleCellData8 := VisibleCellData[8];
        this.VisibleCellData9 := VisibleCellData[9];
        this.VisibleCellData10 := VisibleCellData[10];
        this.VisibleCellData11 := VisibleCellData[11];
        this.VisibleCellData12 := VisibleCellData[12];
        this.VisibleCellData13 := VisibleCellData[13];
        this.VisibleCellData14 := VisibleCellData[14];
        this.VisibleCellData15 := VisibleCellData[15];
        this.VisibleCellData16 := VisibleCellData[16];
        this.VisibleCellData17 := VisibleCellData[17];
        this.VisibleCellData18 := VisibleCellData[18];
        this.VisibleCellData19 := VisibleCellData[19];
        this.VisibleCellData20 := VisibleCellData[20];
        this.VisibleCellData21 := VisibleCellData[21];
        this.VisibleCellData22 := VisibleCellData[22];
        this.VisibleCellData23 := VisibleCellData[23];
        this.VisibleCellData24 := VisibleCellData[24];
        this.VisibleCellData25 := VisibleCellData[25];
        this.VisibleCellData26 := VisibleCellData[26];
        this.VisibleCellData27 := VisibleCellData[27];
        this.VisibleCellData28 := VisibleCellData[28];
        this.VisibleCellData29 := VisibleCellData[29];
        this.VisibleCellData30 := VisibleCellData[30];
        this.VisibleCellData31 := VisibleCellData[31];
        this.VisibleCellData32 := VisibleCellData[32];

        this.LocationRankingVisible := this.TempPurchMatrixHeader."Distribution Direction" = this.TempPurchMatrixHeader."Distribution Direction"::"Top Down";
        this.SizeRunVisible := this.TempPurchMatrixHeader."Matrix Recording Type" = this.TempPurchMatrixHeader."Matrix Recording Type"::"Size Run Vertical";
    end;

    local procedure SetStyle(PurchMatrixLine: Record "Purch Matrix Line")
    begin
        this.StyleCellData := this.StyleCellData::None;

        case PurchMatrixLine."Line Type" of
            PurchMatrixLine."Line Type"::"Quantity (Total)":
                this.StyleCellData := this.StyleCellData::Strong;

            PurchMatrixLine."Line Type"::"Distribution Hold", PurchMatrixLine."Line Type"::"Quantity to Distribute":
                this.StyleCellData := this.StyleCellData::StandardAccent;

            PurchMatrixLine."Line Type"::"Distribution Remainder":
                this.StyleCellData := this.StyleCellData::StrongAccent;
        end;

        this.StyleCellData1 := Format(this.StyleCellData);
        this.StyleCellData2 := Format(this.StyleCellData);
        this.StyleCellData3 := Format(this.StyleCellData);
        this.StyleCellData4 := Format(this.StyleCellData);
        this.StyleCellData5 := Format(this.StyleCellData);
        this.StyleCellData6 := Format(this.StyleCellData);
        this.StyleCellData7 := Format(this.StyleCellData);
        this.StyleCellData8 := Format(this.StyleCellData);
        this.StyleCellData9 := Format(this.StyleCellData);
        this.StyleCellData10 := Format(this.StyleCellData);
        this.StyleCellData11 := Format(this.StyleCellData);
        this.StyleCellData12 := Format(this.StyleCellData);
        this.StyleCellData13 := Format(this.StyleCellData);
        this.StyleCellData14 := Format(this.StyleCellData);
        this.StyleCellData15 := Format(this.StyleCellData);
        this.StyleCellData16 := Format(this.StyleCellData);
        this.StyleCellData17 := Format(this.StyleCellData);
        this.StyleCellData18 := Format(this.StyleCellData);
        this.StyleCellData19 := Format(this.StyleCellData);
        this.StyleCellData20 := Format(this.StyleCellData);
        this.StyleCellData21 := Format(this.StyleCellData);
        this.StyleCellData22 := Format(this.StyleCellData);
        this.StyleCellData23 := Format(this.StyleCellData);
        this.StyleCellData24 := Format(this.StyleCellData);
        this.StyleCellData25 := Format(this.StyleCellData);
        this.StyleCellData26 := Format(this.StyleCellData);
        this.StyleCellData27 := Format(this.StyleCellData);
        this.StyleCellData28 := Format(this.StyleCellData);
        this.StyleCellData29 := Format(this.StyleCellData);
        this.StyleCellData30 := Format(this.StyleCellData);
        this.StyleCellData31 := Format(this.StyleCellData);
        this.StyleCellData32 := Format(this.StyleCellData);
        this.StyleCellData33 := Format(this.StyleCellData);
        this.StyleCellDataGeneralInformation := Format(this.StyleCellData);
    end;

    local procedure SetHideValue(PurchMatrixLine: Record "Purch Matrix Line")
    begin
        this.HideGeneralInformation := PurchMatrixLine."Line Type" <> PurchMatrixLine."Line Type"::"Quantity (Total)";
    end;

    internal procedure Distribute(DistributeByWeightStep: Enum "Distribute By Weight Step")
    var
        POMErrorHelper: Codeunit "POM Error Helper";
    begin
        if not this.TempPurchMatrixHeader.Find('=') then
            POMErrorHelper.ThrowPurchMatrixHeaderNotLoadedError();
        Clear(PurchaseOrderMatrixMgt);
        PurchaseOrderMatrixMgt.Distribute(this.TempPurchMatrixHeader, Rec, this.TempItemVariant, this.TempPurchaseOrderMatrixEntry, DistributeByWeightStep);
        CurrPage.Update(false);
    end;

    internal procedure CopyLocationToLocations()
    var
        PurchaseOrderMatrixItemSize: Codeunit "Purch Order Matrix Item Size";
        POMErrorHelper: Codeunit "POM Error Helper";
    begin
        if not this.TempPurchMatrixHeader.Find('=') then
            POMErrorHelper.ThrowPurchMatrixHeaderNotLoadedError();

        PurchaseOrderMatrixItemSize.SelectLocationsAndStartCopy(this.TempPurchMatrixHeader, Rec, this.TempItemVariant, this.TempPurchaseOrderMatrixEntry);
    end;

    internal procedure CopyColourToColours()
    var
        PurchaseOrderMatrixItemSize: Codeunit "Purch Order Matrix Item Size";
        POMErrorHelper: Codeunit "POM Error Helper";
    begin
        if not this.TempPurchMatrixHeader.Find('=') then
            POMErrorHelper.ThrowPurchMatrixHeaderNotLoadedError();

        PurchaseOrderMatrixItemSize.SelectColoursAssignedAndStartCopy(this.TempPurchMatrixHeader, Rec, this.TempItemVariant, this.TempPurchaseOrderMatrixEntry);
    end;

    local procedure GenerateSizeCaptionsForSizeRun(StepType: Enum "Matrix Page Step Type")
    var
        PurchSizeMatrixShiftMgt: Codeunit "Purch Order Matrix Shift Mgt";
    begin
        if PurchSizeMatrixShiftMgt.GenerateSizeCaptionsForSizeRun(StepType, this.MaxColumnCount, this.CurrStartIndex, this.CurrEndIndex, this.MaxSizeSequence) then
            CurrPage.Update(false);
    end;

    local procedure GetMaxSequenceSize(MatrixRecordingType: Enum "Matrix Recording Type"; ItemNo: Code[20]; ColourCode: Code[35]): Integer
    var
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        POMErrorHelper: Codeunit "POM Error Helper";
        SizeRunCount: Integer;
        MaxSizeCount: Integer;
    begin
        if MatrixRecordingType = MatrixRecordingType::"Size Run Horizontal" then begin
            // it is over all sizes runs
            this.TempItemVariant.Reset();
            this.TempItemVariant.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Sequence Size");
            this.TempItemVariant.SetRange("Item No.", ItemNo);
            this.TempItemVariant.SetRange("BET FN Colour", ColourCode);
            if not this.TempItemVariant.FindLast() then
                POMErrorHelper.ThrowItemVariantNotFoundError(ItemNo, ColourCode);

            exit(TempItemVariant."BET FN Sequence Size");
        end
        else begin
            // get the maximum out of all size runs            
            BETFNSizeRunsAssigned.Reset();
            BETFNSizeRunsAssigned.SetRange("Item No.", ItemNo);
            BETFNSizeRunsAssigned.SetLoadFields("Size Run");
            BETFNSizeRunsAssigned.FindSet(false);   // must exist

            MaxSizeCount := 0;

            repeat
                this.TempItemVariant.Reset();
                this.TempItemVariant.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
                this.TempItemVariant.SetRange("Item No.", ItemNo);
                this.TempItemVariant.SetRange("BET FN Colour", ColourCode);
                this.TempItemVariant.SetRange("BET FN Size Run", BETFNSizeRunsAssigned."Size Run");

                SizeRunCount := this.TempItemVariant.Count();

                if SizeRunCount > MaxSizeCount then
                    MaxSizeCount := SizeRunCount;
            until BETFNSizeRunsAssigned.Next() = 0;

            exit(MaxSizeCount);
        end;
    end;

    local procedure CalcNoOfShownSizes()
    begin
        this.NoOfShownSizes := this.MaxColumnCount;

        if this.NoOfShownSizes > this.MaxSizeSequence then
            this.NoOfShownSizes := this.MaxSizeSequence;
    end;

    internal procedure ShareTables(var TempPurchMatrixHeader2: Record "Purch Matrix Header" temporary; var TempPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempPurchaseOrderMatrixEntry2: Record "Purchase Order Matrix Entry" temporary; var TempItemVariant2: Record "Item Variant" temporary; var TempChangeLogEntry2: Record "Change Log Entry" temporary)
    begin
        this.SetPurchMatrixHeaderTable(TempPurchMatrixHeader2);

        TempPurchMatrixLine.Reset();
        Rec.Copy(TempPurchMatrixLine, true);

        TempPurchaseOrderMatrixEntry2.Reset();
        this.TempPurchaseOrderMatrixEntry.Copy(TempPurchaseOrderMatrixEntry2, true);

        TempItemVariant2.Reset();
        this.TempItemVariant.Copy(TempItemVariant2, true);

        TempChangeLogEntry2.Reset();
        this.TempChangeLogEntry.Copy(TempChangeLogEntry2, true);

        this.MaxSizeSequence := this.GetMaxSequenceSize(this.TempPurchMatrixHeader."Matrix Recording Type", this.TempPurchMatrixHeader."Item No.", this.TempPurchMatrixHeader.Colour);
    end;

    protected var
        TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary;
        TempPurchMatrixHeader: Record "Purch Matrix Header" temporary;
        //TempPurchaseOrderMatrixParam: Record "Purchase Order Matrix Param" temporary;
        TempItemVariant: Record "Item Variant" temporary;
        TempChangeLogEntry: Record "Change Log Entry" temporary;
        PurchaseOrderMatrixMgt: Codeunit "Purchase Order Matrix Mgt";
        PurchOrderMatrixItemSize: Codeunit "Purch Order Matrix Item Size";
        EditableCellData1: Boolean;
        EditableCellData2: Boolean;
        EditableCellData3: Boolean;
        EditableCellData4: Boolean;
        EditableCellData5: Boolean;
        EditableCellData6: Boolean;
        EditableCellData7: Boolean;
        EditableCellData8: Boolean;
        EditableCellData9: Boolean;
        EditableCellData10: Boolean;
        EditableCellData11: Boolean;
        EditableCellData12: Boolean;
        EditableCellData13: Boolean;
        EditableCellData14: Boolean;
        EditableCellData15: Boolean;
        EditableCellData16: Boolean;
        EditableCellData17: Boolean;
        EditableCellData18: Boolean;
        EditableCellData19: Boolean;
        EditableCellData20: Boolean;
        EditableCellData21: Boolean;
        EditableCellData22: Boolean;
        EditableCellData23: Boolean;
        EditableCellData24: Boolean;
        EditableCellData25: Boolean;
        EditableCellData26: Boolean;
        EditableCellData27: Boolean;
        EditableCellData28: Boolean;
        EditableCellData29: Boolean;
        EditableCellData30: Boolean;
        EditableCellData31: Boolean;
        EditableCellData32: Boolean;
        ItemSizeCodes: array[32] of Code[20];
        ItemVariantCodes: array[32] of Code[10];
        ValueSet: array[33] of Decimal;
        StyleCellData: PageStyle;
        StyleCellData1: Text;
        StyleCellData2: Text;
        StyleCellData3: Text;
        StyleCellData4: Text;
        StyleCellData5: Text;
        StyleCellData6: Text;
        StyleCellData7: Text;
        StyleCellData8: Text;
        StyleCellData9: Text;
        StyleCellData10: Text;
        StyleCellData11: Text;
        StyleCellData12: Text;
        StyleCellData13: Text;
        StyleCellData14: Text;
        StyleCellData15: Text;
        StyleCellData16: Text;
        StyleCellData17: Text;
        StyleCellData18: Text;
        StyleCellData19: Text;
        StyleCellData20: Text;
        StyleCellData21: Text;
        StyleCellData22: Text;
        StyleCellData23: Text;
        StyleCellData24: Text;
        StyleCellData25: Text;
        StyleCellData26: Text;
        StyleCellData27: Text;
        StyleCellData28: Text;
        StyleCellData29: Text;
        StyleCellData30: Text;
        StyleCellData31: Text;
        StyleCellData32: Text;
        StyleCellData33: Text;
        StyleCellDataGeneralInformation: Text;
        HideGeneralInformation: Boolean;
        VisibleCellData1: Boolean;
        VisibleCellData2: Boolean;
        VisibleCellData3: Boolean;
        VisibleCellData4: Boolean;
        VisibleCellData5: Boolean;
        VisibleCellData6: Boolean;
        VisibleCellData7: Boolean;
        VisibleCellData8: Boolean;
        VisibleCellData9: Boolean;
        VisibleCellData10: Boolean;
        VisibleCellData11: Boolean;
        VisibleCellData12: Boolean;
        VisibleCellData13: Boolean;
        VisibleCellData14: Boolean;
        VisibleCellData15: Boolean;
        VisibleCellData16: Boolean;
        VisibleCellData17: Boolean;
        VisibleCellData18: Boolean;
        VisibleCellData19: Boolean;
        VisibleCellData20: Boolean;
        VisibleCellData21: Boolean;
        VisibleCellData22: Boolean;
        VisibleCellData23: Boolean;
        VisibleCellData24: Boolean;
        VisibleCellData25: Boolean;
        VisibleCellData26: Boolean;
        VisibleCellData27: Boolean;
        VisibleCellData28: Boolean;
        VisibleCellData29: Boolean;
        VisibleCellData30: Boolean;
        VisibleCellData31: Boolean;
        VisibleCellData32: Boolean;
        LocationRankingVisible: Boolean;
        MaxColumnCount: Integer;
        CurrStartIndex: Integer;
        CurrEndIndex: Integer;
        MaxSizeSequence: Integer;
        SizeRunVisible: Boolean;
        NoOfShownSizes: Integer;
}
