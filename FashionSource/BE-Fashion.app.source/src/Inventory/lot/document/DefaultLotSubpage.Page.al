namespace BeTerna.Fashion.Inventory.Lot.Document;

using BeTerna.Fashion.Inventory.Lot;
using Microsoft.Foundation.Enums;
page 5407892 "Default Lot Subpage"
{
    ApplicationArea = All;
    Caption = 'Matrix';
    PageType = ListPart;
    SourceTable = "Default Lot Line";
    SourceTableTemporary = true;
    DeleteAllowed = false;
    InsertAllowed = false;
    Extensible = true;
    Permissions = tabledata "BET FN Sizes Assigned" = rid;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                FreezeColumn = "Default Lot Quantity";
                field("Default Lot Line Type"; Rec."Default Lot Line Type")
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
                field("Default Lot Quantity"; Rec."Default Lot Quantity")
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
                        SaveValueFromMatrix(Rec, SizeSet[1], ValueSet[1]);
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
                        SaveValueFromMatrix(Rec, SizeSet[2], ValueSet[2]);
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
                        SaveValueFromMatrix(Rec, SizeSet[3], ValueSet[3]);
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
                        SaveValueFromMatrix(Rec, SizeSet[4], ValueSet[4]);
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
                        SaveValueFromMatrix(Rec, SizeSet[5], ValueSet[5]);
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
                        SaveValueFromMatrix(Rec, SizeSet[6], ValueSet[6]);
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
                        SaveValueFromMatrix(Rec, SizeSet[7], ValueSet[7]);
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
                        SaveValueFromMatrix(Rec, SizeSet[8], ValueSet[8]);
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
                        SaveValueFromMatrix(Rec, SizeSet[9], ValueSet[9]);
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
                        SaveValueFromMatrix(Rec, SizeSet[10], ValueSet[10]);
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
                        SaveValueFromMatrix(Rec, SizeSet[11], ValueSet[11]);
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
                        SaveValueFromMatrix(Rec, SizeSet[12], ValueSet[12]);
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
                        SaveValueFromMatrix(Rec, SizeSet[13], ValueSet[13]);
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
                        SaveValueFromMatrix(Rec, SizeSet[14], ValueSet[14]);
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
                        SaveValueFromMatrix(Rec, SizeSet[15], ValueSet[15]);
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
                        SaveValueFromMatrix(Rec, SizeSet[16], ValueSet[16]);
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
                        SaveValueFromMatrix(Rec, SizeSet[17], ValueSet[17]);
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
                        SaveValueFromMatrix(Rec, SizeSet[18], ValueSet[18]);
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
                        SaveValueFromMatrix(Rec, SizeSet[19], ValueSet[19]);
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
                        SaveValueFromMatrix(Rec, SizeSet[20], ValueSet[20]);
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
                        SaveValueFromMatrix(Rec, SizeSet[21], ValueSet[21]);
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
                        SaveValueFromMatrix(Rec, SizeSet[22], ValueSet[22]);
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
                        SaveValueFromMatrix(Rec, SizeSet[23], ValueSet[23]);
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
                        SaveValueFromMatrix(Rec, SizeSet[24], ValueSet[24]);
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
                        SaveValueFromMatrix(Rec, SizeSet[25], ValueSet[25]);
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
                        SaveValueFromMatrix(Rec, SizeSet[26], ValueSet[26]);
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
                        SaveValueFromMatrix(Rec, SizeSet[27], ValueSet[27]);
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
                        SaveValueFromMatrix(Rec, SizeSet[28], ValueSet[28]);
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
                        SaveValueFromMatrix(Rec, SizeSet[29], ValueSet[29]);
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
                        SaveValueFromMatrix(Rec, SizeSet[30], ValueSet[30]);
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
                        SaveValueFromMatrix(Rec, SizeSet[31], ValueSet[31]);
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
                        SaveValueFromMatrix(Rec, SizeSet[32], ValueSet[32]);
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

        DefaultLotHelper.CalculateDefaultLotMatrixValues(Rec,
                                                    TempBETFNSizesAssignedMatrix,
                                                    SizeSet,
                                                    ValueSet);
    end;

    trigger OnAfterGetCurrRecord()
    begin
        SetEditable();
    end;

    internal procedure CreateLotMatrix(DefaultLotHeader: Record "Default Lot Header"; ShowOnlyRecordedSizes: Boolean)
    begin
        DefaultLotHelper.CreateLotMatrix(DefaultLotHeader,
                                         TempBETFNSizesAssigned,
                                         TempBETFNSizesAssignedTotal,
                                         Rec,
                                         ShowOnlyRecordedSizes);
        GenerateSizeCaptionsForSizeRun("Matrix Page Step Type"::Initial);
    end;

    local procedure SaveValueFromMatrix(DefaultLotLine: Record "Default Lot Line"; Size: Code[10]; var Value: Text)
    begin
        DefaultLotHelper.SaveValueFromMatrix(DefaultLotLine, Size, Value);
        CurrPage.Update(false);
    end;

    local procedure SetEditable()
    begin
        DefaultLotHelper.CreateSizeArray(Rec, TempBETFNSizesAssignedMatrix, SizeSet);

        Size1Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[1]));
        Size2Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[2]));
        Size3Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[3]));
        Size4Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[4]));
        Size5Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[5]));
        Size6Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[6]));
        Size7Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[7]));
        Size8Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[8]));
        Size9Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[9]));
        Size10Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[10]));
        Size11Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[11]));
        Size12Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[12]));
        Size13Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[13]));
        Size14Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[14]));
        Size15Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[15]));
        Size16Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[16]));
        Size17Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[17]));
        Size18Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[18]));
        Size19Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[19]));
        Size20Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[20]));
        Size21Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[21]));
        Size22Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[22]));
        Size23Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[23]));
        Size24Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[24]));
        Size25Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[25]));
        Size26Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[26]));
        Size27Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[27]));
        Size28Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[28]));
        Size29Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[29]));
        Size30Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[30]));
        Size31Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[31]));
        Size32Editable := (Rec."Default Lot Line Type" = Rec."Default Lot Line Type"::"Size Run") and (TempBETFNSizesAssignedTotal.Get(Rec."Size Run", SizeSet[32]));
    end;

    /// <summary>
    /// Sets the style for the size fields based on the lot line type.
    /// </summary>
    local procedure SetStyle()
    begin
        Size1Style := 'Standard';
        Size2Style := 'Standard';
        Size3Style := 'Standard';
        Size4Style := 'Standard';
        Size5Style := 'Standard';
        Size6Style := 'Standard';
        Size7Style := 'Standard';
        Size8Style := 'Standard';
        Size9Style := 'Standard';
        Size10Style := 'Standard';
        Size11Style := 'Standard';
        Size12Style := 'Standard';
        Size13Style := 'Standard';
        Size14Style := 'Standard';
        Size15Style := 'Standard';
        Size16Style := 'Standard';
        Size17Style := 'Standard';
        Size18Style := 'Standard';
        Size19Style := 'Standard';
        Size20Style := 'Standard';
        Size21Style := 'Standard';
        Size22Style := 'Standard';
        Size23Style := 'Standard';
        Size24Style := 'Standard';
        Size25Style := 'Standard';
        Size26Style := 'Standard';
        Size27Style := 'Standard';
        Size28Style := 'Standard';
        Size29Style := 'Standard';
        Size30Style := 'Standard';
        Size31Style := 'Standard';
        Size32Style := 'Standard';

        case Rec."Default Lot Line Type" of
            Rec."Default Lot Line Type"::"Size Run Group":
                begin
                    Size1Style := 'Strong';
                    Size2Style := 'Strong';
                    Size3Style := 'Strong';
                    Size4Style := 'Strong';
                    Size5Style := 'Strong';
                    Size6Style := 'Strong';
                    Size7Style := 'Strong';
                    Size8Style := 'Strong';
                    Size9Style := 'Strong';
                    Size10Style := 'Strong';
                    Size11Style := 'Strong';
                    Size12Style := 'Strong';
                    Size13Style := 'Strong';
                    Size14Style := 'Strong';
                    Size15Style := 'Strong';
                    Size16Style := 'Strong';
                    Size17Style := 'Strong';
                    Size18Style := 'Strong';
                    Size19Style := 'Strong';
                    Size20Style := 'Strong';
                    Size21Style := 'Strong';
                    Size22Style := 'Strong';
                    Size23Style := 'Strong';
                    Size24Style := 'Strong';
                    Size25Style := 'Strong';
                    Size26Style := 'Strong';
                    Size27Style := 'Strong';
                    Size28Style := 'Strong';
                    Size29Style := 'Strong';
                    Size30Style := 'Strong';
                    Size31Style := 'Strong';
                    Size32Style := 'Strong';
                end;
        end;
    end;

    local procedure GenerateSizeCaptionsForSizeRun(StepType: Enum "Matrix Page Step Type")
    var
        i: Integer;
    begin
        TempBETFNSizesAssignedMatrix.Reset();
        if not TempBETFNSizesAssignedMatrix.IsEmpty() then
            TempBETFNSizesAssignedMatrix.DeleteAll();

        if PKFirstRecInCurrSetDictionary.ContainsKey(Rec."Default Lot Source Code") then
            PKFirstRecInCurrSet := PKFirstRecInCurrSetDictionary.Get(Rec."Default Lot Source Code");
        if CaptionRangeDictionary.ContainsKey(Rec."Default Lot Source Code") then
            CaptionRange := CaptionRangeDictionary.Get(Rec."Default Lot Source Code");
        if CurrentNoOfColumnsDictionary.ContainsKey(Rec."Default Lot Source Code") then
            CurrentNoOfColumns := CurrentNoOfColumnsDictionary.Get(Rec."Default Lot Source Code");

        TempBETFNSizesAssigned.Reset();
        TempBETFNSizesAssigned.SetCurrentKey("Size Run", Sequence, Size);
        DefaultLotHelper.GenerateSizeCaptionsForSizeRun(StepType,
                                                        TempBETFNSizesAssigned,
                                                        MatrixRecords,
                                                        SizeSet,
                                                        PKFirstRecInCurrSet,
                                                        CaptionRange,
                                                        CurrentNoOfColumns);

        if PKFirstRecInCurrSetDictionary.ContainsKey(Rec."Default Lot Source Code") then
            PKFirstRecInCurrSetDictionary.Set(Rec."Default Lot Source Code", PKFirstRecInCurrSet)
        else
            PKFirstRecInCurrSetDictionary.Add(Rec."Default Lot Source Code", PKFirstRecInCurrSet);

        if CaptionRangeDictionary.ContainsKey(Rec."Default Lot Source Code") then
            CaptionRangeDictionary.Set(Rec."Default Lot Source Code", CaptionRange)
        else
            CaptionRangeDictionary.Add(Rec."Default Lot Source Code", CaptionRange);

        if CurrentNoOfColumnsDictionary.ContainsKey(Rec."Default Lot Source Code") then
            CurrentNoOfColumnsDictionary.Set(Rec."Default Lot Source Code", CurrentNoOfColumns)
        else
            CurrentNoOfColumnsDictionary.Add(Rec."Default Lot Source Code", CurrentNoOfColumns);

        for i := 1 to CurrentNoOfColumns do begin
            TempBETFNSizesAssigned.Get(Rec."Default Lot Source Code", SizeSet[i]);

            TempBETFNSizesAssignedMatrix.Init();
            TempBETFNSizesAssignedMatrix := TempBETFNSizesAssigned;
            TempBETFNSizesAssignedMatrix.Insert();
        end;
    end;

    var
        TempBETFNSizesAssigned: Record "BET FN Sizes Assigned" temporary;
        TempBETFNSizesAssignedTotal: Record "BET FN Sizes Assigned" temporary;
        TempBETFNSizesAssignedMatrix: Record "BET FN Sizes Assigned" temporary;
        MatrixRecords: array[32] of Record "BET FN Sizes Assigned";
        DefaultLotHelper: Codeunit "Default Lot Helper";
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
        ValueSet: array[32] of Text;
        SizeSet: array[32] of Text[10];


}
