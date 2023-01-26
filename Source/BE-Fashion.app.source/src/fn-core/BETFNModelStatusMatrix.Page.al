/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5138690 "BET FN Model Status Matrix"
{
    // BEDAV USC 07.10.13 aus FN602Demo übernommen und angepasst
    // BEDAV USC
    // beterna CLI 04.03.19 Code-Isolierung: Fkt. SetColumns --> Referenz Variable MatrixMgt_LC geändert (COD9200 -> COD5079202)

    ApplicationArea = All;
    Caption = 'Model Status Matrix';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Worksheet;
    SourceTable = "BET FN Model Proc Tmplt Ln";
    UsageCategory = ReportsAndAnalysis;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = true;
                field("Collection Filter"; CollectionFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Collection Filter.';
                    Caption = 'Collection Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Program_LT: Record "BET FN Collection Header";
                    begin
                        if Page.RunModal(0, Program_LT) = Action::LookupOK then
                            CollectionFilter_G := Program_LT."No.";
                        if CollectionFilter_G <> '' then
                            MatrixRecord_GT.SetFilter("BET FN Collection", CollectionFilter_G)
                        else
                            MatrixRecord_GT.SetRange("BET FN Collection");

                        SetColumns(MATRIX_SetWanted::Initial);
                        CurrPage.Update();
                    end;

                    trigger OnValidate()
                    begin
                        if CollectionFilter_G <> '' then
                            MatrixRecord_GT.SetFilter("BET FN Collection", CollectionFilter_G)
                        else
                            MatrixRecord_GT.SetRange("BET FN Collection");

                        SetColumns(MATRIX_SetWanted::Initial);
                        CurrPage.Update();
                    end;
                }
                field("Model Filter"; ModelFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Model Filter.';
                    Caption = 'Model Filter';
                    TableRelation = "BET FN Freight Document Header";

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Model_LT: Record Item;
                    begin
                        Model_LT.SetFilter("BET FN Item Type", '<>%1', 0);
                        if Page.RunModal(Page::"BET FN Model List", Model_LT) = Action::LookupOK then
                            ModelFilter_G := Model_LT."No.";

                        if ModelFilter_G <> '' then
                            MatrixRecord_GT.SetFilter("No.", ModelFilter_G)
                        else
                            MatrixRecord_GT.SetRange("No.");
                        CurrPage.Update();
                        SetColumns(MATRIX_SetWanted::Initial);
                    end;

                    trigger OnValidate()
                    begin
                        if ModelFilter_G <> '' then
                            MatrixRecord_GT.SetFilter("No.", ModelFilter_G)
                        else
                            MatrixRecord_GT.SetRange("No.");

                        SetColumns(MATRIX_SetWanted::Initial);
                        CurrPage.Update(true);
                    end;
                }
                field("Season Filter"; SeasonFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season Filter.';
                    Caption = 'Season Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Season_LT: Record "BET FN Season";
                    begin
                        if Page.RunModal(0, Season_LT) = Action::LookupOK then
                            SeasonFilter_G := Season_LT.Code;
                        if SeasonFilter_G <> '' then
                            MatrixRecord_GT.SetFilter("BET FN Season", SeasonFilter_G)
                        else
                            MatrixRecord_GT.SetRange("BET FN Season");

                        SetColumns(MATRIX_SetWanted::Initial);
                        CurrPage.Update();
                    end;

                    trigger OnValidate()
                    begin
                        if SeasonFilter_G <> '' then
                            MatrixRecord_GT.SetFilter("BET FN Season", SeasonFilter_G)
                        else
                            MatrixRecord_GT.SetRange("BET FN Season");

                        SetColumns(MATRIX_SetWanted::Initial);
                        CurrPage.Update();
                    end;
                }
                field("Template Filter"; TemplateFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Template Filter.';
                    Caption = 'Template Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ModProcTempl_LT: Record "BET FN Model Procedure Tmplt";
                    begin
                        ModProcTempl_LT.Reset();
                        if Page.RunModal(0, ModProcTempl_LT) = Action::LookupOK then
                            TemplateFilter_G := ModProcTempl_LT.Code;

                        if TemplateFilter_G <> '' then
                            Rec.SetFilter(Code, TemplateFilter_G)
                        else
                            Rec.SetRange(Code);

                        CurrPage.Update();
                    end;

                    trigger OnValidate()
                    begin
                        if TemplateFilter_G <> '' then
                            Rec.SetFilter(Code, TemplateFilter_G)
                        else
                            Rec.SetRange(Code);

                        CurrPage.Update(true);
                    end;
                }
                field("Task Filter"; TaskFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Task Filter.';
                    Caption = 'Task Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ModProcTasks_LT: Record "BET FN Model Procedure Tasks";
                    begin
                        ModProcTasks_LT.Reset();
                        if Page.RunModal(0, ModProcTasks_LT) = Action::LookupOK then
                            TaskFilter_G := ModProcTasks_LT.Code;

                        if TaskFilter_G <> '' then
                            Rec.SetRange("Task Code", TaskFilter_G)
                        else
                            Rec.SetRange("Task Code");

                        CurrPage.Update();
                    end;

                    trigger OnValidate()
                    begin
                        if TaskFilter_G <> '' then
                            Rec.SetRange("Task Code", TaskFilter_G)
                        else
                            Rec.SetRange("Task Code");

                        CurrPage.Update();
                    end;
                }
            }
            repeater(Matrix)
            {
                Editable = false;
                FreezeColumn = "Task Description";
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field("Task Code"; Rec."Task Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Task Code.';
                }
                field("Task Description"; Rec."Task Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Task Description.';
                }
                field("Picture 1"; Rec."Picture 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 1.';
                    CaptionClass = GetColumnCaption(1);

                    trigger OnValidate()
                    begin
                        MATRIX_OnLookUp(1);
                    end;
                }
                field(Field1; MATRIX_CellData[1])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field  1.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(1);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field1Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(1);
                    end;
                }
                field("Picture 2"; Rec."Picture 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 2.';
                    CaptionClass = GetColumnCaption(2);
                }
                field(Field2; MATRIX_CellData[2])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field  2.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(2);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field2Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(2);
                    end;
                }
                field("Picture 3"; Rec."Picture 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 3.';
                    CaptionClass = GetColumnCaption(3);
                }
                field(Field3; MATRIX_CellData[3])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field  3.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(3);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field3Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(3);
                    end;
                }
                field("Picture 4"; Rec."Picture 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 4.';
                    CaptionClass = GetColumnCaption(4);
                }
                field(Field4; MATRIX_CellData[4])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field  4.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(4);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field4Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(4);
                    end;
                }
                field("Picture 5"; Rec."Picture 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 5.';
                    CaptionClass = GetColumnCaption(5);
                }
                field(Field5; MATRIX_CellData[5])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field  5.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(5);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field5Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(5);
                    end;
                }
                field("Picture 6"; Rec."Picture 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 6.';
                    CaptionClass = GetColumnCaption(6);
                }
                field(Field6; MATRIX_CellData[6])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field  6.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(6);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field6Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(6);
                    end;
                }
                field("Picture 7"; Rec."Picture 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 7.';
                    CaptionClass = GetColumnCaption(7);
                }
                field(Field7; MATRIX_CellData[7])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field  7.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(7);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field7Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(7);
                    end;
                }
                field("Picture 8"; Rec."Picture 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 8.';
                    CaptionClass = GetColumnCaption(8);
                }
                field(Field8; MATRIX_CellData[8])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field  8.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(8);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field8Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(8);
                    end;
                }
                field("Picture 9"; Rec."Picture 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 9.';
                    CaptionClass = GetColumnCaption(9);
                }
                field(Field9; MATRIX_CellData[9])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field  9.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(9);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field9Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(9);
                    end;
                }
                field("Picture 10"; Rec."Picture 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 10.';
                    CaptionClass = GetColumnCaption(10);
                }
                field(Field10; MATRIX_CellData[10])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field  10.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(10);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field10Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(10);
                    end;
                }
                field("Picture 11"; Rec."Picture 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 11.';
                    CaptionClass = GetColumnCaption(11);
                }
                field(Field11; MATRIX_CellData[11])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field  11.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(11);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field11Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(11);
                    end;
                }
                field("Picture 12"; Rec."Picture 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 12.';
                    CaptionClass = GetColumnCaption(12);
                }
                field(Field12; MATRIX_CellData[12])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field  12.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(12);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field12Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(12);
                    end;
                }
                field("Picture 13"; Rec."Picture 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 13.';
                    CaptionClass = GetColumnCaption(13);
                }
                field(Field13; MATRIX_CellData[13])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field  13.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(13);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field13Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(13);
                    end;
                }
                field("Picture 14"; Rec."Picture 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 14.';
                    CaptionClass = GetColumnCaption(14);
                }
                field(Field14; MATRIX_CellData[14])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field  14.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(14);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field14Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(14);
                    end;
                }
                field("Picture 15"; Rec."Picture 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 15.';
                    CaptionClass = GetColumnCaption(15);
                }
                field(Field15; MATRIX_CellData[15])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field  15.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(15);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field15Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(15);
                    end;
                }
                field("Picture 16"; Rec."Picture 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 16.';
                    CaptionClass = GetColumnCaption(16);
                }
                field(Field16; MATRIX_CellData[16])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field  16.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(16);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field16Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(16);
                    end;
                }
                field("Picture 17"; Rec."Picture 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 17.';
                    CaptionClass = GetColumnCaption(17);
                }
                field(Field17; MATRIX_CellData[17])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field  17.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(17);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field17Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(17);
                    end;
                }
                field("Picture 18"; Rec."Picture 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 18.';
                    CaptionClass = GetColumnCaption(18);
                }
                field(Field18; MATRIX_CellData[18])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field  18.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(18);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field18Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(18);
                    end;
                }
                field("Picture 19"; Rec."Picture 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 19.';
                    CaptionClass = GetColumnCaption(19);
                }
                field(Field19; MATRIX_CellData[19])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field  19.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(19);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field19Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(19);
                    end;
                }
                field("Picture 20"; Rec."Picture 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 20.';
                    CaptionClass = GetColumnCaption(20);
                }
                field(Field20; MATRIX_CellData[19])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 20.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(20);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field20Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(20);
                    end;
                }
                field("Picture 21"; Rec."Picture 21")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 21.';
                    CaptionClass = GetColumnCaption(21);
                }
                field(Field21; MATRIX_CellData[21])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 21.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(21);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field21Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(21);
                    end;
                }
                field("Picture 22"; Rec."Picture 22")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 22.';
                    CaptionClass = GetColumnCaption(22);
                }
                field(Field22; MATRIX_CellData[22])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 22.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(22);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field22Visible;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        MATRIX_OnLookUp(22);
                    end;
                }
                field("Picture 23"; Rec."Picture 23")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 23.';
                    CaptionClass = GetColumnCaption(23);
                }
                field(Field23; MATRIX_CellData[23])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 23.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(23);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field23Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(23);
                    end;
                }
                field("Picture 24"; Rec."Picture 24")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 24.';
                    CaptionClass = GetColumnCaption(24);
                }
                field(Field24; MATRIX_CellData[24])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 24.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(24);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field24Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(24);
                    end;
                }
                field("Picture 25"; Rec."Picture 25")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 25.';
                    CaptionClass = GetColumnCaption(25);
                }
                field(Field25; MATRIX_CellData[25])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 25.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(25);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field25Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(25);
                    end;
                }
                field("Picture 26"; Rec."Picture 26")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 26.';
                    CaptionClass = GetColumnCaption(26);
                }
                field(Field26; MATRIX_CellData[26])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 26.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(26);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field26Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(26);
                    end;
                }
                field("Picture 27"; Rec."Picture 27")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 27.';
                    CaptionClass = GetColumnCaption(27);
                }
                field(Field27; MATRIX_CellData[27])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 27.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(27);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field27Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(27);
                    end;
                }
                field("Picture 28"; Rec."Picture 28")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 28.';
                    CaptionClass = GetColumnCaption(28);
                }
                field(Field28; MATRIX_CellData[28])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 28.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(28);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field28Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(28);
                    end;
                }
                field("Picture 29"; Rec."Picture 29")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 29.';
                    CaptionClass = GetColumnCaption(29);
                }
                field(Field29; MATRIX_CellData[29])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 29.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(29);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field29Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(29);
                    end;
                }
                field("Picture 30"; Rec."Picture 30")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 30.';
                    CaptionClass = GetColumnCaption(30);
                }
                field(Field30; MATRIX_CellData[30])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 30.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(30);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field30Visible;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        MATRIX_OnLookUp(30);
                    end;
                }
                field("Picture 31"; Rec."Picture 31")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 31.';
                    CaptionClass = GetColumnCaption(31);
                }
                field(Field31; MATRIX_CellData[31])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 31.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(31);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field31Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(31);
                    end;
                }
                field("Picture 32"; Rec."Picture 32")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture 32.';
                    CaptionClass = GetColumnCaption(32);
                }
                field(Field32; MATRIX_CellData[32])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 32.';
                    AssistEdit = true;
                    CaptionClass = GetColumnCaption(32);
                    OptionCaption = ' ,Open,Finished,Delayed,Canceled';
                    Visible = Field32Visible;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnLookUp(32);
                    end;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Employees)
            {
                Caption = 'Employees';
                action("Employees &Calendar")
                {
                    ApplicationArea = All;
                    Caption = 'Employees &Calendar';
                    Tooltip = 'Employees &Calendar';
                    Image = ProfileCalender;
                    RunObject = Page "BET FN Calendar";
                }
                action("Employees &Tasks")
                {
                    ApplicationArea = All;
                    Caption = 'Employees &Tasks';
                    Tooltip = 'Employees &Tasks';
                    Image = TaskList;
                    RunObject = Page "BET FN Employees To Do List";
                }
            }
        }
        area(processing)
        {
            action("Previous Set")
            {
                ApplicationArea = All;
                Caption = 'Previous Set';
                Image = PreviousSet;
                ToolTip = 'Previous Set';

                trigger OnAction()
                begin
                    SetColumns(MATRIX_SetWanted::Previous);
                end;
            }
            action("Previous Column")
            {
                ApplicationArea = All;
                Caption = 'Previous Column';
                Tooltip = 'Previous Column';
                Image = PreviousRecord;

                trigger OnAction()
                begin
                    SetColumns(MATRIX_SetWanted::PreviousColumn);
                end;
            }
            action("Next Column")
            {
                ApplicationArea = All;
                Caption = 'Next Column';
                Tooltip = 'Next Column';
                Image = NextRecord;

                trigger OnAction()
                begin
                    SetColumns(MATRIX_SetWanted::NextColumn);
                end;
            }
            action("Next Set")
            {
                ApplicationArea = All;
                Caption = 'Next Set';
                Image = NextSet;
                ToolTip = 'Next Set';

                trigger OnAction()
                begin
                    SetColumns(MATRIX_SetWanted::Next);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';

                actionref("Previous Set_Promoted"; "Previous Set")
                {
                }
                actionref("Previous Column_Promoted"; "Previous Column")
                {
                }
                actionref("Next Column_Promoted"; "Next Column")
                {
                }
                actionref("Next Set_Promoted"; "Next Set")
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';
            }
            group(Category_Category4)
            {
                Caption = 'Employee', Comment = 'Generated from the PromotedActionCategories property index 3.';

                actionref("Employees &Calendar_Promoted"; "Employees &Calendar")
                {
                }
                actionref("Employees &Tasks_Promoted"; "Employees &Tasks")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        MATRIX_CurrentColumnOrdinal: Integer;
    begin
        MATRIX_CurrentColumnOrdinal := 0;
        if MatrixRecord_GT.Find('-') then
            repeat
                MATRIX_CurrentColumnOrdinal := MATRIX_CurrentColumnOrdinal + 1;
                MATRIX_OnAfterGetRecord(MATRIX_CurrentColumnOrdinal);
            until (MatrixRecord_GT.Next(1) = 0) or (MATRIX_CurrentColumnOrdinal = MATRIX_CurrSetLength);
    end;

    trigger OnInit()
    begin
        Field32Visible := true;
        Field31Visible := true;
        Field30Visible := true;
        Field29Visible := true;
        Field28Visible := true;
        Field27Visible := true;
        Field26Visible := true;
        Field25Visible := true;
        Field24Visible := true;
        Field23Visible := true;
        Field22Visible := true;
        Field21Visible := true;
        Field20Visible := true;
        Field19Visible := true;
        Field18Visible := true;
        Field17Visible := true;
        Field16Visible := true;
        Field15Visible := true;
        Field14Visible := true;
        Field13Visible := true;
        Field12Visible := true;
        Field11Visible := true;
        Field10Visible := true;
        Field9Visible := true;
        Field8Visible := true;
        Field7Visible := true;
        Field6Visible := true;
        Field5Visible := true;
        Field4Visible := true;
        Field3Visible := true;
        Field2Visible := true;
        Field1Visible := true;
    end;

    trigger OnModifyRecord(): Boolean
    begin
        exit(false);
    end;

    trigger OnOpenPage()
    begin
        if TemplateFilter_G <> '' then
            Rec.SetFilter(Code, TemplateFilter_G)
        else
            Rec.SetRange(Code);

        if ModelFilter_G <> '' then
            MatrixRecord_GT.SetFilter("No.", ModelFilter_G)
        else
            MatrixRecord_GT.SetRange("No.");

        if SeasonFilter_G <> '' then
            MatrixRecord_GT.SetFilter("BET FN Season", SeasonFilter_G)
        else
            MatrixRecord_GT.SetRange("BET FN Season");

        if CollectionFilter_G <> '' then
            MatrixRecord_GT.SetFilter("BET FN Collection", CollectionFilter_G)
        else
            MatrixRecord_GT.SetRange("BET FN Collection");

        // USC: nur Artikel anzeigen, die Prozesskettenschritte (Model Procedure Line) haben

        SetColumns(MATRIX_SetWanted::Initial);
    end;

    var
        ModProcLine_GT: Record "BET FN Model Procedure Line";
        MatrixRecords_GT: array[32] of Record Item;
        MatrixRecord_GT: Record Item;
        MatrixRecordRef_GTR: RecordRef;
        TemplateFilter_G: Code[50];
        ModelFilter_G: Code[50];
        SeasonFilter_G: Code[80];
        CollectionFilter_G: Code[80];
        TaskFilter_G: Code[80];
        Status_G: Option "Not used",Open,Finished,Delayed,Canceled;
        MATRIX_PKFirstRecInCurrSet: Text[100];
        MATRIX_CaptionRange: Text[100];
        MATRIX_ColumnCaption: array[32] of Text[250];
        MATRIX_CellData: array[32] of Option;
        MATRIX_SetWanted: Option Initial,Previous,Same,Next,PreviousColumn,NextColumn;
        MATRIX_CurrSetLength: Integer;
        [InDataSet]
        Field1Visible: Boolean;
        [InDataSet]
        Field2Visible: Boolean;
        [InDataSet]
        Field3Visible: Boolean;
        [InDataSet]
        Field4Visible: Boolean;
        [InDataSet]
        Field5Visible: Boolean;
        [InDataSet]
        Field6Visible: Boolean;
        [InDataSet]
        Field7Visible: Boolean;
        [InDataSet]
        Field8Visible: Boolean;
        [InDataSet]
        Field9Visible: Boolean;
        [InDataSet]
        Field10Visible: Boolean;
        [InDataSet]
        Field11Visible: Boolean;
        [InDataSet]
        Field12Visible: Boolean;
        [InDataSet]
        Field13Visible: Boolean;
        [InDataSet]
        Field14Visible: Boolean;
        [InDataSet]
        Field15Visible: Boolean;
        [InDataSet]
        Field16Visible: Boolean;
        [InDataSet]
        Field17Visible: Boolean;
        [InDataSet]
        Field18Visible: Boolean;
        [InDataSet]
        Field19Visible: Boolean;
        [InDataSet]
        Field20Visible: Boolean;
        [InDataSet]
        Field21Visible: Boolean;
        [InDataSet]
        Field22Visible: Boolean;
        [InDataSet]
        Field23Visible: Boolean;
        [InDataSet]
        Field24Visible: Boolean;
        [InDataSet]
        Field25Visible: Boolean;
        [InDataSet]
        Field26Visible: Boolean;
        [InDataSet]
        Field27Visible: Boolean;
        [InDataSet]
        Field28Visible: Boolean;
        [InDataSet]
        Field29Visible: Boolean;
        [InDataSet]
        Field30Visible: Boolean;
        [InDataSet]
        Field31Visible: Boolean;
        [InDataSet]
        Field32Visible: Boolean;

    procedure DefModel(TemplateFilter_P: Code[50]; ModelFilter_P: Code[50])
    begin
        TemplateFilter_G := TemplateFilter_P;
        ModelFilter_G := ModelFilter_P;
    end;

    procedure DefCollection(Collection_P: Code[20])
    begin
        CollectionFilter_G := Collection_P;
    end;

    procedure SetColumns(SetWanted_P: Option Initial,Previous,Same,Next,PreviousColumn,NextColumn)
    var
        MatrixMgt_LC: Codeunit "BET FN Matrix Mgt";
        CurrentMatrixRecordOrdinal_L: Integer;
    begin
        Clear(MATRIX_ColumnCaption);
        Clear(MATRIX_CellData);
        Clear(MatrixRecords_GT);
        CurrentMatrixRecordOrdinal_L := 1;

        MatrixRecordRef_GTR.GetTable(MatrixRecord_GT);
        MatrixRecordRef_GTR.SetTable(MatrixRecord_GT);

        MatrixMgt_LC.GenerateMatrixData_FN(MatrixRecordRef_GTR, SetWanted_P, ArrayLen(MatrixRecords_GT),
          MatrixRecord_GT.FieldNo("No."), MatrixRecord_GT.FieldNo(Description),
          MATRIX_PKFirstRecInCurrSet, MATRIX_ColumnCaption, MATRIX_CaptionRange, MATRIX_CurrSetLength);

        if MATRIX_CurrSetLength > 0 then begin
            MatrixRecord_GT.SetPosition(MATRIX_PKFirstRecInCurrSet);
            MatrixRecord_GT.Find();
            repeat
                MatrixRecords_GT[CurrentMatrixRecordOrdinal_L].Copy(MatrixRecord_GT);
                CurrentMatrixRecordOrdinal_L := CurrentMatrixRecordOrdinal_L + 1;
            until (CurrentMatrixRecordOrdinal_L > MATRIX_CurrSetLength) or (MatrixRecord_GT.Next() <> 1);
        end;
    end;

    procedure GetColumnCaption(ColumnID_P: Integer): Text[100]
    begin
        if MATRIX_ColumnCaption[ColumnID_P] = '' then
            exit(' ')
        else
            exit(MATRIX_ColumnCaption[ColumnID_P]);
    end;

    local procedure MATRIX_OnAfterGetRecord(ColumnID_P: Integer)
    begin
        Status_G := Status_G::"Not used";

        ModProcLine_GT.Reset();
        ModProcLine_GT.SetRange("Item No.", MatrixRecords_GT[ColumnID_P]."No.");
        ModProcLine_GT.SetRange("Task Code", Rec."Task Code");
        if ModProcLine_GT.FindFirst() then begin
            case ModProcLine_GT.Status of
                ModProcLine_GT.Status::Open:
                    if (ModProcLine_GT."Due Date" = 0D) or (ModProcLine_GT."Due Date" > WorkDate()) then
                        Status_G := Status_G::Open
                    else
                        Status_G := Status_G::Delayed;
                ModProcLine_GT.Status::Finished:
                    Status_G := Status_G::Finished;
                ModProcLine_GT.Status::Canceled:
                    Status_G := Status_G::Canceled;
            end;
            CopyStatusColour(ColumnID_P, Status_G);
        end;

        MATRIX_CellData[ColumnID_P] := Status_G;
        // SetVisible();  USC funktioniert nur bei Subform
    end;

    procedure SetVisible()
    begin
        Field1Visible := MATRIX_CurrSetLength > 0;
        Field2Visible := MATRIX_CurrSetLength > 1;
        Field3Visible := MATRIX_CurrSetLength > 2;
        Field4Visible := MATRIX_CurrSetLength > 3;
        Field5Visible := MATRIX_CurrSetLength > 4;
        Field6Visible := MATRIX_CurrSetLength > 5;
        Field7Visible := MATRIX_CurrSetLength > 6;
        Field8Visible := MATRIX_CurrSetLength > 7;
        Field9Visible := MATRIX_CurrSetLength > 8;
        Field10Visible := MATRIX_CurrSetLength > 9;
        Field11Visible := MATRIX_CurrSetLength > 10;
        Field12Visible := MATRIX_CurrSetLength > 11;
        Field13Visible := MATRIX_CurrSetLength > 12;
        Field14Visible := MATRIX_CurrSetLength > 13;
        Field15Visible := MATRIX_CurrSetLength > 14;
        Field16Visible := MATRIX_CurrSetLength > 15;
        Field17Visible := MATRIX_CurrSetLength > 16;
        Field18Visible := MATRIX_CurrSetLength > 17;
        Field19Visible := MATRIX_CurrSetLength > 18;
        Field20Visible := MATRIX_CurrSetLength > 19;
        Field21Visible := MATRIX_CurrSetLength > 20;
        Field22Visible := MATRIX_CurrSetLength > 21;
        Field23Visible := MATRIX_CurrSetLength > 22;
        Field24Visible := MATRIX_CurrSetLength > 23;
        Field25Visible := MATRIX_CurrSetLength > 24;
        Field26Visible := MATRIX_CurrSetLength > 25;
        Field27Visible := MATRIX_CurrSetLength > 26;
        Field28Visible := MATRIX_CurrSetLength > 27;
        Field29Visible := MATRIX_CurrSetLength > 28;
        Field30Visible := MATRIX_CurrSetLength > 29;
        Field31Visible := MATRIX_CurrSetLength > 30;
        Field32Visible := MATRIX_CurrSetLength > 31;
    end;

    procedure MATRIX_OnLookUp(ColumnID_P: Integer)
    var
        ModProcLine_LT: Record "BET FN Model Procedure Line";
        ModProcLine_LF: Page "BET FN Model Procedure Line";
    begin
        Clear(ModProcLine_LF);
        ModProcLine_LT.Reset();
        ModProcLine_LT.SetRange("Item No.", MatrixRecords_GT[ColumnID_P]."No.");
        ModProcLine_LT.SetRange("Task Code", Rec."Task Code");
        ModProcLine_LF.LookupMode(true);
        ModProcLine_LF.Editable(false);
        ModProcLine_LF.SetTableView(ModProcLine_LT);
        if ModProcLine_LF.RunModal() = Action::LookupOK then
            ModProcLine_LF.GetRecord(ModProcLine_LT);
    end;

    procedure CopyStatusColour(var ColumnID_P: Integer; Status_P: Option "Not used",Open,Finished,Delayed,Canceled)
    var
        StatusColours_LT: Record "BET FN Status Colours";
        RecordRef1: RecordRef;
        RecordRef2: RecordRef;
        FieldRef1: FieldRef;
        FieldRef2: FieldRef;
    begin
        if (ColumnID_P = 0) or (ColumnID_P > 32) then
            exit;
        // if IsServiceTier then begin
        RecordRef1.GetTable(Rec);
        FieldRef1 := RecordRef1.Field(99 + ColumnID_P);
        if UpperCase(Format(FieldRef1.Type())) <> 'BLOB' then
            exit;

        if StatusColours_LT.Get(Status_P) then begin
            StatusColours_LT.CalcFields(Picture);
            if StatusColours_LT.Picture.HasValue() then begin
                RecordRef2.GetTable(StatusColours_LT);
                FieldRef2 := RecordRef2.Field(20);
                FieldRef2.CalcField();
                FieldRef1.Value := FieldRef2.Value();
                FieldRef1.CalcField();
                RecordRef1.SetTable(Rec);
            end;
        end;
        // end;
    end;
}

