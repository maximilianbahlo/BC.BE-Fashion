namespace BeTerna.Fashion.Inventory.Lot.Document;

using BeTerna.Fashion.Inventory.Lot;
using Microsoft.Foundation.Enums;
using Microsoft.Inventory.Item;

page 5407867 "Item Lot Subpage"
{
    ApplicationArea = All;
    Caption = 'Matrix';
    PageType = ListPart;
    SourceTable = "BET FN Lot Line";
    SourceTableTemporary = true;
    DeleteAllowed = false;
    InsertAllowed = false;
    Extensible = true;
    Permissions = tabledata "BET FN Sizes Assigned" = rid,
                      tabledata "Item Variant" = r;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                FreezeColumn = "Lot Quantity";
                field("Item Lot Line Type"; Rec."Item Lot Line Type")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    Caption = '', Locked = true;
                    Editable = false;
                    Style = Strong;
                }
                field(Colour; Rec.Colour)
                {
                    Editable = false;
                    Style = Strong;
                }
                field("Lot Quantity"; Rec."Lot Quantity")
                {
                    Style = Strong;
                    Width = 5;
                }
                field(Size1; ValueSet[1])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size1Editable;
                    StyleExpr = Size1Style;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[1], ValueSet[1]);
                    end;
                }
                field(Size2; ValueSet[2])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size2Editable;
                    StyleExpr = Size2Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[2], ValueSet[2]);
                    end;
                }
                field(Size3; ValueSet[3])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size3Editable;
                    StyleExpr = Size3Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[3], ValueSet[3]);
                    end;
                }
                field(Size4; ValueSet[4])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size4Editable;
                    StyleExpr = Size4Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[4], ValueSet[4]);
                    end;
                }
                field(Size5; ValueSet[5])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size5Editable;
                    StyleExpr = Size5Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[5], ValueSet[5]);
                    end;
                }
                field(Size6; ValueSet[6])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size6Editable;
                    StyleExpr = Size6Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[6], ValueSet[6]);
                    end;
                }
                field(Size7; ValueSet[7])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size7Editable;
                    StyleExpr = Size7Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[7], ValueSet[7]);
                    end;
                }
                field(Size8; ValueSet[8])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size8Editable;
                    StyleExpr = Size8Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[8], ValueSet[8]);
                    end;
                }
                field(Size9; ValueSet[9])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size9Editable;
                    StyleExpr = Size9Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[9], ValueSet[9]);
                    end;
                }
                field(Size10; ValueSet[10])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size10Editable;
                    StyleExpr = Size10Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[10], ValueSet[10]);
                    end;
                }
                field(Size11; ValueSet[11])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size11Editable;
                    StyleExpr = Size11Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[11], ValueSet[11]);
                    end;
                }
                field(Size12; ValueSet[12])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size12Editable;
                    StyleExpr = Size12Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[12], ValueSet[12]);
                    end;
                }
                field(Size13; ValueSet[13])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size13Editable;
                    StyleExpr = Size13Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[13], ValueSet[13]);
                    end;
                }
                field(Size14; ValueSet[14])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size14Editable;
                    StyleExpr = Size14Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[14], ValueSet[14]);
                    end;
                }
                field(Size15; ValueSet[15])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size15Editable;
                    StyleExpr = Size15Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[15], ValueSet[15]);
                    end;
                }
                field(Size16; ValueSet[16])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size16Editable;
                    StyleExpr = Size16Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[16], ValueSet[16]);
                    end;
                }
                field(Size17; ValueSet[17])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size17Editable;
                    StyleExpr = Size17Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[17], ValueSet[17]);
                    end;
                }
                field(Size18; ValueSet[18])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size18Editable;
                    StyleExpr = Size18Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[18], ValueSet[18]);
                    end;
                }
                field(Size19; ValueSet[19])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size19Editable;
                    StyleExpr = Size19Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[19], ValueSet[19]);
                    end;
                }
                field(Size20; ValueSet[20])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size20Editable;
                    StyleExpr = Size20Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[20], ValueSet[20]);
                    end;
                }
                field(Size21; ValueSet[21])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size21Editable;
                    StyleExpr = Size21Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[21], ValueSet[21]);
                    end;
                }
                field(Size22; ValueSet[22])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size22Editable;
                    StyleExpr = Size22Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[22], ValueSet[22]);
                    end;
                }
                field(Size23; ValueSet[23])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size23Editable;
                    StyleExpr = Size23Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[23], ValueSet[23]);
                    end;
                }
                field(Size24; ValueSet[24])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size24Editable;
                    StyleExpr = Size24Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[24], ValueSet[24]);
                    end;
                }
                field(Size25; ValueSet[25])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size25Editable;
                    StyleExpr = Size25Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[25], ValueSet[25]);
                    end;
                }
                field(Size26; ValueSet[26])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size26Editable;
                    StyleExpr = Size26Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[26], ValueSet[26]);
                    end;
                }
                field(Size27; ValueSet[27])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size27Editable;
                    StyleExpr = Size27Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[27], ValueSet[27]);
                    end;
                }
                field(Size28; ValueSet[28])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size28Editable;
                    StyleExpr = Size28Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[28], ValueSet[28]);
                    end;
                }
                field(Size29; ValueSet[29])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size29Editable;
                    StyleExpr = Size29Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[29], ValueSet[29]);
                    end;
                }
                field(Size30; ValueSet[30])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size30Editable;
                    StyleExpr = Size30Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[30], ValueSet[30]);
                    end;
                }
                field(Size31; ValueSet[31])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size31Editable;
                    StyleExpr = Size31Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[31], ValueSet[31]);
                    end;
                }
                field(Size32; ValueSet[32])
                {
                    CaptionClass = '';
                    ToolTip = 'Size.';
                    Editable = Size32Editable;
                    StyleExpr = Size32Style;
                    Width = 5;
                    trigger OnValidate()
                    begin
                        SaveValueFromMatrix(Rec, VariantSet[32], ValueSet[32]);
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
                    GenerateSizeCaptionsForSizeRun("Matrix Page Step Type"::Previous);
                end;
            }
            action("Previous Column")
            {
                Caption = 'Previous Column';
                Image = PreviousRecord;
                ToolTip = 'Go to the previous column of data.';

                trigger OnAction()
                begin
                    GenerateSizeCaptionsForSizeRun("Matrix Page Step Type"::PreviousColumn);
                end;
            }
            action("Next Column")
            {
                Caption = 'Next Column';
                Image = NextRecord;
                ToolTip = 'Go to the next column of data.';

                trigger OnAction()
                begin
                    GenerateSizeCaptionsForSizeRun("Matrix Page Step Type"::NextColumn);
                end;
            }
            action("Next Set")
            {
                Caption = 'Next Set';
                Image = NextSet;
                ToolTip = 'Go to the next set of data.';

                trigger OnAction()
                begin
                    GenerateSizeCaptionsForSizeRun("Matrix Page Step Type"::Next);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetStyle();

        ItemLotHelper.CalculateItemLotMatrixValues(Rec,
                                                 TempBETFNSizesAssignedMatrix,
                                                 TempItemVariant,
                                                 SizeSet,
                                                 VariantSet,
                                                 ValueSet);
    end;

    trigger OnAfterGetCurrRecord()
    begin
        SetEditable();
    end;

    /// <summary>
    /// Creates a lot matrix for the specified lot header.
    /// </summary>
    /// <param name="BETFNLotHeader"></param>
    /// <param name="ShowOnlyRecordedVariants"></param>
    internal procedure CreateLotMatrix(BETFNLotHeader: Record "BET FN Lot Header"; ShowOnlyRecordedVariants: Boolean)
    begin
        ItemLotHelper.CreateLotMatrix(BETFNLotHeader,
                                      TempBETFNSizesAssigned,
                                      TempItemVariant,
                                      Rec,
                                      ShowOnlyRecordedVariants);
        GenerateSizeCaptionsForSizeRun("Matrix Page Step Type"::Initial);
    end;

    /// <summary>
    /// Saves the value from the matrix for the specified lot line and variant.
    /// </summary>
    /// <param name="BETFNLotLine"></param>
    /// <param name="Variant"></param>
    /// <param name="Value"></param>
    local procedure SaveValueFromMatrix(BETFNLotLine: Record "BET FN Lot Line"; Variant: Code[10]; var Value: Text)
    begin
        ItemLotHelper.SaveValueFromMatrix(BETFNLotLine, Variant, Value);
        ItemLotHelper.UpdateItemLotHeaderInformation(BETFNLotLine."Item No.", BETFNLotLine."Lot Code");
        CurrPage.Update(false);
    end;

    /// <summary>
    /// Sets the editable state for the size fields based on the lot line type.
    /// </summary>
    local procedure SetEditable()
    begin
        ItemLotHelper.CreateSizeArray(Rec, TempBETFNSizesAssignedMatrix, TempItemVariant, SizeSet, VariantSet);

        Size1Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[1]));
        Size2Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[2]));
        Size3Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[3]));
        Size4Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[4]));
        Size5Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[5]));
        Size6Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[6]));
        Size7Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[7]));
        Size8Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[8]));
        Size9Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[9]));
        Size10Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[10]));
        Size11Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[11]));
        Size12Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[12]));
        Size13Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[13]));
        Size14Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[14]));
        Size15Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[15]));
        Size16Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[16]));
        Size17Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[17]));
        Size18Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[18]));
        Size19Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[19]));
        Size20Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[20]));
        Size21Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[21]));
        Size22Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[22]));
        Size23Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[23]));
        Size24Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[24]));
        Size25Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[25]));
        Size26Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[26]));
        Size27Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[27]));
        Size28Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[28]));
        Size29Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[29]));
        Size30Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[30]));
        Size31Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[31]));
        Size32Editable := (Rec."Item Lot Line Type" = Rec."Item Lot Line Type"::Quantity) and (TempItemVariant.Get(Rec."Item No.", VariantSet[32]));
    end;

    /// <summary>
    /// Sets the style for the size fields based on the lot line type.
    /// </summary>
    local procedure SetStyle()
    begin
        Size1Style := Format(PageStyle::Standard);
        Size2Style := Format(PageStyle::Standard);
        Size3Style := Format(PageStyle::Standard);
        Size4Style := Format(PageStyle::Standard);
        Size5Style := Format(PageStyle::Standard);
        Size6Style := Format(PageStyle::Standard);
        Size7Style := Format(PageStyle::Standard);
        Size8Style := Format(PageStyle::Standard);
        Size9Style := Format(PageStyle::Standard);
        Size10Style := Format(PageStyle::Standard);
        Size11Style := Format(PageStyle::Standard);
        Size12Style := Format(PageStyle::Standard);
        Size13Style := Format(PageStyle::Standard);
        Size14Style := Format(PageStyle::Standard);
        Size15Style := Format(PageStyle::Standard);
        Size16Style := Format(PageStyle::Standard);
        Size17Style := Format(PageStyle::Standard);
        Size18Style := Format(PageStyle::Standard);
        Size19Style := Format(PageStyle::Standard);
        Size20Style := Format(PageStyle::Standard);
        Size21Style := Format(PageStyle::Standard);
        Size22Style := Format(PageStyle::Standard);
        Size23Style := Format(PageStyle::Standard);
        Size24Style := Format(PageStyle::Standard);
        Size25Style := Format(PageStyle::Standard);
        Size26Style := Format(PageStyle::Standard);
        Size27Style := Format(PageStyle::Standard);
        Size28Style := Format(PageStyle::Standard);
        Size29Style := Format(PageStyle::Standard);
        Size30Style := Format(PageStyle::Standard);
        Size31Style := Format(PageStyle::Standard);
        Size32Style := Format(PageStyle::Standard);

        case Rec."Item Lot Line Type" of
            Rec."Item Lot Line Type"::Size:
                begin
                    Size1Style := Format(PageStyle::Strong);
                    Size2Style := Format(PageStyle::Strong);
                    Size3Style := Format(PageStyle::Strong);
                    Size4Style := Format(PageStyle::Strong);
                    Size5Style := Format(PageStyle::Strong);
                    Size6Style := Format(PageStyle::Strong);
                    Size7Style := Format(PageStyle::Strong);
                    Size8Style := Format(PageStyle::Strong);
                    Size9Style := Format(PageStyle::Strong);
                    Size10Style := Format(PageStyle::Strong);
                    Size11Style := Format(PageStyle::Strong);
                    Size12Style := Format(PageStyle::Strong);
                    Size13Style := Format(PageStyle::Strong);
                    Size14Style := Format(PageStyle::Strong);
                    Size15Style := Format(PageStyle::Strong);
                    Size16Style := Format(PageStyle::Strong);
                    Size17Style := Format(PageStyle::Strong);
                    Size18Style := Format(PageStyle::Strong);
                    Size19Style := Format(PageStyle::Strong);
                    Size20Style := Format(PageStyle::Strong);
                    Size21Style := Format(PageStyle::Strong);
                    Size22Style := Format(PageStyle::Strong);
                    Size23Style := Format(PageStyle::Strong);
                    Size24Style := Format(PageStyle::Strong);
                    Size25Style := Format(PageStyle::Strong);
                    Size26Style := Format(PageStyle::Strong);
                    Size27Style := Format(PageStyle::Strong);
                    Size28Style := Format(PageStyle::Strong);
                    Size29Style := Format(PageStyle::Strong);
                    Size30Style := Format(PageStyle::Strong);
                    Size31Style := Format(PageStyle::Strong);
                    Size32Style := Format(PageStyle::Strong);
                end;
        end;
    end;

    /// <summary>
    /// Generates the size captions for items based on the specified step type.
    /// </summary>
    /// <param name="StepType"></param>
    local procedure GenerateSizeCaptionsForSizeRun(StepType: Enum "Matrix Page Step Type")
    var
        i: Integer;
    begin
        TempBETFNSizesAssignedMatrix.Reset();
        if not TempBETFNSizesAssignedMatrix.IsEmpty() then
            TempBETFNSizesAssignedMatrix.DeleteAll();

        if PKFirstRecInCurrSetDictionary.ContainsKey(Rec."Size Run Type Code") then
            PKFirstRecInCurrSet := PKFirstRecInCurrSetDictionary.Get(Rec."Size Run Type Code");
        if CaptionRangeDictionary.ContainsKey(Rec."Size Run Type Code") then
            CaptionRange := CaptionRangeDictionary.Get(Rec."Size Run Type Code");
        if CurrentNoOfColumnsDictionary.ContainsKey(Rec."Size Run Type Code") then
            CurrentNoOfColumns := CurrentNoOfColumnsDictionary.Get(Rec."Size Run Type Code");

        TempBETFNSizesAssigned.Reset();
        TempBETFNSizesAssigned.SetCurrentKey("Size Run", Sequence, Size);
        ItemLotHelper.GenerateSizeCaptionsForSizeRun(StepType,
                                                     TempBETFNSizesAssigned,
                                                     MatrixRecords,
                                                     SizeSet,
                                                     PKFirstRecInCurrSet,
                                                     CaptionRange,
                                                     CurrentNoOfColumns);

        if PKFirstRecInCurrSetDictionary.ContainsKey(Rec."Size Run Type Code") then
            PKFirstRecInCurrSetDictionary.Set(Rec."Size Run Type Code", PKFirstRecInCurrSet)
        else
            PKFirstRecInCurrSetDictionary.Add(Rec."Size Run Type Code", PKFirstRecInCurrSet);

        if CaptionRangeDictionary.ContainsKey(Rec."Size Run Type Code") then
            CaptionRangeDictionary.Set(Rec."Size Run Type Code", CaptionRange)
        else
            CaptionRangeDictionary.Add(Rec."Size Run Type Code", CaptionRange);

        if CurrentNoOfColumnsDictionary.ContainsKey(Rec."Size Run Type Code") then
            CurrentNoOfColumnsDictionary.Set(Rec."Size Run Type Code", CurrentNoOfColumns)
        else
            CurrentNoOfColumnsDictionary.Add(Rec."Size Run Type Code", CurrentNoOfColumns);

        for i := 1 to CurrentNoOfColumns do begin
            TempBETFNSizesAssigned.Get(Rec."Size Run Type Code", SizeSet[i]);

            TempBETFNSizesAssignedMatrix.Init();
            TempBETFNSizesAssignedMatrix := TempBETFNSizesAssigned;
            TempBETFNSizesAssignedMatrix.Insert();
        end;
    end;

    var
        TempBETFNSizesAssigned: Record "BET FN Sizes Assigned" temporary;
        TempBETFNSizesAssignedMatrix: Record "BET FN Sizes Assigned" temporary;
        TempItemVariant: Record "Item Variant" temporary;
        MatrixRecords: array[32] of Record "BET FN Sizes Assigned";
        ItemLotHelper: Codeunit "Item Lot Helper";
        PKFirstRecInCurrSet: Text;
        CaptionRange: Text;
        CurrentNoOfColumns: Integer;
        CurrentNoOfColumnsDictionary: Dictionary of [Code[10], Integer];
        CaptionRangeDictionary: Dictionary of [Code[10], Text];
        PKFirstRecInCurrSetDictionary: Dictionary of [Code[10], Text];
        Size1Editable: Boolean;
        Size2Editable: Boolean;
        Size3Editable: Boolean;
        Size4Editable: Boolean;
        Size5Editable: Boolean;
        Size6Editable: Boolean;
        Size7Editable: Boolean;
        Size8Editable: Boolean;
        Size9Editable: Boolean;
        Size10Editable: Boolean;
        Size11Editable: Boolean;
        Size12Editable: Boolean;
        Size13Editable: Boolean;
        Size14Editable: Boolean;
        Size15Editable: Boolean;
        Size16Editable: Boolean;
        Size17Editable: Boolean;
        Size18Editable: Boolean;
        Size19Editable: Boolean;
        Size20Editable: Boolean;
        Size21Editable: Boolean;
        Size22Editable: Boolean;
        Size23Editable: Boolean;
        Size24Editable: Boolean;
        Size25Editable: Boolean;
        Size26Editable: Boolean;
        Size27Editable: Boolean;
        Size28Editable: Boolean;
        Size29Editable: Boolean;
        Size30Editable: Boolean;
        Size31Editable: Boolean;
        Size32Editable: Boolean;
        Size1Style: Text;
        Size2Style: Text;
        Size3Style: Text;
        Size4Style: Text;
        Size5Style: Text;
        Size6Style: Text;
        Size7Style: Text;
        Size8Style: Text;
        Size9Style: Text;
        Size10Style: Text;
        Size11Style: Text;
        Size12Style: Text;
        Size13Style: Text;
        Size14Style: Text;
        Size15Style: Text;
        Size16Style: Text;
        Size17Style: Text;
        Size18Style: Text;
        Size19Style: Text;
        Size20Style: Text;
        Size21Style: Text;
        Size22Style: Text;
        Size23Style: Text;
        Size24Style: Text;
        Size25Style: Text;
        Size26Style: Text;
        Size27Style: Text;
        Size28Style: Text;
        Size29Style: Text;
        Size30Style: Text;
        Size31Style: Text;
        Size32Style: Text;
        VariantSet: array[32] of Code[10];
        ValueSet: array[32] of Text;
        SizeSet: array[32] of Text[10];
}
