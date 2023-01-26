/// <summary>
/// 
/// 
/// Modules: [general-sales]
/// </summary>
page 5079331 "BET FN Sales Line Matrix"
{
    // BEDAV   LT  14.08.15 ItemDescr_G von Text 30  auf Text50
    // beterna ROP 13.06.18 #1141, Field 21..40
    // beterna CLI 17.10.2018 - #1222: Variablennamen und Verwendung geändert:
    //                             - "Lot CodeVisible" -> LotCodeVisible_G
    //                             - "Lot QuantityVisible" -> LotQuantityVisible_G
    //                             - "Lot QuantityEditable" -> LotQuantityEditable_G

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Sales Line Matrix';
    DataCaptionFields = "Document Type", "Document No.";
    PageType = Worksheet;
    SourceTable = "BET FN Sales Line Matrix";

    layout
    {
        area(content)
        {
            group("Sales Matrix")
            {
                Caption = 'Sales Matrix';
                group(Control1119402002)
                {
                    ShowCaption = false;
                    field("Show Sizes In Header"; ShowSizesInHeader_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if sizes will be shown in the header.';
                        Caption = 'Show Sizes in Header';
                    }
                }
            }
            repeater(Control1)
            {
                ShowCaption = false;
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                    Visible = false;
                }
                field("Line Type"; Rec."Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    Visible = false;
                }
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Lot Code"; Rec."Lot Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot Code.';
                    Visible = LotCodeVisible_G;
                }
                field("Lot Quantity"; Rec."Lot Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot Quantity.';
                    Editable = LotQuantityEditable_G;
                    Visible = LotQuantityVisible_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        LotQuantityOnAfterValidate();
                    end;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field("Assigned Order Line No."; Rec."Assigned Order Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Assigned Order Line No.';
                    Visible = false;
                }
                field("Size Line Line No."; Rec."Size Line Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Line Line No.';
                    Visible = false;
                }
                field("Field 1"; Rec."Field 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 1.';
                    CaptionClass = GetCaptionClassValue(1);
                    Editable = FieldEditable1_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize1_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field1_OnAfterValidate();
                    end;
                }
                field("Field 2"; Rec."Field 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 2.';
                    CaptionClass = GetCaptionClassValue(2);
                    Editable = FieldEditable2_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize2_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field2_OnAfterValidate();
                    end;
                }
                field("Field 3"; Rec."Field 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 3.';
                    CaptionClass = GetCaptionClassValue(3);
                    Editable = FieldEditable3_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize3_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field3_OnAfterValidate();
                    end;
                }
                field("Field 4"; Rec."Field 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 4.';
                    CaptionClass = GetCaptionClassValue(4);
                    Editable = FieldEditable4_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize4_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field4_OnAfterValidate();
                    end;
                }
                field("Field 5"; Rec."Field 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 5.';
                    CaptionClass = GetCaptionClassValue(5);
                    Editable = FieldEditable5_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize5_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field5_OnAfterValidate();
                    end;
                }
                field("Field 6"; Rec."Field 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 6.';
                    CaptionClass = GetCaptionClassValue(6);
                    Editable = FieldEditable6_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize6_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field6_OnAfterValidate();
                    end;
                }
                field("Field 7"; Rec."Field 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 7.';
                    CaptionClass = GetCaptionClassValue(7);
                    Editable = FieldEditable7_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize7_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field7_OnAfterValidate();
                    end;
                }
                field("Field 8"; Rec."Field 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 8.';
                    CaptionClass = GetCaptionClassValue(8);
                    Editable = FieldEditable8_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize8_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field8_OnAfterValidate();
                    end;
                }
                field("Field 9"; Rec."Field 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 9.';
                    CaptionClass = GetCaptionClassValue(9);
                    Editable = FieldEditable9_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize9_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field9_OnAfterValidate();
                    end;
                }
                field("Field 10"; Rec."Field 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 10.';
                    CaptionClass = GetCaptionClassValue(10);
                    Editable = FieldEditable10_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize10_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field10_OnAfterValidate();
                    end;
                }
                field("Field 11"; Rec."Field 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 11.';
                    CaptionClass = GetCaptionClassValue(11);
                    Editable = FieldEditable11_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize11_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field11_OnAfterValidate();
                    end;
                }
                field("Field 12"; Rec."Field 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 12.';
                    CaptionClass = GetCaptionClassValue(12);
                    Editable = FieldEditable12_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize12_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field12_OnAfterValidate();
                    end;
                }
                field("Field 13"; Rec."Field 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 13.';
                    CaptionClass = GetCaptionClassValue(13);
                    Editable = FieldEditable13_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize13_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field13_OnAfterValidate();
                    end;
                }
                field("Field 14"; Rec."Field 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 14.';
                    CaptionClass = GetCaptionClassValue(14);
                    Editable = FieldEditable14_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize14_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field14_OnAfterValidate();
                    end;
                }
                field("Field 15"; Rec."Field 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 15.';
                    CaptionClass = GetCaptionClassValue(15);
                    Editable = FieldEditable15_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize15_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field15_OnAfterValidate();
                    end;
                }
                field("Field 16"; Rec."Field 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 16.';
                    CaptionClass = GetCaptionClassValue(16);
                    Editable = FieldEditable16_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize16_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field16_OnAfterValidate();
                    end;
                }
                field("Field 17"; Rec."Field 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 17.';
                    CaptionClass = GetCaptionClassValue(17);
                    Editable = FieldEditable17_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize17_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field17_OnAfterValidate();
                    end;
                }
                field("Field 18"; Rec."Field 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 18.';
                    CaptionClass = GetCaptionClassValue(18);
                    Editable = FieldEditable18_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize18_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field18_OnAfterValidate();
                    end;
                }
                field("Field 19"; Rec."Field 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 19.';
                    CaptionClass = GetCaptionClassValue(19);
                    Editable = FieldEditable19_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize19_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field19_OnAfterValidate();
                    end;
                }
                field("Field 20"; Rec."Field 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 20.';
                    CaptionClass = GetCaptionClassValue(20);
                    Editable = FieldEditable20_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize20_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field20_OnAfterValidate();
                    end;
                }
                field("Field 21"; Rec."Field 21")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 21.';
                    CaptionClass = GetCaptionClassValue(21);
                    Editable = FieldEditable21_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize1_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field21_OnAfterValidate();
                    end;
                }
                field("Field 22"; Rec."Field 22")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 22.';
                    CaptionClass = GetCaptionClassValue(21);
                    Editable = FieldEditable22_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize2_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field22_OnAfterValidate();
                    end;
                }
                field("Field 23"; Rec."Field 23")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 23.';
                    CaptionClass = GetCaptionClassValue(23);
                    Editable = FieldEditable23_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize3_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field23_OnAfterValidate();
                    end;
                }
                field("Field 24"; Rec."Field 24")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 24.';
                    CaptionClass = GetCaptionClassValue(24);
                    Editable = FieldEditable24_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize4_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field24_OnAfterValidate();
                    end;
                }
                field("Field 25"; Rec."Field 25")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 25.';
                    CaptionClass = GetCaptionClassValue(25);
                    Editable = FieldEditable25_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize5_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field25_OnAfterValidate();
                    end;
                }
                field("Field 26"; Rec."Field 26")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 26.';
                    CaptionClass = GetCaptionClassValue(26);
                    Editable = FieldEditable26_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize6_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field26_OnAfterValidate();
                    end;
                }
                field("Field 27"; Rec."Field 27")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 27.';
                    CaptionClass = GetCaptionClassValue(27);
                    Editable = FieldEditable27_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize7_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field27_OnAfterValidate();
                    end;
                }
                field("Field 28"; Rec."Field 28")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 28.';
                    CaptionClass = GetCaptionClassValue(28);
                    Editable = FieldEditable28_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize8_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field28_OnAfterValidate();
                    end;
                }
                field("Field 29"; Rec."Field 29")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 29.';
                    CaptionClass = GetCaptionClassValue(29);
                    Editable = FieldEditable29_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize9_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field29_OnAfterValidate();
                    end;
                }
                field("Field 30"; Rec."Field 30")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 30.';
                    CaptionClass = GetCaptionClassValue(30);
                    Editable = FieldEditable30_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize10_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field30_OnAfterValidate();
                    end;
                }
                field("Field 31"; Rec."Field 31")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 31.';
                    CaptionClass = GetCaptionClassValue(31);
                    Editable = FieldEditable31_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize11_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field31_OnAfterValidate();
                    end;
                }
                field("Field 32"; Rec."Field 32")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 32.';
                    CaptionClass = GetCaptionClassValue(32);
                    Editable = FieldEditable32_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize12_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field32_OnAfterValidate();
                    end;
                }
                field("Field 33"; Rec."Field 33")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 33.';
                    CaptionClass = GetCaptionClassValue(33);
                    Editable = FieldEditable33_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize13_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field33_OnAfterValidate();
                    end;
                }
                field("Field 34"; Rec."Field 34")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 34.';
                    CaptionClass = GetCaptionClassValue(34);
                    Editable = FieldEditable34_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize14_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field34_OnAfterValidate();
                    end;
                }
                field("Field 35"; Rec."Field 35")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 35.';
                    CaptionClass = GetCaptionClassValue(35);
                    Editable = FieldEditable35_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize15_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field35_OnAfterValidate();
                    end;
                }
                field("Field 36"; Rec."Field 36")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 36.';
                    CaptionClass = GetCaptionClassValue(36);
                    Editable = FieldEditable36_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize16_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field36_OnAfterValidate();
                    end;
                }
                field("Field 37"; Rec."Field 37")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 37.';
                    CaptionClass = GetCaptionClassValue(37);
                    Editable = FieldEditable37_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize17_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field37_OnAfterValidate();
                    end;
                }
                field("Field 38"; Rec."Field 38")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 38.';
                    CaptionClass = GetCaptionClassValue(38);
                    Editable = FieldEditable38_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize18_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field38_OnAfterValidate();
                    end;
                }
                field("Field 39"; Rec."Field 39")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 39.';
                    CaptionClass = GetCaptionClassValue(39);
                    Editable = FieldEditable39_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize19_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field39_OnAfterValidate();
                    end;
                }
                field("Field 40"; Rec."Field 40")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 40.';
                    CaptionClass = GetCaptionClassValue(40);
                    Editable = FieldEditable40_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize20_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Field40_OnAfterValidate();
                    end;
                }
                field(Total; Rec.Total)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total.';
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount.';
                }
            }
        }
        area(factboxes)
        {
            part(Control1902175407; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
            part(Control1903326807; "Item Replenishment FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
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
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("&Show Price Lines")
                {
                    ApplicationArea = All;
                    Caption = '&Show Price Lines';
                    Tooltip = 'Show Price Lines';
                    Image = Price;

                    trigger OnAction()
                    begin
                        if not ShowPriceLine_G then begin
                            Rec.SetFilter("Line Type", '<>%1', Rec."Line Type"::Size);
                            ShowPriceLine_G := true;
                        end else begin
                            Rec.SetFilter("Line Type", '<>%1&<>%2&<>%3&<>%4&<>%5&<>%6',
                            Rec."Line Type"::Size,
                            Rec."Line Type"::"Size Run",
                            Rec."Line Type"::"Unit Cost",
                            Rec."Line Type"::"Gross S. Price",
                            Rec."Line Type"::"Label Price",
                            Rec."Line Type"::"Print Size");
                            ShowPriceLine_G := false;
                        end;
                    end;
                }
                separator(Action69)
                {
                }
                action("&Transfer Matrix")
                {
                    ApplicationArea = All;
                    Caption = '&Transfer Matrix';
                    Tooltip = 'Open Transfer Matrix';
                    Image = CalculateLines;
                    ShortCutKey = 'Alt+M';

                    trigger OnAction()
                    begin
                        Rec.DisbandMatrixlineSale(Rec);
                        CurrPage.Close();
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Transfer Matrix_Promoted"; "&Transfer Matrix")
                {
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        Clear(SizeCaption_G);
        if (Rec."Size Run" <> '') and ShowSizesInHeader_G then begin
            Matrix_GT.Reset();
            Matrix_GT.SetRange("Document Class", Rec."Document Class"::Sale);
            Matrix_GT.SetRange("Document Type", Rec."Document Type");
            Matrix_GT.SetRange("Document No.", Rec."Document No.");
            Matrix_GT.SetRange("Item No.", Rec."Item No.");
            Matrix_GT.SetRange("Size Run", Rec."Size Run");
            Matrix_GT.SetRange("Line Type", Rec."Line Type"::Size);
            if Matrix_GT.Find('-') then
                ShowSize(Matrix_GT);
        end;
    end;

    trigger OnAfterGetRecord()
    begin
        Clear(ItemDescr_G);
        if Item_GT.Get(Rec."Item No.") then begin
            ItemDescr_G[1] := Item_GT."No.";
            ItemDescr_G[2] := Item_GT.Description;
            ItemDescr_G[3] := Item_GT."Description 2";
        end;

        Field1_OnFormat();
        Field2_OnFormat();
        Field3_OnFormat();
        Field4_OnFormat();
        Field5_OnFormat();
        Field6_OnFormat();
        Field7_OnFormat();
        Field8_OnFormat();
        Field9_OnFormat();
        Field10_OnFormat();
        Field11_OnFormat();
        Field12_OnFormat();
        Field13_OnFormat();
        Field14_OnFormat();
        Field15_OnFormat();
        Field16_OnFormat();
        Field17_OnFormat();
        Field18_OnFormat();
        Field19_OnFormat();
        Field20_OnFormat();

        //FN ROP 13.06.18...
        Field21_OnFormat();
        Field22_OnFormat();
        Field23_OnFormat();
        Field24_OnFormat();
        Field25_OnFormat();
        Field26_OnFormat();
        Field27_OnFormat();
        Field28_OnFormat();
        Field29_OnFormat();
        Field30_OnFormat();
        Field31_OnFormat();
        Field32_OnFormat();
        Field33_OnFormat();
        Field34_OnFormat();
        Field35_OnFormat();
        Field36_OnFormat();
        Field37_OnFormat();
        Field38_OnFormat();
        Field39_OnFormat();
        Field40_OnFormat();
        // ...FN ROP 13.06.18
    end;

    trigger OnClosePage()
    begin
        MatrixLine_GT.SetRange("Document Class", Rec."Document Class");
        MatrixLine_GT.SetRange("Document Type", Rec."Document Type");
        MatrixLine_GT.SetRange("Document No.", Rec."Document No.");
        MatrixLine_GT.DeleteAll();
    end;

    trigger OnInit()
    begin
        FieldEditable1_G := true;
        FieldEditable2_G := true;
        FieldEditable3_G := true;
        FieldEditable4_G := true;
        FieldEditable5_G := true;
        FieldEditable6_G := true;
        FieldEditable7_G := true;
        FieldEditable8_G := true;
        FieldEditable9_G := true;
        FieldEditable10_G := true;
        FieldEditable11_G := true;
        FieldEditable12_G := true;
        FieldEditable13_G := true;
        FieldEditable14_G := true;
        FieldEditable15_G := true;
        FieldEditable16_G := true;
        FieldEditable17_G := true;
        FieldEditable18_G := true;
        FieldEditable19_G := true;
        FieldEditable20_G := true;

        //FN ROP 13.06.18...
        FieldEditable21_G := true;
        FieldEditable22_G := true;
        FieldEditable23_G := true;
        FieldEditable24_G := true;
        FieldEditable25_G := true;
        FieldEditable26_G := true;
        FieldEditable27_G := true;
        FieldEditable28_G := true;
        FieldEditable29_G := true;
        FieldEditable30_G := true;
        FieldEditable31_G := true;
        FieldEditable32_G := true;
        FieldEditable33_G := true;
        FieldEditable34_G := true;
        FieldEditable35_G := true;
        FieldEditable36_G := true;
        FieldEditable37_G := true;
        FieldEditable38_G := true;
        FieldEditable39_G := true;
        FieldEditable40_G := true;
        // ...FN ROP 13.06.18

        LotQuantityEditable_G := true;
        LotQuantityVisible_G := true;
        LotCodeVisible_G := true;
    end;

    trigger OnOpenPage()
    begin
        if SalesLine_GT."Document No." <> '' then begin
            Rec.SetRange("Document Class", Rec."Document Class"::Sale);
            Rec.SetRange("Document Type", SalesLine_GT."Document Type");
            Rec.SetRange("Document No.", SalesLine_GT."Document No.");
            Rec.Find('-');
        end;

        ShowPriceLine_G := false;
        Rec.SetFilter("Line Type", '<>%1&<>%2&<>%3&<>%4&<>%5',
        Rec."Line Type"::"Size Run",
        Rec."Line Type"::"Unit Cost",
        Rec."Line Type"::"Gross S. Price",
        Rec."Line Type"::"Label Price",
        Rec."Line Type"::"Print Size");

        if SalesLine_GT."BET FN Lot Code" = '' then begin
            LotCodeVisible_G := false;
            LotQuantityVisible_G := false;
        end;
    end;

    var
        MatrixLine_GT: Record "BET FN Sales Line Matrix";
        Matrix_GT: Record "BET FN Sales Line Matrix";
        Item_GT: Record Item;
        SalesLine_GT: Record "Sales Line";
        ShowPriceLine_G: Boolean;
        SizeCaption_G: array[40] of Code[30];
        ItemDescr_G: array[3] of Text[50];
        ShowSizesInHeader_G: Boolean;
        [InDataSet]
        LotCodeVisible_G: Boolean;
        [InDataSet]
        LotQuantityVisible_G: Boolean;
        [InDataSet]
        FieldEmphasize1_G: Boolean;
        [InDataSet]
        FieldEmphasize2_G: Boolean;
        [InDataSet]
        FieldEmphasize3_G: Boolean;
        [InDataSet]
        FieldEmphasize4_G: Boolean;
        [InDataSet]
        FieldEmphasize5_G: Boolean;
        [InDataSet]
        FieldEmphasize6_G: Boolean;
        [InDataSet]
        FieldEmphasize7_G: Boolean;
        [InDataSet]
        FieldEmphasize8_G: Boolean;
        [InDataSet]
        FieldEmphasize9_G: Boolean;
        [InDataSet]
        FieldEmphasize10_G: Boolean;
        [InDataSet]
        FieldEmphasize11_G: Boolean;
        [InDataSet]
        FieldEmphasize12_G: Boolean;
        [InDataSet]
        FieldEmphasize13_G: Boolean;
        [InDataSet]
        FieldEmphasize14_G: Boolean;
        [InDataSet]
        FieldEmphasize15_G: Boolean;
        [InDataSet]
        FieldEmphasize16_G: Boolean;
        [InDataSet]
        FieldEmphasize17_G: Boolean;
        [InDataSet]
        FieldEmphasize18_G: Boolean;
        [InDataSet]
        FieldEmphasize19_G: Boolean;
        [InDataSet]
        FieldEmphasize20_G: Boolean;
        [InDataSet]
        FieldEmphasize21_G: Boolean;
        [InDataSet]
        FieldEmphasize22_G: Boolean;
        [InDataSet]
        FieldEmphasize23_G: Boolean;
        [InDataSet]
        FieldEmphasize24_G: Boolean;
        [InDataSet]
        FieldEmphasize25_G: Boolean;
        [InDataSet]
        FieldEmphasize26_G: Boolean;
        [InDataSet]
        FieldEmphasize27_G: Boolean;
        [InDataSet]
        FieldEmphasize28_G: Boolean;
        [InDataSet]
        FieldEmphasize29_G: Boolean;
        [InDataSet]
        FieldEmphasize30_G: Boolean;
        [InDataSet]
        FieldEmphasize31_G: Boolean;
        [InDataSet]
        FieldEmphasize32_G: Boolean;
        [InDataSet]
        FieldEmphasize33_G: Boolean;
        [InDataSet]
        FieldEmphasize34_G: Boolean;
        [InDataSet]
        FieldEmphasize35_G: Boolean;
        [InDataSet]
        FieldEmphasize36_G: Boolean;
        [InDataSet]
        FieldEmphasize37_G: Boolean;
        [InDataSet]
        FieldEmphasize38_G: Boolean;
        [InDataSet]
        FieldEmphasize39_G: Boolean;
        [InDataSet]
        FieldEmphasize40_G: Boolean;
        [InDataSet]
        LotQuantityEditable_G: Boolean;
        [InDataSet]
        FieldEditable1_G: Boolean;
        [InDataSet]
        FieldEditable2_G: Boolean;
        [InDataSet]
        FieldEditable3_G: Boolean;
        [InDataSet]
        FieldEditable4_G: Boolean;
        [InDataSet]
        FieldEditable5_G: Boolean;
        [InDataSet]
        FieldEditable6_G: Boolean;
        [InDataSet]
        FieldEditable7_G: Boolean;
        [InDataSet]
        FieldEditable8_G: Boolean;
        [InDataSet]
        FieldEditable9_G: Boolean;
        [InDataSet]
        FieldEditable10_G: Boolean;
        [InDataSet]
        FieldEditable11_G: Boolean;
        [InDataSet]
        FieldEditable12_G: Boolean;
        [InDataSet]
        FieldEditable13_G: Boolean;
        [InDataSet]
        FieldEditable14_G: Boolean;
        [InDataSet]
        FieldEditable15_G: Boolean;
        [InDataSet]
        FieldEditable16_G: Boolean;
        [InDataSet]
        FieldEditable17_G: Boolean;
        [InDataSet]
        FieldEditable18_G: Boolean;
        [InDataSet]
        FieldEditable19_G: Boolean;
        [InDataSet]
        FieldEditable20_G: Boolean;
        [InDataSet]
        FieldEditable21_G: Boolean;
        [InDataSet]
        FieldEditable22_G: Boolean;
        [InDataSet]
        FieldEditable23_G: Boolean;
        [InDataSet]
        FieldEditable24_G: Boolean;
        [InDataSet]
        FieldEditable25_G: Boolean;
        [InDataSet]
        FieldEditable26_G: Boolean;
        [InDataSet]
        FieldEditable27_G: Boolean;
        [InDataSet]
        FieldEditable28_G: Boolean;
        [InDataSet]
        FieldEditable29_G: Boolean;
        [InDataSet]
        FieldEditable30_G: Boolean;
        [InDataSet]
        FieldEditable31_G: Boolean;
        [InDataSet]
        FieldEditable32_G: Boolean;
        [InDataSet]
        FieldEditable33_G: Boolean;
        [InDataSet]
        FieldEditable34_G: Boolean;
        [InDataSet]
        FieldEditable35_G: Boolean;
        [InDataSet]
        FieldEditable36_G: Boolean;
        [InDataSet]
        FieldEditable37_G: Boolean;
        [InDataSet]
        FieldEditable38_G: Boolean;
        [InDataSet]
        FieldEditable39_G: Boolean;
        [InDataSet]
        FieldEditable40_G: Boolean;

    procedure ShowSize(SizeRunLine_PT: Record "BET FN Sales Line Matrix")
    begin
        Clear(SizeCaption_G);
        SizeCaption_G[1] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '1' + ',' + SizeRunLine_PT."Field 1";
        SizeCaption_G[2] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '2' + ',' + SizeRunLine_PT."Field 2";
        SizeCaption_G[3] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '3' + ',' + SizeRunLine_PT."Field 3";
        SizeCaption_G[4] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '4' + ',' + SizeRunLine_PT."Field 4";
        SizeCaption_G[5] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '5' + ',' + SizeRunLine_PT."Field 5";
        SizeCaption_G[6] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '6' + ',' + SizeRunLine_PT."Field 6";
        SizeCaption_G[7] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '7' + ',' + SizeRunLine_PT."Field 7";
        SizeCaption_G[8] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '8' + ',' + SizeRunLine_PT."Field 8";
        SizeCaption_G[9] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '9' + ',' + SizeRunLine_PT."Field 9";
        SizeCaption_G[10] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '10' + ',' + SizeRunLine_PT."Field 10";
        SizeCaption_G[11] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '11' + ',' + SizeRunLine_PT."Field 11";
        SizeCaption_G[12] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '12' + ',' + SizeRunLine_PT."Field 12";
        SizeCaption_G[13] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '13' + ',' + SizeRunLine_PT."Field 13";
        SizeCaption_G[14] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '14' + ',' + SizeRunLine_PT."Field 14";
        SizeCaption_G[15] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '15' + ',' + SizeRunLine_PT."Field 15";
        SizeCaption_G[16] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '16' + ',' + SizeRunLine_PT."Field 16";
        SizeCaption_G[17] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '17' + ',' + SizeRunLine_PT."Field 17";
        SizeCaption_G[18] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '18' + ',' + SizeRunLine_PT."Field 18";
        SizeCaption_G[19] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '19' + ',' + SizeRunLine_PT."Field 19";
        SizeCaption_G[20] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '20' + ',' + SizeRunLine_PT."Field 20";

        //FN ROP 13.06.18...
        SizeCaption_G[21] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '21' + ',' + SizeRunLine_PT."Field 21";
        SizeCaption_G[22] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '22' + ',' + SizeRunLine_PT."Field 22";
        SizeCaption_G[23] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '23' + ',' + SizeRunLine_PT."Field 23";
        SizeCaption_G[24] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '24' + ',' + SizeRunLine_PT."Field 24";
        SizeCaption_G[25] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '25' + ',' + SizeRunLine_PT."Field 25";
        SizeCaption_G[26] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '26' + ',' + SizeRunLine_PT."Field 26";
        SizeCaption_G[27] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '27' + ',' + SizeRunLine_PT."Field 27";
        SizeCaption_G[28] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '28' + ',' + SizeRunLine_PT."Field 28";
        SizeCaption_G[29] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '29' + ',' + SizeRunLine_PT."Field 29";
        SizeCaption_G[30] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '30' + ',' + SizeRunLine_PT."Field 30";
        SizeCaption_G[31] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '31' + ',' + SizeRunLine_PT."Field 31";
        SizeCaption_G[32] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '32' + ',' + SizeRunLine_PT."Field 32";
        SizeCaption_G[33] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '33' + ',' + SizeRunLine_PT."Field 33";
        SizeCaption_G[34] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '34' + ',' + SizeRunLine_PT."Field 34";
        SizeCaption_G[35] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '35' + ',' + SizeRunLine_PT."Field 35";
        SizeCaption_G[36] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '36' + ',' + SizeRunLine_PT."Field 36";
        SizeCaption_G[37] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '37' + ',' + SizeRunLine_PT."Field 37";
        SizeCaption_G[38] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '38' + ',' + SizeRunLine_PT."Field 38";
        SizeCaption_G[39] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '39' + ',' + SizeRunLine_PT."Field 39";
        SizeCaption_G[40] := '11,' + ConvertStr(SizeRunLine_PT."Size Run", ',', '.') + ',' + '40' + ',' + SizeRunLine_PT."Field 40";
        // ...FN ROP 13.06.18
    end;

    procedure CheckVariantExists(LotLine_PT: Record "BET FN Sales Line Matrix"; FieldNo_P: Integer) ItemVarFound: Boolean
    var
        ItemVar_LT: Record "Item Variant";
        LotSizeLine_LT: Record "BET FN Sales Line Matrix";
        LotSizeLineRef_LTR: RecordRef;
        LotSizeLineFieldRef_L: FieldRef;
        SizeCode_L: Code[10];
    begin
        ItemVarFound := false;
        if LotLine_PT."Line Type" = LotLine_PT."Line Type"::"Qty." then begin
            LotSizeLine_LT.SetRange("Document Class", LotLine_PT."Document Class");
            LotSizeLine_LT.SetRange("Document Type", LotLine_PT."Document Type");
            LotSizeLine_LT.SetRange("Document No.", LotLine_PT."Document No.");
            LotSizeLine_LT.SetRange("Item No.", LotLine_PT."Item No.");
            LotSizeLine_LT.SetRange("Size Run", LotLine_PT."Size Run");
            LotSizeLine_LT.SetRange("Line Type", LotSizeLine_LT."Line Type"::Size);
            LotSizeLine_LT.SetFilter("Entry No.", '<%1', LotLine_PT."Entry No.");
            if LotSizeLine_LT.Find('+') then begin
                LotSizeLineRef_LTR.GetTable(LotSizeLine_LT);
                LotSizeLineFieldRef_L := LotSizeLineRef_LTR.Field(FieldNo_P);
                SizeCode_L := Format(LotSizeLineFieldRef_L.Value());
                ItemVar_LT.SetRange("Item No.", LotLine_PT."Item No.");
                ItemVar_LT.SetRange("BET FN Size Run", LotLine_PT."Size Run");
                ItemVar_LT.SetRange("BET FN Colour", LotLine_PT.Colour);
                ItemVar_LT.SetRange("BET FN Size", SizeCode_L);
                if not ItemVar_LT.IsEmpty() then
                    ItemVarFound := true
            end;
        end;
    end;

    procedure DefPrefacing(SalesLine_PT: Record "Sales Line"; Prefacing_P: Boolean)
    begin
        Rec.Prefacing := Prefacing_P;
        SalesLine_GT := SalesLine_PT;
    end;

    local procedure SetFieldsEditable()
    var
        Editable_L: Boolean;
    begin
        Editable_L := (Rec."Line Type" = Rec."Line Type"::"Qty.") and (Rec."Lot Code" <> '');
        LotQuantityEditable_G := Editable_L;

        if Rec."Line Type" in
          [Rec."Line Type"::Size, Rec."Line Type"::"Size Run", Rec."Line Type"::"Print Size", Rec."Line Type"::Total, Rec."Line Type"::Amount,
           Rec."Line Type"::"Unit Cost"]
        then begin
            Editable_L := false;
            FieldEditable1_G := Editable_L;
            FieldEditable2_G := Editable_L;
            FieldEditable3_G := Editable_L;
            FieldEditable4_G := Editable_L;
            FieldEditable5_G := Editable_L;
            FieldEditable6_G := Editable_L;
            FieldEditable7_G := Editable_L;
            FieldEditable8_G := Editable_L;
            FieldEditable9_G := Editable_L;
            FieldEditable10_G := Editable_L;
            FieldEditable11_G := Editable_L;
            FieldEditable12_G := Editable_L;
            FieldEditable13_G := Editable_L;
            FieldEditable14_G := Editable_L;
            FieldEditable15_G := Editable_L;
            FieldEditable16_G := Editable_L;
            FieldEditable17_G := Editable_L;
            FieldEditable18_G := Editable_L;
            FieldEditable19_G := Editable_L;
            FieldEditable20_G := Editable_L;

            //FN ROP 13.06.18...
            FieldEditable21_G := Editable_L;
            FieldEditable22_G := Editable_L;
            FieldEditable23_G := Editable_L;
            FieldEditable24_G := Editable_L;
            FieldEditable25_G := Editable_L;
            FieldEditable26_G := Editable_L;
            FieldEditable27_G := Editable_L;
            FieldEditable28_G := Editable_L;
            FieldEditable29_G := Editable_L;
            FieldEditable30_G := Editable_L;
            FieldEditable31_G := Editable_L;
            FieldEditable32_G := Editable_L;
            FieldEditable33_G := Editable_L;
            FieldEditable34_G := Editable_L;
            FieldEditable35_G := Editable_L;
            FieldEditable36_G := Editable_L;
            FieldEditable37_G := Editable_L;
            FieldEditable38_G := Editable_L;
            FieldEditable39_G := Editable_L;
            FieldEditable40_G := Editable_L;
            // ...FN ROP 13.06.18
        end else begin
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 1"));
            FieldEditable1_G := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 2"));
            FieldEditable2_G := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 3"));
            FieldEditable3_G := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 4"));
            FieldEditable4_G := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 5"));
            FieldEditable5_G := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 6"));
            FieldEditable6_G := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 7"));
            FieldEditable7_G := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 8"));
            FieldEditable8_G := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 9"));
            FieldEditable9_G := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 10"));
            FieldEditable10_G := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 11"));
            FieldEditable11_G := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 12"));
            FieldEditable12_G := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 13"));
            FieldEditable13_G := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 14"));
            FieldEditable14_G := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 15"));
            FieldEditable15_G := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 16"));
            FieldEditable16_G := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 17"));
            FieldEditable17_G := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 18"));
            FieldEditable18_G := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 19"));
            FieldEditable19_G := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 20"));
            FieldEditable20_G := Editable_L;

            //FN ROP 13.06.18...
            FieldEditable21_G := CheckVariantExists(Rec, Rec.FieldNo("Field 21"));
            FieldEditable22_G := CheckVariantExists(Rec, Rec.FieldNo("Field 22"));
            FieldEditable23_G := CheckVariantExists(Rec, Rec.FieldNo("Field 23"));
            FieldEditable24_G := CheckVariantExists(Rec, Rec.FieldNo("Field 24"));
            FieldEditable25_G := CheckVariantExists(Rec, Rec.FieldNo("Field 25"));
            FieldEditable26_G := CheckVariantExists(Rec, Rec.FieldNo("Field 26"));
            FieldEditable27_G := CheckVariantExists(Rec, Rec.FieldNo("Field 27"));
            FieldEditable28_G := CheckVariantExists(Rec, Rec.FieldNo("Field 28"));
            FieldEditable29_G := CheckVariantExists(Rec, Rec.FieldNo("Field 29"));
            FieldEditable30_G := CheckVariantExists(Rec, Rec.FieldNo("Field 30"));
            FieldEditable31_G := CheckVariantExists(Rec, Rec.FieldNo("Field 31"));
            FieldEditable32_G := CheckVariantExists(Rec, Rec.FieldNo("Field 32"));
            FieldEditable33_G := CheckVariantExists(Rec, Rec.FieldNo("Field 33"));
            FieldEditable34_G := CheckVariantExists(Rec, Rec.FieldNo("Field 34"));
            FieldEditable35_G := CheckVariantExists(Rec, Rec.FieldNo("Field 35"));
            FieldEditable36_G := CheckVariantExists(Rec, Rec.FieldNo("Field 36"));
            FieldEditable37_G := CheckVariantExists(Rec, Rec.FieldNo("Field 37"));
            FieldEditable38_G := CheckVariantExists(Rec, Rec.FieldNo("Field 38"));
            FieldEditable39_G := CheckVariantExists(Rec, Rec.FieldNo("Field 39"));
            FieldEditable40_G := CheckVariantExists(Rec, Rec.FieldNo("Field 40"));
            // ...FN ROP 13.06.18

        end;
    end;

    local procedure LotQuantityOnAfterValidate()
    begin
        Rec.UpdateLotQuantity(Rec);
        Rec.AddUp(Rec);
        CurrPage.Update(false);
    end;

    local procedure GetCaptionClassValue(FieldNo_P: Integer): Text
    var
        RecordRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
    begin
        // LW 07.02.2013
        if SizeCaption_G[FieldNo_P] = '' then begin
            RecordRef_LRR.GetTable(Rec);
            FieldRef_LFR := RecordRef_LRR.Field(FieldNo_P + (Rec.FieldNo("Field 1") - 1));
            exit(FieldRef_LFR.Caption());
        end else
            exit(SizeCaption_G[FieldNo_P]);
    end;

    local procedure Field1_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 1" := Rec.FormatCell(Rec, 401);
        CurrPage.Update(false);
    end;

    local procedure Field2_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 2" := Rec.FormatCell(Rec, 402);
        CurrPage.Update(false);
    end;

    local procedure Field3_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 3" := Rec.FormatCell(Rec, 403);
        CurrPage.Update(false);
    end;

    local procedure Field4_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 4" := Rec.FormatCell(Rec, 404);
        CurrPage.Update(false);
    end;

    local procedure Field5_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 5" := Rec.FormatCell(Rec, 405);
        CurrPage.Update(false);
    end;

    local procedure Field6_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 6" := Rec.FormatCell(Rec, 406);
        CurrPage.Update(false);
    end;

    local procedure Field7_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 7" := Rec.FormatCell(Rec, 407);
        CurrPage.Update(false);
    end;

    local procedure Field8_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 8" := Rec.FormatCell(Rec, 408);
        CurrPage.Update(false);
    end;

    local procedure Field9_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 9" := Rec.FormatCell(Rec, 409);
        CurrPage.Update(false);
    end;

    local procedure Field10_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 10" := Rec.FormatCell(Rec, 410);
        CurrPage.Update(false);
    end;

    local procedure Field11_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 11" := Rec.FormatCell(Rec, 411);
        CurrPage.Update(false);
    end;

    local procedure Field12_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 12" := Rec.FormatCell(Rec, 412);
        CurrPage.Update(false);
    end;

    local procedure Field13_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 13" := Rec.FormatCell(Rec, 413);
        CurrPage.Update(false);
    end;

    local procedure Field14_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 14" := Rec.FormatCell(Rec, 414);
        CurrPage.Update(false);
    end;

    local procedure Field15_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 15" := Rec.FormatCell(Rec, 415);
        CurrPage.Update(false);
    end;

    local procedure Field16_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 16" := Rec.FormatCell(Rec, 416);
        CurrPage.Update(false);
    end;

    local procedure Field17_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 17" := Rec.FormatCell(Rec, 417);
        CurrPage.Update(false);
    end;

    local procedure Field18_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 18" := Rec.FormatCell(Rec, 418);
        CurrPage.Update(false);
    end;

    local procedure Field19_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 19" := Rec.FormatCell(Rec, 419);
        CurrPage.Update(false);
    end;

    local procedure Field20_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 20" := Rec.FormatCell(Rec, 420);
        CurrPage.Update(false);
    end;

    local procedure Field21_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 21" := Rec.FormatCell(Rec, Rec.FieldNo("Field 21"));
        CurrPage.Update(false);
    end;

    local procedure Field22_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 22" := Rec.FormatCell(Rec, Rec.FieldNo("Field 22"));
        CurrPage.Update(false);
    end;

    local procedure Field23_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 23" := Rec.FormatCell(Rec, Rec.FieldNo("Field 23"));
        CurrPage.Update(false);
    end;

    local procedure Field24_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 24" := Rec.FormatCell(Rec, Rec.FieldNo("Field 24"));
        CurrPage.Update(false);
    end;

    local procedure Field25_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 25" := Rec.FormatCell(Rec, Rec.FieldNo("Field 25"));
        CurrPage.Update(false);
    end;

    local procedure Field26_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 26" := Rec.FormatCell(Rec, Rec.FieldNo("Field 26"));
        CurrPage.Update(false);
    end;

    local procedure Field27_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 27" := Rec.FormatCell(Rec, Rec.FieldNo("Field 27"));
        CurrPage.Update(false);
    end;

    local procedure Field28_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 28" := Rec.FormatCell(Rec, Rec.FieldNo("Field 28"));
        CurrPage.Update(false);
    end;

    local procedure Field29_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 29" := Rec.FormatCell(Rec, Rec.FieldNo("Field 29"));
        CurrPage.Update(false);
    end;

    local procedure Field30_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 30" := Rec.FormatCell(Rec, Rec.FieldNo("Field 30"));
        CurrPage.Update(false);
    end;

    local procedure Field31_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 31" := Rec.FormatCell(Rec, Rec.FieldNo("Field 31"));
        CurrPage.Update(false);
    end;

    local procedure Field32_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 32" := Rec.FormatCell(Rec, Rec.FieldNo("Field 32"));
        CurrPage.Update(false);
    end;

    local procedure Field33_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 33" := Rec.FormatCell(Rec, Rec.FieldNo("Field 33"));
        CurrPage.Update(false);
    end;

    local procedure Field34_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 34" := Rec.FormatCell(Rec, Rec.FieldNo("Field 34"));
        CurrPage.Update(false);
    end;

    local procedure Field35_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 35" := Rec.FormatCell(Rec, Rec.FieldNo("Field 35"));
        CurrPage.Update(false);
    end;

    local procedure Field36_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 36" := Rec.FormatCell(Rec, Rec.FieldNo("Field 36"));
        CurrPage.Update(false);
    end;

    local procedure Field37_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 37" := Rec.FormatCell(Rec, Rec.FieldNo("Field 37"));
        CurrPage.Update(false);
    end;

    local procedure Field38_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 38" := Rec.FormatCell(Rec, Rec.FieldNo("Field 38"));
        CurrPage.Update(false);
    end;

    local procedure Field39_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 39" := Rec.FormatCell(Rec, Rec.FieldNo("Field 39"));
        CurrPage.Update(false);
    end;

    local procedure Field40_OnAfterValidate()
    begin
        Rec.AddUp(Rec);
        Rec."Field 40" := Rec.FormatCell(Rec, Rec.FieldNo("Field 40"));
        CurrPage.Update(false);
    end;

    local procedure Field1_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize1_G := true
        else
            FieldEmphasize1_G := false;
    end;

    local procedure Field2_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize2_G := true
        else
            FieldEmphasize2_G := false;
    end;

    local procedure Field3_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize3_G := true
        else
            FieldEmphasize3_G := false;
    end;

    local procedure Field4_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize4_G := true
        else
            FieldEmphasize4_G := false;
    end;

    local procedure Field5_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize5_G := true
        else
            FieldEmphasize5_G := false;
    end;

    local procedure Field6_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize6_G := true
        else
            FieldEmphasize6_G := false;
    end;

    local procedure Field7_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize7_G := true
        else
            FieldEmphasize7_G := false;
    end;

    local procedure Field8_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize8_G := true
        else
            FieldEmphasize8_G := false;
    end;

    local procedure Field9_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize9_G := true
        else
            FieldEmphasize9_G := false;
    end;

    local procedure Field10_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize10_G := true
        else
            FieldEmphasize10_G := false;
    end;

    local procedure Field11_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize11_G := true
        else
            FieldEmphasize11_G := false;
    end;

    local procedure Field12_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize12_G := true
        else
            FieldEmphasize12_G := false;
    end;

    local procedure Field13_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize13_G := true
        else
            FieldEmphasize13_G := false;
    end;

    local procedure Field14_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize14_G := true
        else
            FieldEmphasize14_G := false;
    end;

    local procedure Field15_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize15_G := true
        else
            FieldEmphasize15_G := false;
    end;

    local procedure Field16_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize16_G := true
        else
            FieldEmphasize16_G := false;
    end;

    local procedure Field17_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize17_G := true
        else
            FieldEmphasize17_G := false;
    end;

    local procedure Field18_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize18_G := true
        else
            FieldEmphasize18_G := false;
    end;

    local procedure Field19_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize19_G := true
        else
            FieldEmphasize19_G := false;
    end;

    local procedure Field20_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize20_G := true
        else
            FieldEmphasize20_G := false;
    end;

    local procedure Field21_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize21_G := true
        else
            FieldEmphasize21_G := false;
    end;

    local procedure Field22_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize22_G := true
        else
            FieldEmphasize22_G := false;
    end;

    local procedure Field23_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize23_G := true
        else
            FieldEmphasize23_G := false;
    end;

    local procedure Field24_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize24_G := true
        else
            FieldEmphasize24_G := false;
    end;

    local procedure Field25_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize25_G := true
        else
            FieldEmphasize25_G := false;
    end;

    local procedure Field26_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize26_G := true
        else
            FieldEmphasize26_G := false;
    end;

    local procedure Field27_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize27_G := true
        else
            FieldEmphasize27_G := false;
    end;

    local procedure Field28_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize28_G := true
        else
            FieldEmphasize28_G := false;
    end;

    local procedure Field29_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize29_G := true
        else
            FieldEmphasize29_G := false;
    end;

    local procedure Field30_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize30_G := true
        else
            FieldEmphasize30_G := false;
    end;

    local procedure Field31_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize31_G := true
        else
            FieldEmphasize31_G := false;
    end;

    local procedure Field32_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize32_G := true
        else
            FieldEmphasize32_G := false;
    end;

    local procedure Field33_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize33_G := true
        else
            FieldEmphasize33_G := false;
    end;

    local procedure Field34_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize34_G := true
        else
            FieldEmphasize34_G := false;
    end;

    local procedure Field35_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize35_G := true
        else
            FieldEmphasize35_G := false;
    end;

    local procedure Field36_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize36_G := true
        else
            FieldEmphasize36_G := false;
    end;

    local procedure Field37_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize37_G := true
        else
            FieldEmphasize37_G := false;
    end;

    local procedure Field38_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize38_G := true
        else
            FieldEmphasize38_G := false;
    end;

    local procedure Field39_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize39_G := true
        else
            FieldEmphasize39_G := false;
    end;

    local procedure Field40_OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Total] then
            FieldEmphasize40_G := true
        else
            FieldEmphasize40_G := false;
    end;
}

