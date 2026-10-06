namespace BeTerna.Fashion.Purchase.OrderMatrix.Document;

using BeTerna.Fashion.Inventory.Lot.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Implementation;
using BeTerna.Fashion.Purchase.OrderMatrix.Interface.DistributeByWeightStep;
using BeTerna.Fashion.Purchase.OrderMatrix.Utility;
using Microsoft.Foundation.Enums;
using System.Diagnostics;
using System.Security.User;

page 5618863 "Purch Order Item Lot Matrix"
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
        tabledata "Purch Matrix Line" = r,
        tabledata "User Setup" = r;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                FreezeColumn = "Total Qty.";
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
                field(Colour; Rec.Colour)
                {
                    Editable = false;
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    Editable = false;
                    StyleExpr = this.StyleCellDataGeneralInformation;
                    HideValue = this.HideGeneralInformation;
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    Editable = false;
                    StyleExpr = this.StyleCellDataGeneralInformation;
                    HideValue = this.HideGeneralInformation;
                }
                field("Direct Shipment"; Rec."Direct Shipment")
                {
                    Editable = Rec."Line Type" = Rec."Line Type"::Location;

                    trigger OnValidate()
                    begin
                        this.ChangeMatrixLineData(Rec);
                    end;
                }
                field("Location Ranking"; Rec."Location Ranking")
                {
                    Editable = (Rec."Line Type" = Rec."Line Type"::Location) and this.LocationRankingVisible;
                    Visible = this.LocationRankingVisible;

                    trigger OnValidate()
                    begin
                        //if Rec."Location Ranking" <> xRec."Location Ranking" then
                        //    this.PurchaseOrderMatrixMgt.ClearDistributionDataForItemLots(this.TempPurchMatrixHeader, ItemLotCode, this.TempPurchaseOrderMatrixEntry);

                        this.ChangeMatrixLineData(Rec);
                        CurrPage.Update(false);
                    end;
                }

                field("Total Qty."; ValueSet[33])
                {
                    Caption = 'Total';
                    ToolTip = 'Specifies Total Quantity.';
                    Width = 5;
                    DecimalPlaces = 0 : 5;
                    BlankZero = true;
                    Editable = false;
                    AutoFormatType = 10;
                    AutoFormatExpression = '<Precision,0:5><Standard Format,1>';
                    StyleExpr = this.StyleCellDataGeneralInformation;
                }
                field(ItemLot1; ValueSet[1])
                {
                    CaptionClass = GetCaptionClassValue(1);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[1], ValueSet[1]);
                    end;
                }
                field(ItemLot2; ValueSet[2])
                {
                    CaptionClass = GetCaptionClassValue(2);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[2], ValueSet[2]);
                    end;
                }
                field(ItemLot3; ValueSet[3])
                {
                    CaptionClass = GetCaptionClassValue(3);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[3], ValueSet[3]);
                    end;
                }
                field(ItemLot4; ValueSet[4])
                {
                    CaptionClass = GetCaptionClassValue(4);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[4], ValueSet[4]);
                    end;
                }
                field(ItemLot5; ValueSet[5])
                {
                    CaptionClass = GetCaptionClassValue(5);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[5], ValueSet[5]);
                    end;
                }
                field(ItemLot6; ValueSet[6])
                {
                    CaptionClass = GetCaptionClassValue(6);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[6], ValueSet[6]);
                    end;
                }
                field(ItemLot7; ValueSet[7])
                {
                    CaptionClass = GetCaptionClassValue(7);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[7], ValueSet[7]);
                    end;
                }
                field(ItemLot8; ValueSet[8])
                {
                    CaptionClass = GetCaptionClassValue(8);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[8], ValueSet[8]);
                    end;
                }
                field(ItemLot9; ValueSet[9])
                {
                    CaptionClass = GetCaptionClassValue(9);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[9], ValueSet[9]);
                    end;
                }
                field(ItemLot10; ValueSet[10])
                {
                    CaptionClass = GetCaptionClassValue(10);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[10], ValueSet[10]);
                    end;

                }
                field(ItemLot11; ValueSet[11])
                {
                    CaptionClass = GetCaptionClassValue(11);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[11], ValueSet[11]);
                    end;
                }
                field(ItemLot12; ValueSet[12])
                {
                    CaptionClass = GetCaptionClassValue(12);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[12], ValueSet[12]);
                    end;
                }
                field(ItemLot13; ValueSet[13])
                {
                    CaptionClass = GetCaptionClassValue(13);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[13], ValueSet[13]);
                    end;
                }
                field(ItemLot14; ValueSet[14])
                {
                    CaptionClass = GetCaptionClassValue(14);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[14], ValueSet[14]);
                    end;
                }
                field(ItemLot15; ValueSet[15])
                {
                    CaptionClass = GetCaptionClassValue(15);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[15], ValueSet[15]);
                    end;
                }
                field(ItemLot16; ValueSet[16])
                {
                    CaptionClass = GetCaptionClassValue(16);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[16], ValueSet[16]);
                    end;
                }
                field(ItemLot17; ValueSet[17])
                {
                    CaptionClass = GetCaptionClassValue(17);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[17], ValueSet[17]);
                    end;
                }
                field(ItemLot18; ValueSet[18])
                {
                    CaptionClass = GetCaptionClassValue(18);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[18], ValueSet[18]);
                    end;
                }
                field(ItemLot19; ValueSet[19])
                {
                    CaptionClass = GetCaptionClassValue(19);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[19], ValueSet[19]);
                    end;
                }
                field(ItemLot20; ValueSet[20])
                {
                    CaptionClass = GetCaptionClassValue(20);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[20], ValueSet[20]);
                    end;
                }
                field(ItemLot21; ValueSet[21])
                {
                    CaptionClass = GetCaptionClassValue(21);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[21], ValueSet[21]);
                    end;
                }
                field(ItemLot22; ValueSet[22])
                {
                    CaptionClass = GetCaptionClassValue(22);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[22], ValueSet[22]);
                    end;
                }
                field(ItemLot23; ValueSet[23])
                {
                    CaptionClass = GetCaptionClassValue(23);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[23], ValueSet[23]);
                    end;
                }
                field(ItemLot24; ValueSet[24])
                {
                    CaptionClass = GetCaptionClassValue(24);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[24], ValueSet[24]);
                    end;
                }
                field(ItemLot25; ValueSet[25])
                {
                    CaptionClass = GetCaptionClassValue(25);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[25], ValueSet[25]);
                    end;
                }
                field(ItemLot26; ValueSet[26])
                {
                    CaptionClass = GetCaptionClassValue(26);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[26], ValueSet[26]);
                    end;
                }
                field(ItemLot27; ValueSet[27])
                {
                    CaptionClass = GetCaptionClassValue(27);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[27], ValueSet[27]);
                    end;
                }
                field(ItemLot28; ValueSet[28])
                {
                    CaptionClass = GetCaptionClassValue(28);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[28], ValueSet[28]);
                    end;
                }
                field(ItemLot29; ValueSet[29])
                {
                    CaptionClass = GetCaptionClassValue(29);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[29], ValueSet[29]);
                    end;
                }
                field(ItemLot30; ValueSet[30])
                {
                    CaptionClass = GetCaptionClassValue(30);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[30], ValueSet[30]);
                    end;
                }
                field(ItemLot31; ValueSet[31])
                {
                    CaptionClass = GetCaptionClassValue(31);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[31], ValueSet[31]);
                    end;
                }
                field(ItemLot32; ValueSet[32])
                {
                    CaptionClass = GetCaptionClassValue(32);
                    ToolTip = 'Specifies the Item Lot Code.';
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
                        SaveValueFromMatrix(ItemLotCodes[32], ValueSet[32]);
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
                Enabled = (CurrStartItemLotSequence > 1);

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
                Enabled = (CurrStartItemLotSequence > 1);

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
                Enabled = (CurrEndItemLotSequence < MaxItemLotSequence);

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
                Enabled = (CurrEndItemLotSequence < MaxItemLotSequence);

                trigger OnAction()
                begin
                    this.GenerateSizeCaptionsForSizeRun("Matrix Page Step Type"::Next);
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        GetItemLotCodes();
    end;

    trigger OnAfterGetRecord()
    begin
        this.SetStyle();
        this.SetEditable();
        this.SetVisible();
        this.SetHideValue();
        this.GetItemLotCodes();
        this.PurchaseOrderMatrixItemLot.CalculatePurchaseOrderMatrixValues(Rec, ItemLotCodes, TempPurchaseOrderMatrixEntry, ValueSet);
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
        this.CurrStartItemLotSequence := 1;
        this.CurrEndItemLotSequence := this.MaxColumnCount;
    end;

    internal procedure SetPurchMatrixHeaderTable(var PurchMatrixHeader: Record "Purch Matrix Header")
    var
        PurchMatrixColourChanged: Boolean;
    begin
        PurchMatrixColourChanged := TempPurchMatrixHeader.Colour <> PurchMatrixHeader.Colour;
        TempPurchMatrixHeader.Copy(PurchMatrixHeader, true);

        if not PurchMatrixColourChanged then
            exit;

        // reset shift
        this.CurrStartItemLotSequence := 1;
        this.CurrEndItemLotSequence := this.MaxColumnCount;
        this.GetMaxItemLot(Rec);
        //CurrPage.Update(false);
    end;

    internal procedure ShareTables(var PurchMatrixLine: Record "Purch Matrix Line"; var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry"; var BETFNLotLine: Record "BET FN Lot Line"; var ChangeLogEntry: Record "Change Log Entry")
    begin
        PurchMatrixLine.Reset();
        Rec.Copy(PurchMatrixLine, true);

        BETFNLotLine.Reset();
        TempBETFNLotLine.Copy(BETFNLotLine, true);

        PurchaseOrderMatrixEntry.Reset();
        TempPurchaseOrderMatrixEntry.Copy(PurchaseOrderMatrixEntry, true);

        TempChangeLogEntry.Reset();
        ChangeLogEntry.Copy(TempChangeLogEntry, true);

        this.MaxItemLotSequence := this.GetMaxItemLot(Rec);
    end;

    internal procedure SetChangeLog(var ChangeLogEntry: Record "Change Log Entry")
    begin
        ChangeLogEntry.Reset();
        TempChangeLogEntry.Copy(ChangeLogEntry, true);
    end;

    local procedure GetItemLotCodes()
    var
        i: Integer;
    begin
        Clear(ItemLotCodes);

        TempBETFNLotLine.Reset();
        TempBETFNLotLine.SetRange("Size Line No.", this.CurrStartItemLotSequence, this.CurrEndItemLotSequence);
        TempBETFNLotLine.SetRange(Colour, Rec.Colour);
        TempBETFNLotLine.SetRange("Size Run", Rec."Size Run");
        if TempBETFNLotLine.FindSet(false) then
            repeat
                i += 1;
                ItemLotCodes[i] := TempBETFNLotLine."Lot Code";
            until (TempBETFNLotLine.Next() = 0) or (i = ArrayLen(ItemLotCodes));
    end;

    local procedure GetMaxItemLot(PurchMatrixLine: Record "Purch Matrix Line"): Integer
    begin
        this.TempBETFNLotLine.Reset();
        this.TempBETFNLotLine.SetCurrentKey("Size Line No.");
        this.TempBETFNLotLine.SetRange(Colour, PurchMatrixLine.Colour);
        this.TempBETFNLotLine.SetRange("Size Run", PurchMatrixLine."Size Run");
        if this.TempBETFNLotLine.FindLast() then
            exit(this.TempBETFNLotLine."Size Line No.");

        exit(0);
    end;

    local procedure GenerateSizeCaptionsForSizeRun(StepType: Enum "Matrix Page Step Type")
    var
        PurchSizeMatrixShiftMgt: Codeunit "Purch Order Matrix Shift Mgt";
    begin
        if PurchSizeMatrixShiftMgt.GenerateSizeCaptionsForSizeRun(StepType, this.MaxColumnCount, this.CurrStartItemLotSequence, this.CurrEndItemLotSequence, MaxItemLotSequence) then
            CurrPage.Update(false);
    end;

    local procedure GetCaptionClassValue(Column: Integer): Text
    begin
        if ItemLotCodes[Column] = '' then
            exit(' ')
        else
            exit(ItemLotCodes[Column]);
    end;

    local procedure SaveValueFromMatrix(ItemLotCode: Code[10]; Value: Decimal)
    var
        POMErrorHelper: Codeunit "POM Error Helper";
    begin
        if not this.TempPurchMatrixHeader.Find('=') then
            POMErrorHelper.ThrowPurchMatrixHeaderNotLoadedError();

        if (Rec."Line Type" = Rec."Line Type"::"Quantity (Total)") and (this.TempPurchMatrixHeader."Distribution Direction" = this.TempPurchMatrixHeader."Distribution Direction"::"Top Down") then
            this.PurchaseOrderMatrixMgt.ClearDistributionDataForItemLots(this.TempPurchMatrixHeader, TempBETFNLotLine, ItemLotCode, this.TempPurchaseOrderMatrixEntry);

        PurchaseOrderMatrixItemLot.SaveValueFromMatrix(this.TempPurchMatrixHeader, Rec, ItemLotCode, Value, TempPurchaseOrderMatrixEntry);
        PurchaseOrderMatrixMgt.WriteChangelog(TempChangeLogEntry);
        CurrPage.Update(false);
    end;

    local procedure ChangeMatrixLineData(var PurchMatrixLine: Record "Purch Matrix Line")
    begin
        PurchaseOrderMatrixItemLot.UpdatePurchMatrixEntries(PurchMatrixLine, TempPurchaseOrderMatrixEntry);
        PurchaseOrderMatrixMgt.WriteChangelog(TempChangeLogEntry);
    end;

    local procedure SetEditable()
    var
        Idx: Integer;
        EditableCellData: array[32] of Boolean;
    begin
        for Idx := 1 to 32 do
            if this.TempPurchMatrixHeader."Distribution Direction" = this.TempPurchMatrixHeader."Distribution Direction"::"Top Down" then
                EditableCellData[Idx] := (Rec."Line Type" = Rec."Line Type"::"Quantity (Total)") and (ItemLotCodes[Idx] <> '') and (Idx <= this.MaxColumnCount)
            else
                EditableCellData[Idx] := (Rec."Line Type" = Rec."Line Type"::Location) and (ItemLotCodes[Idx] <> '') and (Idx <= this.MaxColumnCount);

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
            VisibleCellData[Idx] := (ItemLotCodes[Idx] <> '') and (Idx <= this.MaxColumnCount);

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
    end;

    local procedure SetStyle()
    begin
        StyleCellData := StyleCellData::None;

        case Rec."Line Type" of
            Rec."Line Type"::"Quantity (Total)":
                this.StyleCellData := StyleCellData::Strong;

            Rec."Line Type"::"Distribution Hold", Rec."Line Type"::"Quantity to Distribute":
                this.StyleCellData := StyleCellData::StandardAccent;

            Rec."Line Type"::"Distribution Remainder":
                this.StyleCellData := StyleCellData::StrongAccent;
        end;

        this.StyleCellData1 := Format(StyleCellData);
        this.StyleCellData2 := Format(StyleCellData);
        this.StyleCellData3 := Format(StyleCellData);
        this.StyleCellData4 := Format(StyleCellData);
        this.StyleCellData5 := Format(StyleCellData);
        this.StyleCellData6 := Format(StyleCellData);
        this.StyleCellData7 := Format(StyleCellData);
        this.StyleCellData8 := Format(StyleCellData);
        this.StyleCellData9 := Format(StyleCellData);
        this.StyleCellData10 := Format(StyleCellData);
        this.StyleCellData11 := Format(StyleCellData);
        this.StyleCellData12 := Format(StyleCellData);
        this.StyleCellData13 := Format(StyleCellData);
        this.StyleCellData14 := Format(StyleCellData);
        this.StyleCellData15 := Format(StyleCellData);
        this.StyleCellData16 := Format(StyleCellData);
        this.StyleCellData17 := Format(StyleCellData);
        this.StyleCellData18 := Format(StyleCellData);
        this.StyleCellData19 := Format(StyleCellData);
        this.StyleCellData20 := Format(StyleCellData);
        this.StyleCellData21 := Format(StyleCellData);
        this.StyleCellData22 := Format(StyleCellData);
        this.StyleCellData23 := Format(StyleCellData);
        this.StyleCellData24 := Format(StyleCellData);
        this.StyleCellData25 := Format(StyleCellData);
        this.StyleCellData26 := Format(StyleCellData);
        this.StyleCellData27 := Format(StyleCellData);
        this.StyleCellData28 := Format(StyleCellData);
        this.StyleCellData29 := Format(StyleCellData);
        this.StyleCellData30 := Format(StyleCellData);
        this.StyleCellData31 := Format(StyleCellData);
        this.StyleCellData32 := Format(StyleCellData);
        this.StyleCellData33 := Format(StyleCellData);
        this.StyleCellDataGeneralInformation := Format(StyleCellData);
    end;

    local procedure SetHideValue()
    begin
        HideGeneralInformation := Rec."Line Type" in [Rec."Line Type"::Location,
                                                                  Rec."Line Type"::"Distribution Hold",
                                                                  Rec."Line Type"::"Distribution Remainder",
                                                                  Rec."Line Type"::"Quantity to Distribute"];
    end;

    internal procedure Distribute(DistributeByWeightStep: Enum "Distribute By Weight Step")
    var
        POMErrorHelper: Codeunit "POM Error Helper";
    begin
        if not this.TempPurchMatrixHeader.Find('=') then
            POMErrorHelper.ThrowPurchMatrixHeaderNotLoadedError();
        Clear(PurchaseOrderMatrixMgt);
        PurchaseOrderMatrixMgt.Distribute(this.TempPurchMatrixHeader, Rec, this.TempBETFNLotLine, this.TempPurchaseOrderMatrixEntry, DistributeByWeightStep);
        CurrPage.Update(false);
    end;

    internal procedure CopyLocationToLocations()
    var
        POMErrorHelper: Codeunit "POM Error Helper";
    begin
        if not this.TempPurchMatrixHeader.Find('=') then
            POMErrorHelper.ThrowPurchMatrixHeaderNotLoadedError();

        Clear(PurchaseOrderMatrixItemLot);
        PurchaseOrderMatrixItemLot.SelectLocationsAndStartCopy(this.TempPurchMatrixHeader, Rec, this.TempBETFNLotLine, this.TempPurchaseOrderMatrixEntry);
    end;

    internal procedure CopyColourToColours()
    var
        POMErrorHelper: Codeunit "POM Error Helper";
    begin
        if not this.TempPurchMatrixHeader.Find('=') then
            POMErrorHelper.ThrowPurchMatrixHeaderNotLoadedError();

        Clear(PurchaseOrderMatrixItemLot);
        PurchaseOrderMatrixItemLot.SelectColoursAssignedAndStartCopy(this.TempPurchMatrixHeader, Rec, this.TempBETFNLotLine, this.TempPurchaseOrderMatrixEntry);
    end;

    protected var
        TempBETFNLotLine: Record "BET FN Lot Line" temporary;
        TempPurchMatrixHeader: Record "Purch Matrix Header" temporary;
        TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary;
        TempChangeLogEntry: Record "Change Log Entry" temporary;
        PurchaseOrderMatrixItemLot: Codeunit "Purch Order Matrix Item Lot";
        PurchaseOrderMatrixMgt: Codeunit "Purchase Order Matrix Mgt";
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
        ItemLotCodes: array[32] of Code[10];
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
        CurrStartItemLotSequence: Integer;
        CurrEndItemLotSequence: Integer;
        MaxItemLotSequence: Integer;

}
