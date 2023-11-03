/// <summary>
/// [production]
/// Modules: 
/// </summary>
page 5079336 "BET FN Prod BOM Colour Matrix"
{
    // BEDAV LT 24.03.15 Modelno.2
    // BEDAV LT 24.03.15 Fkt. Initialisieren (wenn nur eine Farbe pro Material)
    // BEDAV USC 04.11.15 Anpassung an neues Farbdatenmodell (xColour_G, IngredientColour_G, MATRIX_CellData, ... Code10 => Code35)

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Prod. BOM Colour Matrix';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Worksheet;
    SourceTable = "Production BOM Line";
    SourceTableView = sorting(Type, "No.")
                      where(Type = const(Item));

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Prod. Bom Header No."; ProdBomHeader_GT."No.")
                {
                    Tooltip = 'Specifies the value of the Prod. Bom Header No. field.';
                    ApplicationArea = All;
                    Caption = ' BOM No.';
                    Editable = false;
                }
                field("Model No."; ProdBomHeader_GT."BET FN Model No")
                {
                    Tooltip = 'Specifies the value of the Model No. field.';
                    ApplicationArea = All;
                    Caption = 'Modell No.';
                    Editable = false;
                }
                field("Model No. 2"; ProdBomHeader_GT."BET FN Model No 2")
                {
                    Tooltip = 'Specifies the value of the Model No. 2 field.';
                    ApplicationArea = All;
                    Caption = 'Modell No.';
                    Editable = false;
                }
                field("Item Description"; ProdBomHeader_GT.Description)
                {
                    Tooltip = 'Specifies the value of the Item Description field.';
                    ApplicationArea = All;
                    Caption = 'Item Description';
                    Editable = false;
                }
            }
            repeater(Control5079219)
            {
                FreezeColumn = "Unit of Measure Code";
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    Tooltip = 'Specifies the value of the No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("No. 2"; Rec."BET FN No 2")
                {
                    Tooltip = 'Specifies the value of the No. 2 field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    Tooltip = 'Specifies the value of the Description field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    Tooltip = 'Specifies the value of the Unit of Measure Code field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Column1; MATRIX_CellData[1] [1])
                {
                    Tooltip = 'Specifies the value of the column 1.';
                    ApplicationArea = All;
                    CaptionClass = '3,' + MATRIX_ColumnCaption[1];
                    Editable = MATRIX_CellEditable1;
                    Visible = MATRIX_CellEditable1;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        MATRIX_OnLookUp(1);
                    end;

                    trigger OnValidate()
                    begin
                        MATRIX_OnValidate(1);
                    end;
                }
                field(Column2; MATRIX_CellData[2] [1])
                {
                    Tooltip = 'Specifies the value of the column 2.';
                    ApplicationArea = All;
                    CaptionClass = '3,' + MATRIX_ColumnCaption[2];
                    Editable = MATRIX_CellEditable2;
                    Visible = MATRIX_CellEditable2;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        MATRIX_OnLookUp(2);
                    end;

                    trigger OnValidate()
                    begin
                        MATRIX_OnValidate(2);
                    end;
                }
                field(Column3; MATRIX_CellData[3] [1])
                {
                    Tooltip = 'Specifies the value of the column 3.';
                    ApplicationArea = All;
                    CaptionClass = '3,' + MATRIX_ColumnCaption[3];
                    Editable = MATRIX_CellEditable3;
                    Visible = MATRIX_CellEditable3;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        MATRIX_OnLookUp(3);
                    end;

                    trigger OnValidate()
                    begin
                        MATRIX_OnValidate(3);
                    end;
                }
                field(Column4; MATRIX_CellData[4] [1])
                {
                    Tooltip = 'Specifies the value of the column 4.';
                    ApplicationArea = All;
                    CaptionClass = '3,' + MATRIX_ColumnCaption[4];
                    Editable = MATRIX_CellEditable4;
                    Visible = MATRIX_CellEditable4;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        MATRIX_OnLookUp(4);
                    end;

                    trigger OnValidate()
                    begin
                        MATRIX_OnValidate(4);
                    end;
                }
                field(Column5; MATRIX_CellData[5] [1])
                {
                    Tooltip = 'Specifies the value of the column 5.';
                    ApplicationArea = All;
                    CaptionClass = '3,' + MATRIX_ColumnCaption[5];
                    Editable = MATRIX_CellEditable5;
                    Visible = MATRIX_CellEditable5;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        MATRIX_OnLookUp(5);
                    end;

                    trigger OnValidate()
                    begin
                        MATRIX_OnValidate(5);
                    end;
                }
                field(Column6; MATRIX_CellData[6] [1])
                {
                    Tooltip = 'Specifies the value of the column 6.';
                    ApplicationArea = All;
                    CaptionClass = '3,' + MATRIX_ColumnCaption[6];
                    Editable = MATRIX_CellEditable6;
                    Visible = MATRIX_CellEditable6;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        MATRIX_OnLookUp(6);
                    end;

                    trigger OnValidate()
                    begin
                        MATRIX_OnValidate(6);
                    end;
                }
                field(Column7; MATRIX_CellData[7] [1])
                {
                    Tooltip = 'Specifies the value of the column 7.';
                    ApplicationArea = All;
                    CaptionClass = '3,' + MATRIX_ColumnCaption[7];
                    Editable = MATRIX_CellEditable7;
                    Visible = MATRIX_CellEditable7;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        MATRIX_OnLookUp(7);
                    end;

                    trigger OnValidate()
                    begin
                        MATRIX_OnValidate(7);
                    end;
                }
                field(Column8; MATRIX_CellData[8] [1])
                {
                    Tooltip = 'Specifies the value of the column 8.';
                    ApplicationArea = All;
                    CaptionClass = '3,' + MATRIX_ColumnCaption[8];
                    Editable = MATRIX_CellEditable8;
                    Visible = MATRIX_CellEditable8;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        MATRIX_OnLookUp(8);
                    end;

                    trigger OnValidate()
                    begin
                        MATRIX_OnValidate(8);
                    end;
                }
                field(Column9; MATRIX_CellData[9] [1])
                {
                    Tooltip = 'Specifies the value of the column 9.';
                    ApplicationArea = All;
                    CaptionClass = '3,' + MATRIX_ColumnCaption[9];
                    Editable = MATRIX_CellEditable9;
                    Visible = MATRIX_CellEditable9;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        MATRIX_OnLookUp(9);
                    end;

                    trigger OnValidate()
                    begin
                        MATRIX_OnValidate(9);
                    end;
                }
                field(Column10; MATRIX_CellData[10] [1])
                {
                    Tooltip = 'Specifies the value of the column 10.';
                    ApplicationArea = All;
                    CaptionClass = '3,' + MATRIX_ColumnCaption[10];
                    Editable = MATRIX_CellEditable10;
                    Visible = MATRIX_CellEditable10;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        MATRIX_OnLookUp(10);
                    end;

                    trigger OnValidate()
                    begin
                        MATRIX_OnValidate(10);
                    end;
                }
                field(Column11; MATRIX_CellData[11] [1])
                {
                    Tooltip = 'Specifies the value of the column 11.';
                    ApplicationArea = All;
                    CaptionClass = '3,' + MATRIX_ColumnCaption[11];
                    Editable = MATRIX_CellEditable11;
                    Visible = MATRIX_CellEditable11;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        MATRIX_OnLookUp(11);
                    end;

                    trigger OnValidate()
                    begin
                        MATRIX_OnValidate(11);
                    end;
                }
                field(Column12; MATRIX_CellData[12] [1])
                {
                    Tooltip = 'Specifies the value of the column 12.';
                    ApplicationArea = All;
                    CaptionClass = '3,' + MATRIX_ColumnCaption[12];
                    Editable = MATRIX_CellEditable12;
                    Visible = MATRIX_CellEditable12;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        MATRIX_OnLookUp(12);
                    end;

                    trigger OnValidate()
                    begin
                        MATRIX_OnValidate(12);
                    end;
                }
            }
        }
        area(factboxes)
        {
            part(ItemPicturePart; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("BET FN Model No");
                SubPageView = sorting("No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("No."),
                              "Colour Code" = field("BET FN Model Colour");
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
            action("Previous Set")
            {
                ApplicationArea = All;
                Caption = 'Previous Set';
                Tooltip = 'Previous Set';
                Enabled = Prev_Enabled_G;
                Image = PreviousSet;

                trigger OnAction()
                begin
                    MATRIX_SetColumns(MATRIX_SetWanted::Previous);
                end;
            }
            action("Previous Column")
            {
                ApplicationArea = All;
                Caption = 'Previous Column';
                Tooltip = 'Previous Column';
                Enabled = Prev_Enabled_G;
                Image = PreviousRecord;

                trigger OnAction()
                begin
                    MATRIX_SetColumns(MATRIX_SetWanted::PreviousColumn);
                end;
            }
            action("Next Column")
            {
                ApplicationArea = All;
                Caption = 'Next Column';
                Tooltip = 'Next Column';
                Enabled = Next_Enabled_G;
                Image = NextRecord;

                trigger OnAction()
                begin
                    MATRIX_SetColumns(MATRIX_SetWanted::NextColumn);
                end;
            }
            action("Next Set")
            {
                ApplicationArea = All;
                Caption = 'Next Set';
                Tooltip = 'Next Set';
                Enabled = Next_Enabled_G;
                Image = NextSet;

                trigger OnAction()
                begin
                    MATRIX_SetColumns(MATRIX_SetWanted::Next);
                end;
            }
            action("Initialize (if only one colour for ingredient)")
            {
                ApplicationArea = All;
                Caption = 'Initialize (if only one colour for ingredient)';
                Tooltip = 'Initialize (if only one colour for ingredient)';
                Image = Insert;

                trigger OnAction()
                var
                    ProductionBOMMgt_LC: Codeunit "BET FN Prod BOM Mgt";
                    BomCertifiedErr: Label 'BOM %1 has status certified and can not be changed.', Comment = '%1';
                begin
                    if ProdBomHeader_GT.Status = ProdBomHeader_GT.Status::Certified then
                        Error(BomCertifiedErr, ProdBomHeader_GT."No.");
                    ProductionBOMMgt_LC.InitializeColour(ProdBomHeader_GT, Rec);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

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
                actionref("Initialize (if only one colour for ingredient)_Promoted"; "Initialize (if only one colour for ingredient)")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        MATRIX_CurrentColumnOrdinal_L: Integer;
    begin
        ProdBomHeader_GT.CalcFields("BET FN Model Description");
        for MATRIX_CurrentColumnOrdinal_L := 1 to MATRIX_ColCount do
            MATRIX_OnAfterGetRecord(MATRIX_CurrentColumnOrdinal_L);
    end;

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if ProdBomHeader_GT."No." <> '' then begin
            Rec.FilterGroup(10);
            Rec.SetRange("Production BOM No.", ProdBomHeader_GT."No.");
            Rec.SetRange("BET FN Base BOM", true);
            Rec.FilterGroup(0);
            MATRIX_SetColumns(MATRIX_SetWanted::Initial);
        end;

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        ProdBomHeader_GT: Record "Production BOM Header";
        ProdBOMMgt_GC: Codeunit "BET FN Prod BOM Mgt";
        xColour_G: Code[35];
        MATRIX_SetWanted: Option Initial,Previous,Same,Next,PreviousColumn,NextColumn;
        MATRIX_ColumnCaption: array[12] of Text[80];
        MATRIX_CellData: array[12, 2] of Code[35];
        MATRIX_FirstCode: Code[35];
        MATRIX_LastCode: Code[35];
        MATRIX_LeftCode: Code[35];
        MATRIX_RightCode: Code[35];
        MATRIX_ColCount: Integer;
        Prev_Enabled_G: Boolean;
        Next_Enabled_G: Boolean;
        MATRIX_CellEditable1: Boolean;
        MATRIX_CellEditable2: Boolean;
        MATRIX_CellEditable3: Boolean;
        MATRIX_CellEditable4: Boolean;
        MATRIX_CellEditable5: Boolean;
        MATRIX_CellEditable6: Boolean;
        MATRIX_CellEditable7: Boolean;
        MATRIX_CellEditable8: Boolean;
        MATRIX_CellEditable9: Boolean;
        MATRIX_CellEditable10: Boolean;
        MATRIX_CellEditable11: Boolean;
        MATRIX_CellEditable12: Boolean;
        UseAssignedColours: Boolean;

    procedure SetProdBom(var ProdHeader_PT: Record "Production BOM Header")
    begin
        ProdBomHeader_GT := ProdHeader_PT;
    end;

    local procedure MATRIX_OnValidate(ColumnID_P: Integer)
    begin
        if ColumnID_P > MATRIX_ColCount then begin
            MATRIX_CellData[ColumnID_P] [1] := '';
            CurrPage.Update();
            exit;
        end;
        ProdBomHeader_GT.TestField("BET FN Model No");
        xColour_G := MATRIX_CellData[ColumnID_P] [1];
        ProdBOMMgt_GC.MatrixColourInsertColour(Rec, MATRIX_CellData[ColumnID_P] [1], ProdBomHeader_GT."BET FN Model No", MATRIX_CellData[ColumnID_P] [2], xColour_G);

        CurrPage.Update();
    end;

    local procedure MATRIX_OnLookUp(ColumnID_P: Integer)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
    begin
        if ColumnID_P > MATRIX_ColCount then
            exit;
        xColour_G := MATRIX_CellData[ColumnID_P] [1];
        ColoursAssigned_LT.Reset();
        ColoursAssigned_LT.SetRange("Item No.", Rec."No.");
        if Page.RunModal(0, ColoursAssigned_LT) = Action::LookupOK then begin
            MATRIX_CellData[ColumnID_P] [1] := ColoursAssigned_LT."Colour Code";
            ProdBOMMgt_GC.MatrixColourInsertColour(Rec, MATRIX_CellData[ColumnID_P] [1], ProdBomHeader_GT."BET FN Model No", MATRIX_CellData[ColumnID_P] [2], xColour_G);
        end;
    end;

    local procedure MATRIX_OnAfterGetRecord(ColumnID_P: Integer)
    var
        ProdBOMCol_LT: Record "BET FN Prod BOM Colour Mtx";
    begin
        if ColumnID_P > MATRIX_ColCount then
            exit;
        MATRIX_CellData[ColumnID_P] [1] := '';

        ProdBOMCol_LT.Reset();
        ProdBOMCol_LT.SetRange("Production BOM No.", Rec."Production BOM No.");
        ProdBOMCol_LT.SetRange("Prod. BOM Line No. Base", Rec."Line No.");
        ProdBOMCol_LT.SetRange("Model Colour", MATRIX_CellData[ColumnID_P] [2]);
        if ProdBOMCol_LT.FindFirst() then
            MATRIX_CellData[ColumnID_P] [1] := ProdBOMCol_LT."Ingredient Colour";
    end;

    local procedure MATRIX_SetColumns(SetWanted_P: Option Initial,Previous,Same,Next,PreviousColumn,NextColumn)
    var
        MATRIX_Rec_LT: Record "BET FN Colours Assigned";
        i: Integer;
    begin
        if ProdBomHeader_GT."BET FN Model No" = '' then
            exit;
        for i := 1 to ArrayLen(MATRIX_ColumnCaption) do
            MATRIX_SetCellEditable(i, false);
        i := 0;
        Clear(MATRIX_ColumnCaption);
        Clear(MATRIX_CellData);
        MATRIX_Rec_LT.SetRange("Item No.", ProdBomHeader_GT."BET FN Model No");
        case SetWanted_P of
            SetWanted_P::Initial:
                begin
                    MATRIX_FirstCode := '';
                    MATRIX_LastCode := '';
                    if MATRIX_Rec_LT.FindSet() then begin
                        MATRIX_FirstCode := MATRIX_Rec_LT."Colour Code";
                        MATRIX_LeftCode := MATRIX_Rec_LT."Colour Code";
                        repeat
                            if (i + 1) <= ArrayLen(MATRIX_ColumnCaption) then begin
                                MATRIX_SetCell(i, MATRIX_Rec_LT."Colour Code", MATRIX_Rec_LT."Colour Description");
                                if i = ArrayLen(MATRIX_ColumnCaption) then
                                    MATRIX_RightCode := MATRIX_Rec_LT."Colour Code";
                            end;
                        until MATRIX_Rec_LT.Next() = 0;
                        MATRIX_LastCode := MATRIX_Rec_LT."Colour Code";
                        if MATRIX_RightCode = '' then
                            MATRIX_RightCode := MATRIX_LastCode;

                    end;
                end;
            SetWanted_P::Previous:
                begin
                    MATRIX_Rec_LT.Get(ProdBomHeader_GT."BET FN Model No", MATRIX_LeftCode);
                    if MATRIX_Rec_LT.Next(-ArrayLen(MATRIX_ColumnCaption) - 1) = 0 then
                        MATRIX_Rec_LT.FindFirst();
                    MATRIX_LeftCode := MATRIX_Rec_LT."Colour Code";
                    if MATRIX_Rec_LT.Next(ArrayLen(MATRIX_ColumnCaption) - 1) = 0 then
                        MATRIX_Rec_LT.FindLast();
                    MATRIX_RightCode := MATRIX_Rec_LT."Colour Code";
                    MATRIX_Rec_LT.SetRange("Colour Code", MATRIX_LeftCode, MATRIX_RightCode);
                    if MATRIX_Rec_LT.FindSet() then
                        repeat
                            MATRIX_SetCell(i, MATRIX_Rec_LT."Colour Code", MATRIX_Rec_LT."Colour Description");
                        until MATRIX_Rec_LT.Next() = 0;
                end;
            SetWanted_P::PreviousColumn:
                begin
                    MATRIX_Rec_LT.Get(ProdBomHeader_GT."BET FN Model No", MATRIX_LeftCode);
                    if MATRIX_Rec_LT.Next(-1) = 0 then
                        MATRIX_Rec_LT.FindFirst();
                    MATRIX_LeftCode := MATRIX_Rec_LT."Colour Code";
                    if MATRIX_Rec_LT.Next(ArrayLen(MATRIX_ColumnCaption) - 1) = 0 then
                        MATRIX_Rec_LT.FindLast();
                    MATRIX_RightCode := MATRIX_Rec_LT."Colour Code";
                    MATRIX_Rec_LT.SetRange("Colour Code", MATRIX_LeftCode, MATRIX_RightCode);
                    if MATRIX_Rec_LT.FindSet() then
                        repeat
                            MATRIX_SetCell(i, MATRIX_Rec_LT."Colour Code", MATRIX_Rec_LT."Colour Description");
                        until MATRIX_Rec_LT.Next() = 0;
                end;
            SetWanted_P::Next:
                begin
                    MATRIX_Rec_LT.Get(ProdBomHeader_GT."BET FN Model No", MATRIX_LeftCode);
                    if MATRIX_Rec_LT.Next(ArrayLen(MATRIX_ColumnCaption) + 1) = 0 then
                        MATRIX_Rec_LT.FindFirst();
                    MATRIX_LeftCode := MATRIX_Rec_LT."Colour Code";
                    if MATRIX_Rec_LT.Next(ArrayLen(MATRIX_ColumnCaption) - 1) = 0 then
                        MATRIX_Rec_LT.FindLast();
                    MATRIX_RightCode := MATRIX_Rec_LT."Colour Code";
                    MATRIX_Rec_LT.SetRange("Colour Code", MATRIX_LeftCode, MATRIX_RightCode);
                    if MATRIX_Rec_LT.FindSet() then
                        repeat
                            MATRIX_SetCell(i, MATRIX_Rec_LT."Colour Code", MATRIX_Rec_LT."Colour Description");
                        until MATRIX_Rec_LT.Next() = 0;
                end;
            SetWanted_P::NextColumn:
                begin
                    MATRIX_Rec_LT.Get(ProdBomHeader_GT."BET FN Model No", MATRIX_LeftCode);
                    if MATRIX_Rec_LT.Next() = 0 then
                        MATRIX_Rec_LT.FindFirst();
                    MATRIX_LeftCode := MATRIX_Rec_LT."Colour Code";
                    if MATRIX_Rec_LT.Next(ArrayLen(MATRIX_ColumnCaption) - 1) = 0 then
                        MATRIX_Rec_LT.FindLast();
                    MATRIX_RightCode := MATRIX_Rec_LT."Colour Code";
                    MATRIX_Rec_LT.SetRange("Colour Code", MATRIX_LeftCode, MATRIX_RightCode);
                    if MATRIX_Rec_LT.FindSet() then
                        repeat
                            MATRIX_SetCell(i, MATRIX_Rec_LT."Colour Code", MATRIX_Rec_LT."Colour Description");
                        until MATRIX_Rec_LT.Next() = 0;
                end;
        end;

        MATRIX_Rec_LT.SetRange("Item No.", ProdBomHeader_GT."BET FN Model No");
        MATRIX_Rec_LT.SetRange("Colour Code", MATRIX_LeftCode, MATRIX_RightCode);
        MATRIX_ColCount := MATRIX_Rec_LT.Count();
        Prev_Enabled_G := MATRIX_FirstCode <> MATRIX_LeftCode;
        Next_Enabled_G := MATRIX_LastCode <> MATRIX_RightCode;
        CurrPage.Update(false);
    end;

    procedure MATRIX_SetCell(var i_P: Integer; ColourCode_P: Code[35]; ColourText_P: Text)
    begin
        // BEDAV USC 04.11.15 ColourCode_P Code10=>Code35
        i_P += 1;
        MATRIX_SetCellEditable(i_P, true);
        MATRIX_CellData[i_P] [2] := ColourCode_P;
        MATRIX_ColumnCaption[i_P] := ColourCode_P + '  ' + ColourText_P;
        if MATRIX_ColumnCaption[i_P] = '' then
            MATRIX_ColumnCaption[i_P] := ' ';
    end;

    local procedure MATRIX_SetCellEditable(ColumnID_P: Integer; NewEditable_P: Boolean)
    begin
        case ColumnID_P of
            1:
                MATRIX_CellEditable1 := NewEditable_P;
            2:
                MATRIX_CellEditable2 := NewEditable_P;
            3:
                MATRIX_CellEditable3 := NewEditable_P;
            4:
                MATRIX_CellEditable4 := NewEditable_P;
            5:
                MATRIX_CellEditable5 := NewEditable_P;
            6:
                MATRIX_CellEditable6 := NewEditable_P;
            7:
                MATRIX_CellEditable7 := NewEditable_P;
            8:
                MATRIX_CellEditable8 := NewEditable_P;
            9:
                MATRIX_CellEditable9 := NewEditable_P;
            10:
                MATRIX_CellEditable10 := NewEditable_P;
            11:
                MATRIX_CellEditable11 := NewEditable_P;
            12:
                MATRIX_CellEditable12 := NewEditable_P;
        end;
    end;
}

