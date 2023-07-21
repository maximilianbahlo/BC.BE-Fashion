/// <summary>
/// 
/// 
/// Modules: [item-avail-matrix]
/// </summary>
page 5232545 "BET FN Item Availability Mtx"
{
    // BEDAV   FD  29.04.16 Colour_P Code10 -> Code35
    // beterna ROP 12.06.18 - #1141, Field 21..Field 40
    // beterna CLI 17.10.2018 - #1222: Variablennamen und Verwendung geändert:
    //                             - "Total QuantityAttention" -> TotalQuantityAttention_G

    Caption = 'Item Availability Matrix';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Worksheet;
    SourceTable = "BET FN Whole Sale Availability";
    SourceTableView = SORTING("Line No.");
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Item No. Filter"; ItemNoFilter_G)
                {
                    ApplicationArea = All;
                    Caption = 'Item No. Filter';
                    ToolTip = 'Specifies the Item No. Filter.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemList_LP: Page "Item List";
                    begin
                        ItemList_LP.LookupMode(true);
                        if not (ItemList_LP.RunModal() = Action::LookupOK) then
                            exit(false)
                        else
                            Text := ItemList_LP.GetSelectionFilter();
                        exit(true);
                    end;

                    trigger OnValidate()
                    begin
                        ItemNoFilterGOnAfterValidate();
                    end;
                }
                field("Item No.2 Filter"; ItemNo2Filter_G)
                {
                    ApplicationArea = All;
                    Caption = 'Item No. 2 Filter';
                    ToolTip = 'Specifies the Item No. 2 Filter.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemLookup: Page "Item Lookup";
                    begin
                        ItemLookup.LookupMode(true);
                        if not (ItemLookup.RunModal() = Action::LookupOK) then
                            exit(false)
                        else
                            Text := ItemLookup.BETFN_GetSelectionFilterItemNo2();
                        exit(true);
                    end;

                    trigger OnValidate()
                    begin
                        ItemNo2FilterGOnAfterValidate();
                    end;
                }
                field("Colour Filter"; ColourFilter_G)
                {
                    ApplicationArea = All;
                    Caption = 'Colour Filter';
                    ToolTip = 'Specifies the Colour Filter.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ColoursAssigned_LT: Record "BET FN Colours Assigned";
                    begin
                        ColoursAssigned_LT.Reset();
                        ColoursAssigned_LT.SetFilter("Item No.", Rec.GetFilter("Item No. Filter"));
                        if Page.RunModal(0, ColoursAssigned_LT) = Action::LookupOK then begin
                            if ColourFilter_G = '' then
                                ColourFilter_G := ColoursAssigned_LT."Colour Code"
                            else
                                ColourFilter_G := ColourFilter_G + '|' + ColoursAssigned_LT."Colour Code";

                            //FN ROP 13.06.18...
                            Text := ColourFilter_G;
                            ColourFilterGOnAfterValidate();
                            exit(true);
                            // ...FN ROP 13.06.18

                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ColourFilterGOnAfterValidate();
                    end;
                }
                field("Size Run Filter"; SizeRunFilter_G)
                {
                    ApplicationArea = All;
                    Caption = 'Size Run Filter';
                    ToolTip = 'Specifies the Size Run Filter.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
                    begin
                        SizeRunsAssigned_LT.Reset();
                        SizeRunsAssigned_LT.SetCurrentKey("Item No.");
                        SizeRunsAssigned_LT.SetFilter("Item No.", Rec.GetFilter("Item No. Filter"));
                        if Page.RunModal(0, SizeRunsAssigned_LT) = Action::LookupOK then begin
                            if SizeRunFilter_G = '' then
                                SizeRunFilter_G := SizeRunsAssigned_LT."Size Run"
                            else
                                SizeRunFilter_G := SizeRunFilter_G + '|' + SizeRunsAssigned_LT."Size Run";

                            //FN ROP 13.06.18...
                            Text := SizeRunFilter_G;
                            SizeRunFilterGOnAfterValidate();
                            exit(true);
                            // ...FN ROP 13.06.18

                        end else
                            exit(false);
                    end;

                    trigger OnValidate()
                    begin
                        SizeRunFilterGOnAfterValidate();
                    end;
                }
                field("Location Code"; LocationCode_G)
                {
                    ApplicationArea = All;
                    Caption = 'Location Code';
                    TableRelation = Location;
                    ToolTip = 'Specifies the Location Code.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        LocationList_LP: Page "Location List";
                    begin
                        LocationList_LP.LookupMode(true);
                        if not (LocationList_LP.RunModal() = Action::LookupOK) then
                            exit(false)
                        else
                            Text := LocationList_LP.GetSelectionFilter();
                        exit(true);
                    end;

                    trigger OnValidate()
                    begin
                        LocationCodeGOnAfterValidate();
                    end;
                }
                field(AllColours; ShowAllColours_G)
                {
                    ApplicationArea = All;
                    Caption = 'All colours (else act. colour season)';
                    ToolTip = 'Specifies all colours (else act. colour season).';

                    trigger OnValidate()
                    begin
                        ShowAllColoursGOnAfterValidate();
                    end;
                }
            }
            repeater(Control5079235)
            {
                Editable = false;
                ShowCaption = false;
                field("Loc. Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the Item No.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Caption = 'Item Description';
                    ToolTip = 'Specifies the Item Description.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Caption = 'Colour Code';
                    ToolTip = 'Specifies the Colour.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Caption = 'Colour Description';
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Caption = 'Size Run Code';
                    ToolTip = 'Specifies the Size Run.';
                }
                field(DateCol; Rec.Date)
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the Date.';

                }
                field(WeekCol; Week_G)
                {
                    ApplicationArea = All;
                    Caption = 'Week';
                    ToolTip = 'Specifies the Week.';

                }
                field(Text; Rec.Text)
                {
                    ApplicationArea = All;
                    Caption = 'Text';
                    Editable = false;
                    ToolTip = 'Specifies the Text.';
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    ApplicationArea = All;
                    BlankZero = true;
                    Caption = 'Total Quantity';
                    Style = Attention;
                    StyleExpr = TotalQuantityAttention_G;
                    ToolTip = 'Specifies the Total Quantity.';
                }
                field("Field 1"; Rec."Field 1")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[1];
                    Style = Attention;
                    StyleExpr = FieldAttention1_G;
                    ToolTip = 'Specifies the Field 1.';
                }
                field("Field 2"; Rec."Field 2")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[2];
                    Style = Attention;
                    StyleExpr = FieldAttention2_G;
                    ToolTip = 'Specifies the Field 2.';
                }
                field("Field 3"; Rec."Field 3")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[3];
                    Style = Attention;
                    StyleExpr = FieldAttention3_G;
                    ToolTip = 'Specifies the Field 3.';
                }
                field("Field 4"; Rec."Field 4")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[4];
                    Style = Attention;
                    StyleExpr = FieldAttention4_G;
                    ToolTip = 'Specifies the Field 4.';
                }
                field("Field 5"; Rec."Field 5")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[5];
                    Style = Attention;
                    StyleExpr = FieldAttention5_G;
                    ToolTip = 'Specifies the Field 5.';
                }
                field("Field 6"; Rec."Field 6")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[6];
                    Style = Attention;
                    StyleExpr = FieldAttention6_G;
                    ToolTip = 'Specifies the Field 6.';
                }
                field("Field 7"; Rec."Field 7")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[7];
                    Style = Attention;
                    StyleExpr = FieldAttention7_G;
                    ToolTip = 'Specifies the Field 7.';
                }
                field("Field 8"; Rec."Field 8")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[8];
                    Style = Attention;
                    StyleExpr = FieldAttention8_G;
                    ToolTip = 'Specifies the Field 8.';
                }
                field("Field 9"; Rec."Field 9")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[9];
                    Style = Attention;
                    StyleExpr = FieldAttention9_G;
                    ToolTip = 'Specifies the Field 9.';
                }
                field("Field 10"; Rec."Field 10")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[10];
                    Style = Attention;
                    StyleExpr = FieldAttention10_G;
                    ToolTip = 'Specifies the Field 10.';
                }
                field("Field 11"; Rec."Field 11")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[11];
                    Style = Attention;
                    StyleExpr = FieldAttention11_G;
                    ToolTip = 'Specifies the Field 11.';
                }
                field("Field 12"; Rec."Field 12")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[12];
                    Style = Attention;
                    StyleExpr = FieldAttention12_G;
                    ToolTip = 'Specifies the Field 12.';
                }
                field("Field 13"; Rec."Field 13")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[13];
                    Style = Attention;
                    StyleExpr = FieldAttention13_G;
                    ToolTip = 'Specifies the Field 13.';
                }
                field("Field 14"; Rec."Field 14")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[14];
                    Style = Attention;
                    StyleExpr = FieldAttention14_G;
                    ToolTip = 'Specifies the Field 14.';
                }
                field("Field 15"; Rec."Field 15")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[15];
                    Style = Attention;
                    StyleExpr = FieldAttention15_G;
                    ToolTip = 'Specifies the Field 15.';
                }
                field("Field 16"; Rec."Field 16")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[16];
                    Style = Attention;
                    StyleExpr = FieldAttention16_G;
                    ToolTip = 'Specifies the Field 16.';
                }
                field("Field 17"; Rec."Field 17")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[17];
                    Style = Attention;
                    StyleExpr = FieldAttention17_G;
                    ToolTip = 'Specifies the Field 17.';
                }
                field("Field 18"; Rec."Field 18")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[18];
                    Style = Attention;
                    StyleExpr = FieldAttention18_G;
                    ToolTip = 'Specifies the Field 18.';
                }
                field("Field 19"; Rec."Field 19")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[19];
                    Style = Attention;
                    StyleExpr = FieldAttention19_G;
                    ToolTip = 'Specifies the Field 19.';
                }
                field("Field 20"; Rec."Field 20")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[20];
                    Style = Attention;
                    StyleExpr = FieldAttention20_G;
                    ToolTip = 'Specifies the Field 20.';
                }
                field("Field 21"; Rec."Field 21")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[21];
                    Style = Attention;
                    StyleExpr = FieldAttention21_G;
                    ToolTip = 'Specifies the Field 21.';
                }
                field("Field 22"; Rec."Field 22")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[22];
                    Style = Attention;
                    StyleExpr = FieldAttention22_G;
                    ToolTip = 'Specifies the Field 22.';
                }
                field("Field 23"; Rec."Field 23")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[23];
                    Style = Attention;
                    StyleExpr = FieldAttention23_G;
                    ToolTip = 'Specifies the Field 23.';
                }
                field("Field 24"; Rec."Field 24")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[24];
                    Style = Attention;
                    StyleExpr = FieldAttention24_G;
                    ToolTip = 'Specifies the Field 24.';
                }
                field("Field 25"; Rec."Field 25")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[25];
                    Style = Attention;
                    StyleExpr = FieldAttention25_G;
                    ToolTip = 'Specifies the Field 25.';
                }
                field("Field 26"; Rec."Field 26")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[26];
                    Style = Attention;
                    StyleExpr = FieldAttention26_G;
                    ToolTip = 'Specifies the Field 26.';
                }
                field("Field 27"; Rec."Field 27")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[27];
                    Style = Attention;
                    StyleExpr = FieldAttention27_G;
                    ToolTip = 'Specifies the Field 27.';
                }
                field("Field 28"; Rec."Field 28")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[28];
                    Style = Attention;
                    StyleExpr = FieldAttention28_G;
                    ToolTip = 'Specifies the Field 28.';
                }
                field("Field 29"; Rec."Field 29")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[29];
                    Style = Attention;
                    StyleExpr = FieldAttention29_G;
                    ToolTip = 'Specifies the Field 29.';
                }
                field("Field 30"; Rec."Field 30")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[30];
                    Style = Attention;
                    StyleExpr = FieldAttention30_G;
                    ToolTip = 'Specifies the Field 30.';
                }
                field("Field 31"; Rec."Field 31")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[31];
                    Style = Attention;
                    StyleExpr = FieldAttention31_G;
                    ToolTip = 'Specifies the Field 31.';
                }
                field("Field 32"; Rec."Field 32")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[32];
                    Style = Attention;
                    StyleExpr = FieldAttention32_G;
                    ToolTip = 'Specifies the Field 32.';
                }
                field("Field 33"; Rec."Field 33")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[33];
                    Style = Attention;
                    StyleExpr = FieldAttention33_G;
                    ToolTip = 'Specifies the Field 33.';
                }
                field("Field 34"; Rec."Field 34")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[34];
                    Style = Attention;
                    StyleExpr = FieldAttention34_G;
                    ToolTip = 'Specifies the Field 34.';
                }
                field("Field 35"; Rec."Field 35")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[35];
                    Style = Attention;
                    StyleExpr = FieldAttention35_G;
                    ToolTip = 'Specifies the Field 35.';
                }
                field("Field 36"; Rec."Field 36")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[36];
                    Style = Attention;
                    StyleExpr = FieldAttention36_G;
                    ToolTip = 'Specifies the Field 36.';
                }
                field("Field 37"; Rec."Field 37")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[37];
                    Style = Attention;
                    StyleExpr = FieldAttention37_G;
                    ToolTip = 'Specifies the Field 37.';
                }
                field("Field 38"; Rec."Field 38")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[38];
                    Style = Attention;
                    StyleExpr = FieldAttention38_G;
                    ToolTip = 'Specifies the Field 38.';
                }
                field("Field 39"; Rec."Field 39")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[39];
                    Style = Attention;
                    StyleExpr = FieldAttention39_G;
                    ToolTip = 'Specifies the Field 39.';
                }
                field("Field 40"; Rec."Field 40")
                {
                    ApplicationArea = All;
                    CaptionClass = SizeCaption_G[40];
                    Style = Attention;
                    StyleExpr = FieldAttention40_G;
                    ToolTip = 'Specifies the Field 40.';
                }
            }
        }
        area(factboxes)
        {
            part(Control5079203; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
            part(Control5079202; "Item Replenishment FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(FnBtn)
            {
                Caption = 'Functions';
                action(Calculate)
                {
                    ApplicationArea = All;
                    Caption = 'Calculate';
                    Image = Refresh;
                    ShortCutKey = 'F7';
                    ToolTip = 'Calculate';

                    trigger OnAction()
                    begin
                        CallCalculation();
                    end;
                }
                action("Inventory Matrix")
                {
                    ApplicationArea = All;
                    Caption = 'Inventory Matrix';
                    Image = ShowMatrix;
                    ToolTip = 'Inventory Matrix';

                    trigger OnAction()
                    var
                        InventoryMatrix_LP: Page "BET FN Inventory Matrix";
                    begin
                        Clear(InventoryMatrix_LP);
                        InventoryMatrix_LP.SetItemNoFilter(Rec."Item No.");
                        InventoryMatrix_LP.SetColourFilter(Rec.Colour);
                        InventoryMatrix_LP.SetLocationFilter(Rec."Location Code");
                        InventoryMatrix_LP.SetSizeRunFilter(Rec."Size Run");
                        // if IsServiceTier then
                        //     InventoryMatrix_LP.Run
                        // else
                        InventoryMatrix_LP.RunModal();
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Calculate_Promoted; Calculate)
                {
                }
                actionref("Inventory Matrix_Promoted"; "Inventory Matrix")
                {
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        TempWholeSaleAvailability_GTT.Reset();

        if not Rec."Date horizontal" then begin
            TempWholeSaleAvailability_GTT.SetRange("Item No.", Rec."Item No.");
            TempWholeSaleAvailability_GTT.SetRange(Colour, Rec.Colour);
            TempWholeSaleAvailability_GTT.SetRange("Size Run", Rec."Size Run");
        end;

        TempWholeSaleAvailability_GTT.SetRange("Line Type", Rec."Line Type"::Size);
        if TempWholeSaleAvailability_GTT.Find('-') then
            ShowSize(TempWholeSaleAvailability_GTT)
        else
            Clear(SizeCaption_G);
    end;

    trigger OnAfterGetRecord()
    var
        CWLbl: Label 'CW';
    begin
        if Rec.Date = 0D then
            Week_G := ''
        else
            Week_G := CWLbl + ' ' + Format(Date2DWY(Rec.Date, 2));

        TotalQuantityOnFormat(Format(Rec."Total Quantity"));
        Field1_OnFormat(Format(Rec."Field 1"));
        Field2_OnFormat(Format(Rec."Field 2"));
        Field3_OnFormat(Format(Rec."Field 3"));
        Field4_OnFormat(Format(Rec."Field 4"));
        Field5_OnFormat(Format(Rec."Field 5"));
        Field6_OnFormat(Format(Rec."Field 6"));
        Field7_OnFormat(Format(Rec."Field 7"));
        Field8_OnFormat(Format(Rec."Field 8"));
        Field9_OnFormat(Format(Rec."Field 9"));
        Field10_OnFormat(Format(Rec."Field 10"));
        Field11_OnFormat(Format(Rec."Field 11"));
        Field12_OnFormat(Format(Rec."Field 12"));
        Field13_OnFormat(Format(Rec."Field 13"));
        Field14_OnFormat(Format(Rec."Field 14"));
        Field15_OnFormat(Format(Rec."Field 15"));
        Field16_OnFormat(Format(Rec."Field 16"));
        Field17_OnFormat(Format(Rec."Field 17"));
        Field18_OnFormat(Format(Rec."Field 18"));
        Field19_OnFormat(Format(Rec."Field 19"));
        Field20_OnFormat(Format(Rec."Field 20"));

        //FN ROP 12.06.18...
        Field21_OnFormat(Format(Rec."Field 21"));
        Field22_OnFormat(Format(Rec."Field 22"));
        Field23_OnFormat(Format(Rec."Field 23"));
        Field24_OnFormat(Format(Rec."Field 24"));
        Field25_OnFormat(Format(Rec."Field 25"));
        Field26_OnFormat(Format(Rec."Field 26"));
        Field27_OnFormat(Format(Rec."Field 27"));
        Field28_OnFormat(Format(Rec."Field 28"));
        Field29_OnFormat(Format(Rec."Field 29"));
        Field30_OnFormat(Format(Rec."Field 30"));
        Field31_OnFormat(Format(Rec."Field 31"));
        Field32_OnFormat(Format(Rec."Field 32"));
        Field33_OnFormat(Format(Rec."Field 33"));
        Field34_OnFormat(Format(Rec."Field 34"));
        Field35_OnFormat(Format(Rec."Field 35"));
        Field36_OnFormat(Format(Rec."Field 36"));
        Field37_OnFormat(Format(Rec."Field 37"));
        Field38_OnFormat(Format(Rec."Field 38"));
        Field39_OnFormat(Format(Rec."Field 39"));
        Field40_OnFormat(Format(Rec."Field 40"));
        // ...FN ROP 12.06.18
    end;

    trigger OnFindRecord(Which: Text): Boolean
    var
        Found_L: Boolean;
    begin
        TempWholeSaleAvailability_GTT.Copy(Rec);
        Found_L := TempWholeSaleAvailability_GTT.Find(Which);
        Rec := TempWholeSaleAvailability_GTT;
        exit(Found_L);
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    var
        ResultSteps_L: Integer;
    begin
        TempWholeSaleAvailability_GTT.Copy(Rec);
        ResultSteps_L := TempWholeSaleAvailability_GTT.Next(Steps);
        Rec := TempWholeSaleAvailability_GTT;
        exit(ResultSteps_L);
    end;

    trigger OnOpenPage()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        FashionSetup_LT.Get();
        ShowAllColours_G := not FashionSetup_LT."Use Colour Seasons";

        SetFormFilters();

        if SetFilter_G then begin
            if ItemNoFilter_G <> '' then
                Rec.SetFilter("Item No. Filter", ItemNoFilter_G);
            if ColourFilter_G <> '' then
                Rec.SetFilter("Colour Filter", ColourFilter_G);
            if LocationFilter_G <> '' then
                LocationCode_G := LocationFilter_G;
            if SizeRunFilter_G <> '' then
                Rec.SetFilter("Size Run", SizeRunFilter_G);
            CallCalculation();
        end;
    end;

    var
        TempWholeSaleAvailability_GTT: Record "BET FN Whole Sale Availability" temporary;
        AvailabilityCalcMgt_GC: Codeunit "BET FN Availability Calc Mgt";
        SizeCaption_G: array[40] of Code[30];
        LocationCode_G: Code[10];
        ItemNoFilter_G: Code[50];
        ColourFilter_G: Code[50];
        LocationFilter_G: Code[50];
        SizeRunFilter_G: Code[50];
        ItemNo2Filter_G: Code[50];
        Week_G: Text[30];
        ShowAllColours_G: Boolean;
        SetFilter_G: Boolean;
        [InDataSet]
        TotalQuantityAttention_G: Boolean;
        [InDataSet]
        FieldAttention1_G: Boolean;
        [InDataSet]
        FieldAttention2_G: Boolean;
        [InDataSet]
        FieldAttention3_G: Boolean;
        [InDataSet]
        FieldAttention4_G: Boolean;
        [InDataSet]
        FieldAttention5_G: Boolean;
        [InDataSet]
        FieldAttention6_G: Boolean;
        [InDataSet]
        FieldAttention7_G: Boolean;
        [InDataSet]
        FieldAttention8_G: Boolean;
        [InDataSet]
        FieldAttention9_G: Boolean;
        [InDataSet]
        FieldAttention10_G: Boolean;
        [InDataSet]
        FieldAttention11_G: Boolean;
        [InDataSet]
        FieldAttention12_G: Boolean;
        [InDataSet]
        FieldAttention13_G: Boolean;
        [InDataSet]
        FieldAttention14_G: Boolean;
        [InDataSet]
        FieldAttention15_G: Boolean;
        [InDataSet]
        FieldAttention16_G: Boolean;
        [InDataSet]
        FieldAttention17_G: Boolean;
        [InDataSet]
        FieldAttention18_G: Boolean;
        [InDataSet]
        FieldAttention19_G: Boolean;
        [InDataSet]
        FieldAttention20_G: Boolean;
        [InDataSet]
        FieldAttention21_G: Boolean;
        [InDataSet]
        FieldAttention22_G: Boolean;
        [InDataSet]
        FieldAttention23_G: Boolean;
        [InDataSet]
        FieldAttention24_G: Boolean;
        [InDataSet]
        FieldAttention25_G: Boolean;
        [InDataSet]
        FieldAttention26_G: Boolean;
        [InDataSet]
        FieldAttention27_G: Boolean;
        [InDataSet]
        FieldAttention28_G: Boolean;
        [InDataSet]
        FieldAttention29_G: Boolean;
        [InDataSet]
        FieldAttention30_G: Boolean;
        [InDataSet]
        FieldAttention31_G: Boolean;
        [InDataSet]
        FieldAttention32_G: Boolean;
        [InDataSet]
        FieldAttention33_G: Boolean;
        [InDataSet]
        FieldAttention34_G: Boolean;
        [InDataSet]
        FieldAttention35_G: Boolean;
        [InDataSet]
        FieldAttention36_G: Boolean;
        [InDataSet]
        FieldAttention37_G: Boolean;
        [InDataSet]
        FieldAttention38_G: Boolean;
        [InDataSet]
        FieldAttention39_G: Boolean;
        [InDataSet]
        FieldAttention40_G: Boolean;

    procedure ShowSize(WholeSaleAvail_PT: Record "BET FN Whole Sale Availability")
    begin
        Clear(SizeCaption_G);
        SizeCaption_G[1] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '1' + ',' + WholeSaleAvail_PT."Field 1";
        SizeCaption_G[2] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '2' + ',' + WholeSaleAvail_PT."Field 2";
        SizeCaption_G[3] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '3' + ',' + WholeSaleAvail_PT."Field 3";
        SizeCaption_G[4] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '4' + ',' + WholeSaleAvail_PT."Field 4";
        SizeCaption_G[5] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '5' + ',' + WholeSaleAvail_PT."Field 5";
        SizeCaption_G[6] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '6' + ',' + WholeSaleAvail_PT."Field 6";
        SizeCaption_G[7] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '7' + ',' + WholeSaleAvail_PT."Field 7";
        SizeCaption_G[8] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '8' + ',' + WholeSaleAvail_PT."Field 8";
        SizeCaption_G[9] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '9' + ',' + WholeSaleAvail_PT."Field 9";
        SizeCaption_G[10] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '10' + ',' + WholeSaleAvail_PT."Field 10";
        SizeCaption_G[11] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '11' + ',' + WholeSaleAvail_PT."Field 11";
        SizeCaption_G[12] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '12' + ',' + WholeSaleAvail_PT."Field 12";
        SizeCaption_G[13] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '13' + ',' + WholeSaleAvail_PT."Field 13";
        SizeCaption_G[14] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '14' + ',' + WholeSaleAvail_PT."Field 14";
        SizeCaption_G[15] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '15' + ',' + WholeSaleAvail_PT."Field 15";
        SizeCaption_G[16] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '16' + ',' + WholeSaleAvail_PT."Field 16";
        SizeCaption_G[17] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '17' + ',' + WholeSaleAvail_PT."Field 17";
        SizeCaption_G[18] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '18' + ',' + WholeSaleAvail_PT."Field 18";
        SizeCaption_G[19] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '19' + ',' + WholeSaleAvail_PT."Field 19";
        SizeCaption_G[20] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '20' + ',' + WholeSaleAvail_PT."Field 20";

        //FN ROP 12.06.18...
        SizeCaption_G[21] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '21' + ',' + WholeSaleAvail_PT."Field 21";
        SizeCaption_G[22] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '22' + ',' + WholeSaleAvail_PT."Field 22";
        SizeCaption_G[23] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '23' + ',' + WholeSaleAvail_PT."Field 23";
        SizeCaption_G[24] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '24' + ',' + WholeSaleAvail_PT."Field 24";
        SizeCaption_G[25] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '25' + ',' + WholeSaleAvail_PT."Field 25";
        SizeCaption_G[26] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '26' + ',' + WholeSaleAvail_PT."Field 26";
        SizeCaption_G[27] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '27' + ',' + WholeSaleAvail_PT."Field 27";
        SizeCaption_G[28] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '28' + ',' + WholeSaleAvail_PT."Field 28";
        SizeCaption_G[29] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '29' + ',' + WholeSaleAvail_PT."Field 29";
        SizeCaption_G[30] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '30' + ',' + WholeSaleAvail_PT."Field 30";
        SizeCaption_G[31] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '31' + ',' + WholeSaleAvail_PT."Field 31";
        SizeCaption_G[32] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '32' + ',' + WholeSaleAvail_PT."Field 32";
        SizeCaption_G[33] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '33' + ',' + WholeSaleAvail_PT."Field 33";
        SizeCaption_G[34] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '34' + ',' + WholeSaleAvail_PT."Field 34";
        SizeCaption_G[35] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '35' + ',' + WholeSaleAvail_PT."Field 35";
        SizeCaption_G[36] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '36' + ',' + WholeSaleAvail_PT."Field 36";
        SizeCaption_G[37] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '37' + ',' + WholeSaleAvail_PT."Field 37";
        SizeCaption_G[38] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '38' + ',' + WholeSaleAvail_PT."Field 38";
        SizeCaption_G[39] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '39' + ',' + WholeSaleAvail_PT."Field 39";
        SizeCaption_G[40] := '11,' + ConvertStr(WholeSaleAvail_PT."Size Run", ',', '.') + ',' + '40' + ',' + WholeSaleAvail_PT."Field 40";
        // ...FN ROP 12.06.18
    end;

    procedure DeleteTempRecord()
    begin
        TempWholeSaleAvailability_GTT.Reset();
        TempWholeSaleAvailability_GTT.DeleteAll();

        CurrPage.Update();
    end;

    procedure IsRed(FieldValue_P: Code[10]): Boolean
    var
        DecimalBuffer_L: Decimal;
    begin
        if not Evaluate(DecimalBuffer_L, FieldValue_P) then
            DecimalBuffer_L := 0;

        exit(DecimalBuffer_L < 0);
    end;

    procedure SetFormFilters()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        Rec.FilterGroup(2);
        Rec.SetFilter("Line Type", '<>%1', Rec."Line Type"::Size);
        Rec.FilterGroup(0);

        FashionSetup_LT.Get();
        LocationCode_G := FashionSetup_LT."Central Warehouse Whole Sale";

        CurrPage.Update(false);
    end;

    procedure CallCalculation()
    var
        AvailabilityCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
    begin
        Rec."Location Code" := LocationCode_G;
        AvailabilityCalcMgt_LC.CreatePrecalculation(ShowAllColours_G, true, Rec, TempWholeSaleAvailability_GTT);
    end;

    procedure SetItemNoFilter(ItemNo_P: Code[20])
    begin
        Rec.Reset();
        ClearAll();
        ItemNoFilter_G := ItemNo_P;
        SetFilter_G := true;
    end;

    procedure SetColourFilter(Colour_P: Code[35])
    begin
        //BEDAV FD 29.04.16 Colour_P Code10 -> Code35
        ColourFilter_G := Colour_P;
        SetFilter_G := true;
    end;

    procedure SetLocationFilter(Location_P: Code[10])
    begin
        LocationFilter_G := Location_P;
        SetFilter_G := true;
    end;

    procedure SetSizeRunFilter(SizeRun_P: Code[10])
    begin
        SizeRunFilter_G := SizeRun_P;
        SetFilter_G := true;
    end;

    local procedure LocationCodeGOnAfterValidate()
    begin
        DeleteTempRecord();
    end;

    local procedure ColourFilterGOnAfterValidate()
    begin
        DeleteTempRecord();
        Rec.SetFilter("Colour Filter", ColourFilter_G);
    end;

    local procedure SizeRunFilterGOnAfterValidate()
    begin
        DeleteTempRecord();
        Rec.SetFilter("Size Run Filter", SizeRunFilter_G);
    end;

    local procedure ShowAllColoursGOnAfterValidate()
    begin
        DeleteTempRecord();
    end;

    local procedure ItemNoFilterGOnAfterValidate()
    begin
        Rec.SetFilter("Item No. Filter", ItemNoFilter_G);
        ColourFilter_G := '';
        Rec.SetFilter("Colour Filter", ColourFilter_G);
        SizeRunFilter_G := '';
        Rec.SetFilter("Size Run Filter", SizeRunFilter_G);
        DeleteTempRecord();
    end;

    local procedure ItemNo2FilterGOnAfterValidate()
    begin
        Rec.SetFilter("Item No. 2 Filter", ItemNo2Filter_G);
        ColourFilter_G := '';
        Rec.SetFilter("Colour Filter", ColourFilter_G);
        SizeRunFilter_G := '';
        Rec.SetFilter("Size Run Filter", SizeRunFilter_G);
        DeleteTempRecord();
    end;

    local procedure TotalQuantityOnFormat(TextParam: Text[1024])
    begin
        if IsRed(Format(Rec."Total Quantity")) then
            TotalQuantityAttention_G := true
        else
            TotalQuantityAttention_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field1_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 1") then
            FieldAttention1_G := true
        else
            FieldAttention1_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field2_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 2") then
            FieldAttention2_G := true
        else
            FieldAttention2_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field3_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 3") then
            FieldAttention3_G := true
        else
            FieldAttention3_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field4_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 4") then
            FieldAttention4_G := true
        else
            FieldAttention4_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field5_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 5") then
            FieldAttention5_G := true
        else
            FieldAttention5_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field6_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 6") then
            FieldAttention6_G := true
        else
            FieldAttention6_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field7_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 7") then
            FieldAttention7_G := true
        else
            FieldAttention7_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field8_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 8") then
            FieldAttention8_G := true
        else
            FieldAttention8_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field9_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 9") then
            FieldAttention9_G := true
        else
            FieldAttention9_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field10_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 10") then
            FieldAttention10_G := true
        else
            FieldAttention10_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field11_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 11") then
            FieldAttention11_G := true
        else
            FieldAttention11_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field12_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 12") then
            FieldAttention12_G := true
        else
            FieldAttention12_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field13_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 13") then
            FieldAttention13_G := true
        else
            FieldAttention13_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field14_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 14") then
            FieldAttention14_G := true
        else
            FieldAttention14_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field15_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 15") then
            FieldAttention15_G := true
        else
            FieldAttention15_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field16_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 16") then
            FieldAttention16_G := true
        else
            FieldAttention16_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field17_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 17") then
            FieldAttention17_G := true
        else
            FieldAttention17_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field18_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 18") then
            FieldAttention18_G := true
        else
            FieldAttention18_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field19_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 19") then
            FieldAttention19_G := true
        else
            FieldAttention19_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field20_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 20") then
            FieldAttention20_G := true
        else
            FieldAttention20_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field21_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 21") then
            FieldAttention21_G := true
        else
            FieldAttention21_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field22_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 22") then
            FieldAttention22_G := true
        else
            FieldAttention22_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field23_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 23") then
            FieldAttention23_G := true
        else
            FieldAttention23_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field24_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 24") then
            FieldAttention24_G := true
        else
            FieldAttention24_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field25_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 25") then
            FieldAttention25_G := true
        else
            FieldAttention25_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field26_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 26") then
            FieldAttention26_G := true
        else
            FieldAttention26_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field27_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 27") then
            FieldAttention27_G := true
        else
            FieldAttention27_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field28_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 28") then
            FieldAttention28_G := true
        else
            FieldAttention28_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field29_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 29") then
            FieldAttention29_G := true
        else
            FieldAttention29_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field30_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 30") then
            FieldAttention30_G := true
        else
            FieldAttention30_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field31_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 31") then
            FieldAttention31_G := true
        else
            FieldAttention31_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field32_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 32") then
            FieldAttention32_G := true
        else
            FieldAttention32_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field33_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 33") then
            FieldAttention33_G := true
        else
            FieldAttention33_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field34_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 34") then
            FieldAttention34_G := true
        else
            FieldAttention34_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field35_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 35") then
            FieldAttention35_G := true
        else
            FieldAttention35_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field36_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 36") then
            FieldAttention36_G := true
        else
            FieldAttention36_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field37_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 37") then
            FieldAttention37_G := true
        else
            FieldAttention37_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field38_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 38") then
            FieldAttention38_G := true
        else
            FieldAttention38_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field39_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 39") then
            FieldAttention39_G := true
        else
            FieldAttention39_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field40_OnFormat(TextParam: Text[1024])
    begin
        if IsRed(Rec."Field 40") then
            FieldAttention40_G := true
        else
            FieldAttention40_G := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;
}

