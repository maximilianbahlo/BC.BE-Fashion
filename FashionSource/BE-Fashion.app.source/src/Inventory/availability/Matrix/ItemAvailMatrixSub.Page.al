namespace BeTerna.Fashion.Inventory.Availability.Matrix;

using BeTerna.Fashion.Inventory.Availability;
using BeTerna.Fashion.Inventory.Availability.Entry;
using Microsoft.Foundation.Enums;
using Microsoft.Inventory.Item;

page 5407815 "Item Avail Matrix Sub"
{
    ApplicationArea = All;
    Caption = 'Item Avail Matrix Sub';
    PageType = ListPart;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    SourceTable = "Availability Entry";
    SourceTableTemporary = true;
    UsageCategory = None;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Matrix)
            {
                Editable = false;
                ShowCaption = false;
                FreezeColumn = "Location Code";
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                    HideValue = HideItemInfo;
                    StyleExpr = StyleItemInfo;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    HideValue = HideItemInfo;
                    StyleExpr = StyleItemInfo;
                }
                field(Colour; Rec.Colour)
                {
                    HideValue = HideItemInfo;
                    StyleExpr = StyleItemInfo;
                }
                field("Size Run"; Rec."Size Run")
                {
                    HideValue = HideItemInfo;
                    StyleExpr = StyleItemInfo;
                }
                field("Date"; Rec."Date")
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                    Visible = false;
                }
                field("End Date"; Rec."End Date")
                {
                    Visible = false;
                }
                field("Calendar Week"; CalendarWeek)
                {
                    Caption = 'Calendar Week';
                    ToolTip = 'Specifies the Calendar Week.';
                }
#pragma warning disable AL0432
                field("Product Planning Code"; Rec."Product Planning Code")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by "Prod Deliv Planning Entry No" field.';
                    ObsoleteTag = '27.6';
                }
#pragma warning restore AL0432
                field("Prod Deliv Planning Entry No"; Rec."Prod Deliv Planning Entry No")
                {
                    Visible = false;
                }
                field("Immediate Availability"; Rec."Immediate Availability")
                {
                    Visible = false;
                }
                field("Incl. Overdue Pos. Adjmts."; Rec."Incl. Overdue Pos. Adjmts.")
                {
                    Visible = false;
                }
                field("Plan Availability"; Rec."Plan Availability")
                {
                    Visible = false;
                }
                field(TotalQuantity; ValueSet[33])
                {
                    Caption = 'Total Quantity';
                    ToolTip = 'Specifies the Total Quantity. The total quantity refers to all sizes in the matrix row, even if the size is not displayed. If the item has more than 32 sizes, these can be displayed using the "Previous Set" or "Next Set" buttons.';
                    HideValue = HideTotalQuantity;
                    StyleExpr = StyleQuantitySize33;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(33);
                    end;
                }
                field(Size1; ValueSet[1])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize1;
                    StyleExpr = StyleQuantitySize1;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(1);
                    end;
                }
                field(Size2; ValueSet[2])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize2;
                    StyleExpr = StyleQuantitySize2;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(2);
                    end;
                }
                field(Size3; ValueSet[3])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize3;
                    StyleExpr = StyleQuantitySize3;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(3);
                    end;
                }
                field(Size4; ValueSet[4])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize4;
                    StyleExpr = StyleQuantitySize4;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(4);
                    end;
                }
                field(Size5; ValueSet[5])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize5;
                    StyleExpr = StyleQuantitySize5;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(5);
                    end;
                }
                field(Size6; ValueSet[6])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize6;
                    StyleExpr = StyleQuantitySize6;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(6);
                    end;
                }
                field(Size7; ValueSet[7])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize7;
                    StyleExpr = StyleQuantitySize7;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(7);
                    end;
                }
                field(Size8; ValueSet[8])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize8;
                    StyleExpr = StyleQuantitySize8;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(8);
                    end;
                }
                field(Size9; ValueSet[9])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize9;
                    StyleExpr = StyleQuantitySize9;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(9);
                    end;
                }
                field(Size10; ValueSet[10])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize10;
                    StyleExpr = StyleQuantitySize10;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(10);
                    end;
                }
                field(Size11; ValueSet[11])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize11;
                    StyleExpr = StyleQuantitySize11;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(11);
                    end;
                }
                field(Size12; ValueSet[12])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize12;
                    StyleExpr = StyleQuantitySize12;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(12);
                    end;
                }
                field(Size13; ValueSet[13])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize13;
                    StyleExpr = StyleQuantitySize13;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(13);
                    end;
                }
                field(Size14; ValueSet[14])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize14;
                    StyleExpr = StyleQuantitySize14;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(14);
                    end;
                }
                field(Size15; ValueSet[15])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize15;
                    StyleExpr = StyleQuantitySize15;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(15);
                    end;
                }
                field(Size16; ValueSet[16])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize16;
                    StyleExpr = StyleQuantitySize16;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(16);
                    end;
                }
                field(Size17; ValueSet[17])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize17;
                    StyleExpr = StyleQuantitySize17;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(17);
                    end;
                }
                field(Size18; ValueSet[18])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize18;
                    StyleExpr = StyleQuantitySize18;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(18);
                    end;
                }
                field(Size19; ValueSet[19])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize19;
                    StyleExpr = StyleQuantitySize19;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(19);
                    end;
                }
                field(Size20; ValueSet[20])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize20;
                    StyleExpr = StyleQuantitySize20;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(20);
                    end;
                }
                field(Size21; ValueSet[21])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize21;
                    StyleExpr = StyleQuantitySize21;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(21);
                    end;
                }
                field(Size22; ValueSet[22])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize22;
                    StyleExpr = StyleQuantitySize22;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(22);
                    end;
                }
                field(Size23; ValueSet[23])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize23;
                    StyleExpr = StyleQuantitySize23;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(23);
                    end;
                }
                field(Size24; ValueSet[24])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize24;
                    StyleExpr = StyleQuantitySize24;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(24);
                    end;
                }
                field(Size25; ValueSet[25])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize25;
                    StyleExpr = StyleQuantitySize25;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(25);
                    end;
                }
                field(Size26; ValueSet[26])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize26;
                    StyleExpr = StyleQuantitySize26;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(26);
                    end;
                }
                field(Size27; ValueSet[27])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize27;
                    StyleExpr = StyleQuantitySize27;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(27);
                    end;
                }
                field(Size28; ValueSet[28])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize28;
                    StyleExpr = StyleQuantitySize28;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(28);
                    end;
                }
                field(Size29; ValueSet[29])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize29;
                    StyleExpr = StyleQuantitySize29;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(29);
                    end;
                }
                field(Size30; ValueSet[30])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize30;
                    StyleExpr = StyleQuantitySize30;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(30);
                    end;
                }
                field(Size31; ValueSet[31])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize31;
                    StyleExpr = StyleQuantitySize31;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(31);
                    end;
                }
                field(Size32; ValueSet[32])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    HideValue = HideQuantitySize32;
                    StyleExpr = StyleQuantitySize32;
                    trigger OnDrillDown()
                    begin
                        MATRIX_OnDrillDown(32);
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

                trigger OnAction()
                begin
                    GenerateSizeCaptionsForItems("Matrix Page Step Type"::Previous);
                end;
            }
            action("Previous Column")
            {
                Caption = 'Previous Column';
                Image = PreviousRecord;
                ToolTip = 'Go to the previous column of data.';

                trigger OnAction()
                begin
                    GenerateSizeCaptionsForItems("Matrix Page Step Type"::PreviousColumn);
                end;
            }
            action("Next Column")
            {
                Caption = 'Next Column';
                Image = NextRecord;
                ToolTip = 'Go to the next column of data.';

                trigger OnAction()
                begin
                    GenerateSizeCaptionsForItems("Matrix Page Step Type"::NextColumn);
                end;
            }
            action("Next Set")
            {
                Caption = 'Next Set';
                Image = NextSet;
                ToolTip = 'Go to the next set of data.';

                trigger OnAction()
                begin
                    GenerateSizeCaptionsForItems("Matrix Page Step Type"::Next);
                end;
            }

            //group("F&unctions")
            //{
            //    Caption = 'Functions';
            action("Inventory Matrix")
            {
                Caption = 'Inventory Matrix';
                Image = ShowMatrix;
                ToolTip = 'Inventory Matrix';

                trigger OnAction()
                var
                    BETFNInventoryMatrix: Page "BET FN Inventory Matrix";
                begin
                    Clear(BETFNInventoryMatrix);
                    BETFNInventoryMatrix.SetItemFilter(Rec."Item No.");
                    BETFNInventoryMatrix.SetColourFilter(Rec.Colour);
                    BETFNInventoryMatrix.SetLocationFilter(Rec."Location Code");
                    BETFNInventoryMatrix.SetSizeRunFilter(Rec."Size Run");
                    BETFNInventoryMatrix.RunModal();
                end;
            }
            //}
        }
    }

    trigger OnAfterGetRecord()
    begin
        CalendarWeek := BETFNAvailCalcGenFunction.GetCalendarWeek(Rec.Date);
        BETFNItemAvailMtxFunction.CalculateAvailabilityEntryQty(Rec,
                                                                TempBETFNAvailabilityParameter,
                                                                TempItemVariantMatrix,
                                                                TempBETFNAvailabilityEntry,
                                                                VariantSet,
                                                                ValueSet);
        SetQuantityStyle();
        HideQuantityValue();
    end;

    /// <summary>
    /// Sets the table information for the matrix.
    /// </summary>
    /// <param name="BETFNAvailabilityEntry_Matrix"></param>
    /// <param name="BETFNAvailabilityParameter"></param>
    /// <param name="BETFNAvailabilityEntry_Items"></param>
    /// <param name="BETFNAvailabilityEntry"></param>
    /// <param name="BETFNAvailabilityApplyEntry"></param>
    /// <param name="ItemVariant"></param>
    internal procedure SetParameters(var BETFNAvailabilityEntry_Matrix: Record "Availability Entry";
                                     var BETFNAvailabilityParameter: Record "Availability Parameter";
                                     var BETFNAvailabilityEntry_Items: Record "Availability Entry";
                                     var BETFNAvailabilityEntry: Record "Availability Entry";
                                     var BETFNAvailabilityApplyEntry: Record "Availability Apply Entry";
                                     var ItemVariant: Record "Item Variant")
    begin
        Rec.Copy(BETFNAvailabilityEntry_Matrix, true);
        if Rec.FindFirst() then;

        TempBETFNAvailabilityParameter := BETFNAvailabilityParameter;
        TempBETFNAvailability_Items.Copy(BETFNAvailabilityEntry_Items, true);
        TempBETFNAvailabilityEntry.Copy(BETFNAvailabilityEntry, true);
        TempBETFNAvailabilityApplyEntry.Copy(BETFNAvailabilityApplyEntry, true);
        TempItemVariant.Copy(ItemVariant, true);
        GenerateSizeCaptionsForItems("Matrix Page Step Type"::Initial);
    end;

    /// <summary>
    /// Generates the size captions for items based on the specified step type.
    /// </summary>
    /// <param name="StepType"></param>
    local procedure GenerateSizeCaptionsForItems(StepType: Enum "Matrix Page Step Type")
    var
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        Count: Integer;
        i: Integer;
        CreateSizeCaptionsLbl: Label 'Generate Size Captions...';
    begin
        TempItemVariantMatrix.Reset();
        if not TempItemVariantMatrix.IsEmpty() then
            TempItemVariantMatrix.DeleteAll();

        TempBETFNAvailability_Items.Reset();
        Count := TempBETFNAvailability_Items.Count();
        if TempBETFNAvailability_Items.FindSet() then begin
            BETFNDialogMgt.OpenDialog(Count, CreateSizeCaptionsLbl);
            repeat
                BETFNDialogMgt.UpdateDialog(0);

                TempItemVariant.SetCurrentKey("BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
                TempItemVariant.SetRange("Item No.", TempBETFNAvailability_Items."Item No.");
                TempItemVariant.SetRange("BET FN Colour", TempBETFNAvailability_Items.Colour);
                TempItemVariant.SetRange("BET FN Size Run", TempBETFNAvailability_Items."Size Run");

                if PKFirstRecInCurrSetDictionary.ContainsKey(TempBETFNAvailability_Items."Entry No.") then
                    PKFirstRecInCurrSet := PKFirstRecInCurrSetDictionary.Get(TempBETFNAvailability_Items."Entry No.");
                if CaptionRangeDictionary.ContainsKey(TempBETFNAvailability_Items."Entry No.") then
                    CaptionRange := CaptionRangeDictionary.Get(TempBETFNAvailability_Items."Entry No.");
                if CurrentNoOfColumnsDictionary.ContainsKey(TempBETFNAvailability_Items."Entry No.") then
                    CurrentNoOfColumns := CurrentNoOfColumnsDictionary.Get(TempBETFNAvailability_Items."Entry No.");

                BETFNItemAvailMtxFunction.GenerateSizeCaptionsForItem(StepType,
                                                                      TempItemVariant,
                                                                      MatrixRecords,
                                                                      VariantSet,
                                                                      PKFirstRecInCurrSet,
                                                                      CaptionRange,
                                                                      CurrentNoOfColumns);

                if PKFirstRecInCurrSetDictionary.ContainsKey(TempBETFNAvailability_Items."Entry No.") then
                    PKFirstRecInCurrSetDictionary.Set(TempBETFNAvailability_Items."Entry No.", PKFirstRecInCurrSet)
                else
                    PKFirstRecInCurrSetDictionary.Add(TempBETFNAvailability_Items."Entry No.", PKFirstRecInCurrSet);

                if CaptionRangeDictionary.ContainsKey(TempBETFNAvailability_Items."Entry No.") then
                    CaptionRangeDictionary.Set(TempBETFNAvailability_Items."Entry No.", CaptionRange)
                else
                    CaptionRangeDictionary.Add(TempBETFNAvailability_Items."Entry No.", CaptionRange);

                if CurrentNoOfColumnsDictionary.ContainsKey(TempBETFNAvailability_Items."Entry No.") then
                    CurrentNoOfColumnsDictionary.Set(TempBETFNAvailability_Items."Entry No.", CurrentNoOfColumns)
                else
                    CurrentNoOfColumnsDictionary.Add(TempBETFNAvailability_Items."Entry No.", CurrentNoOfColumns);

                for i := 1 to CurrentNoOfColumns do begin
                    TempItemVariant.Get(TempBETFNAvailability_Items."Item No.", CopyStr(VariantSet[i], 1, MaxStrLen(TempItemVariant.Code)));

                    TempItemVariantMatrix.Init();
                    TempItemVariantMatrix := TempItemVariant;
                    TempItemVariantMatrix.Insert();
                end;
            until TempBETFNAvailability_Items.Next() = 0;
            BETFNDialogMgt.CloseDialog();
        end
    end;

    /// <summary>
    /// Handles the drill down action for the matrix based on the specified column ordinal.
    /// </summary>
    /// <param name="ColumnNo"></param>
    local procedure MATRIX_OnDrillDown(ColumnNo: Integer)
    begin
        case ColumnNo of
            33:  // Total Quantity
                BETFNItemAvailMtxFunction.AvailabilityMatrixOnDrillDownQty(Rec, TempBETFNAvailabilityEntry, TempBETFNAvailabilityApplyEntry, '');
            else
                BETFNItemAvailMtxFunction.AvailabilityMatrixOnDrillDownQty(Rec,
                                                                           TempBETFNAvailabilityEntry,
                                                                           TempBETFNAvailabilityApplyEntry,
                                                                           VariantSet[ColumnNo]);
        end
    end;

    /// <summary>
    /// Sets the quantity style for the matrix cells based on the availability calculation.
    /// </summary>
    local procedure SetQuantityStyle()
    begin
        StyleQuantitySize1 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[1]);
        StyleQuantitySize2 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[2]);
        StyleQuantitySize3 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[3]);
        StyleQuantitySize4 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[4]);
        StyleQuantitySize5 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[5]);
        StyleQuantitySize6 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[6]);
        StyleQuantitySize7 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[7]);
        StyleQuantitySize8 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[8]);
        StyleQuantitySize9 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[9]);
        StyleQuantitySize10 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[10]);
        StyleQuantitySize11 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[11]);
        StyleQuantitySize12 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[12]);
        StyleQuantitySize13 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[13]);
        StyleQuantitySize14 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[14]);
        StyleQuantitySize15 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[15]);
        StyleQuantitySize16 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[16]);
        StyleQuantitySize17 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[17]);
        StyleQuantitySize18 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[18]);
        StyleQuantitySize19 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[19]);
        StyleQuantitySize20 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[20]);
        StyleQuantitySize21 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[21]);
        StyleQuantitySize22 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[22]);
        StyleQuantitySize23 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[23]);
        StyleQuantitySize24 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[24]);
        StyleQuantitySize25 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[25]);
        StyleQuantitySize26 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[26]);
        StyleQuantitySize27 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[27]);
        StyleQuantitySize28 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[28]);
        StyleQuantitySize29 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[29]);
        StyleQuantitySize30 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[30]);
        StyleQuantitySize31 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[31]);
        StyleQuantitySize32 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[32]);
        StyleQuantitySize33 := BETFNItemAvailMtxFunction.SetQuantityStyleInMatrix(Rec, ValueSet[33]);

        StyleItemInfo := BETFNItemAvailMtxFunction.SetItemInfoStyleInMatrix(Rec);
    end;

    /// <summary>
    /// Hides the quantity value for the matrix cells based on the variant set.
    /// </summary>
    local procedure HideQuantityValue()
    begin
        HideQuantitySize1 := VariantSet[1] = '';
        HideQuantitySize2 := VariantSet[2] = '';
        HideQuantitySize3 := VariantSet[3] = '';
        HideQuantitySize4 := VariantSet[4] = '';
        HideQuantitySize5 := VariantSet[5] = '';
        HideQuantitySize6 := VariantSet[6] = '';
        HideQuantitySize7 := VariantSet[7] = '';
        HideQuantitySize8 := VariantSet[8] = '';
        HideQuantitySize9 := VariantSet[9] = '';
        HideQuantitySize10 := VariantSet[10] = '';
        HideQuantitySize11 := VariantSet[11] = '';
        HideQuantitySize12 := VariantSet[12] = '';
        HideQuantitySize13 := VariantSet[13] = '';
        HideQuantitySize14 := VariantSet[14] = '';
        HideQuantitySize15 := VariantSet[15] = '';
        HideQuantitySize16 := VariantSet[16] = '';
        HideQuantitySize17 := VariantSet[17] = '';
        HideQuantitySize18 := VariantSet[18] = '';
        HideQuantitySize19 := VariantSet[19] = '';
        HideQuantitySize20 := VariantSet[20] = '';
        HideQuantitySize21 := VariantSet[21] = '';
        HideQuantitySize22 := VariantSet[22] = '';
        HideQuantitySize23 := VariantSet[23] = '';
        HideQuantitySize24 := VariantSet[24] = '';
        HideQuantitySize25 := VariantSet[25] = '';
        HideQuantitySize26 := VariantSet[26] = '';
        HideQuantitySize27 := VariantSet[27] = '';
        HideQuantitySize28 := VariantSet[28] = '';
        HideQuantitySize29 := VariantSet[29] = '';
        HideQuantitySize30 := VariantSet[30] = '';
        HideQuantitySize31 := VariantSet[31] = '';
        HideQuantitySize32 := VariantSet[32] = '';

        HideTotalQuantity := Rec."Line Type" = Rec."Line Type"::Separator;
        HideItemInfo := Rec."Line Type" = Rec."Line Type"::Available;
    end;

    var
        TempBETFNAvailabilityParameter: Record "Availability Parameter" temporary;
        TempBETFNAvailability_Items: Record "Availability Entry" temporary;
        TempBETFNAvailabilityEntry: Record "Availability Entry" temporary;
        TempBETFNAvailabilityApplyEntry: Record "Availability Apply Entry" temporary;
        TempItemVariant: Record "Item Variant" temporary;
        TempItemVariantMatrix: Record "Item Variant" temporary;
        MatrixRecords: array[32] of Record "Item Variant";
        BETFNAvailCalcGenFunction: Codeunit "Avail Calc Gen Function";
        BETFNItemAvailMtxFunction: Codeunit "Item Avail Mtx Function";
        CalendarWeek: Code[4];
        VariantSet: array[32] of Text[80];
        ValueSet: array[33] of Text;
        PKFirstRecInCurrSet: Text;
        CaptionRange: Text;
        CurrentNoOfColumns: Integer;
        CurrentNoOfColumnsDictionary: Dictionary of [Integer, Integer];
        CaptionRangeDictionary: Dictionary of [Integer, Text];
        PKFirstRecInCurrSetDictionary: Dictionary of [Integer, Text];
        HideItemInfo: Boolean;
        HideQuantitySize1: Boolean;
        HideQuantitySize2: Boolean;
        HideQuantitySize3: Boolean;
        HideQuantitySize4: Boolean;
        HideQuantitySize5: Boolean;
        HideQuantitySize6: Boolean;
        HideQuantitySize7: Boolean;
        HideQuantitySize8: Boolean;
        HideQuantitySize9: Boolean;
        HideQuantitySize10: Boolean;
        HideQuantitySize11: Boolean;
        HideQuantitySize12: Boolean;
        HideQuantitySize13: Boolean;
        HideQuantitySize14: Boolean;
        HideQuantitySize15: Boolean;
        HideQuantitySize16: Boolean;
        HideQuantitySize17: Boolean;
        HideQuantitySize18: Boolean;
        HideQuantitySize19: Boolean;
        HideQuantitySize20: Boolean;
        HideQuantitySize21: Boolean;
        HideQuantitySize22: Boolean;
        HideQuantitySize23: Boolean;
        HideQuantitySize24: Boolean;
        HideQuantitySize25: Boolean;
        HideQuantitySize26: Boolean;
        HideQuantitySize27: Boolean;
        HideQuantitySize28: Boolean;
        HideQuantitySize29: Boolean;
        HideQuantitySize30: Boolean;
        HideQuantitySize31: Boolean;
        HideQuantitySize32: Boolean;
        HideTotalQuantity: Boolean;
        StyleItemInfo: Text;
        StyleQuantitySize1: Text;
        StyleQuantitySize2: Text;
        StyleQuantitySize3: Text;
        StyleQuantitySize4: Text;
        StyleQuantitySize5: Text;
        StyleQuantitySize6: Text;
        StyleQuantitySize7: Text;
        StyleQuantitySize8: Text;
        StyleQuantitySize9: Text;
        StyleQuantitySize10: Text;
        StyleQuantitySize11: Text;
        StyleQuantitySize12: Text;
        StyleQuantitySize13: Text;
        StyleQuantitySize14: Text;
        StyleQuantitySize15: Text;
        StyleQuantitySize16: Text;
        StyleQuantitySize17: Text;
        StyleQuantitySize18: Text;
        StyleQuantitySize19: Text;
        StyleQuantitySize20: Text;
        StyleQuantitySize21: Text;
        StyleQuantitySize22: Text;
        StyleQuantitySize23: Text;
        StyleQuantitySize24: Text;
        StyleQuantitySize25: Text;
        StyleQuantitySize26: Text;
        StyleQuantitySize27: Text;
        StyleQuantitySize28: Text;
        StyleQuantitySize29: Text;
        StyleQuantitySize30: Text;
        StyleQuantitySize31: Text;
        StyleQuantitySize32: Text;
        StyleQuantitySize33: Text;

}
