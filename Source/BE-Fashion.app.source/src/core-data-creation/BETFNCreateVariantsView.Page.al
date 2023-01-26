/// <summary>
/// 
/// 
/// Modules: [core-data-creation]
/// </summary>
page 5079369 "BET FN Create Variants View"
{
    // BEDAV   USC 04.11.15 Anpassung an neues Farbdatenmodell
    // BEDAV   DP  22.12.15 SetFieldsVisible
    // BEDAV   SF  18.03.16 NAV Standard nachbilden (speichern über OK)
    // beterna ROP 11.06.18 #1141,Anp. Fkt. CreateTable,UpdateItemVariants,SetSelectionsAsCurrentColour,SetFieldsVisible,ShowSize;Fields "Create Variant Size 21".."Create Variant Size 40"
    // beterna ROP 03.07.18 #1141,Fkt. SetFieldsEditable

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Create Variants';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN Create Variants";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = false;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Create Variant Size 1"; Rec."Create Variant Size 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 1.';
                    CaptionClass = GetCaptionClassValue(1);
                }
                field("Create Variant Size 2"; Rec."Create Variant Size 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 2.';
                    CaptionClass = GetCaptionClassValue(2);
                    Editable = FieldEditable2_G;
                    Visible = FieldVisible2_G;
                }
                field("Create Variant Size 3"; Rec."Create Variant Size 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 3.';
                    CaptionClass = GetCaptionClassValue(3);
                    Editable = FieldEditable3_G;
                    Visible = FieldVisible3_G;
                }
                field("Create Variant Size 4"; Rec."Create Variant Size 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 4.';
                    CaptionClass = GetCaptionClassValue(4);
                    Editable = FieldEditable4_G;
                    Visible = FieldVisible4_G;
                }
                field("Create Variant Size 5"; Rec."Create Variant Size 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 5.';
                    CaptionClass = GetCaptionClassValue(5);
                    Editable = FieldEditable5_G;
                    Visible = FieldVisible5_G;
                }
                field("Create Variant Size 6"; Rec."Create Variant Size 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 6.';
                    CaptionClass = GetCaptionClassValue(6);
                    Editable = FieldEditable6_G;
                    Visible = FieldVisible6_G;
                }
                field("Create Variant Size 7"; Rec."Create Variant Size 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 7.';
                    CaptionClass = GetCaptionClassValue(7);
                    Editable = FieldEditable7_G;
                    Visible = FieldVisible7_G;
                }
                field("Create Variant Size 8"; Rec."Create Variant Size 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 8.';
                    CaptionClass = GetCaptionClassValue(8);
                    Editable = FieldEditable8_G;
                    Visible = FieldVisible8_G;
                }
                field("Create Variant Size 9"; Rec."Create Variant Size 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 9.';
                    CaptionClass = GetCaptionClassValue(9);
                    Editable = FieldEditable9_G;
                    Visible = FieldVisible9_G;
                }
                field("Create Variant Size 10"; Rec."Create Variant Size 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 10.';
                    CaptionClass = GetCaptionClassValue(10);
                    Editable = FieldEditable10_G;
                    Visible = FieldVisible10_G;
                }
                field("Create Variant Size 11"; Rec."Create Variant Size 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 11.';
                    CaptionClass = GetCaptionClassValue(11);
                    Editable = FieldEditable11_G;
                    Visible = FieldVisible11_G;
                }
                field("Create Variant Size 12"; Rec."Create Variant Size 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 12.';
                    CaptionClass = GetCaptionClassValue(12);
                    Editable = FieldEditable12_G;
                    Visible = FieldVisible12_G;
                }
                field("Create Variant Size 13"; Rec."Create Variant Size 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 13.';
                    CaptionClass = GetCaptionClassValue(13);
                    Editable = FieldEditable13_G;
                    Visible = FieldVisible13_G;
                }
                field("Create Variant Size 14"; Rec."Create Variant Size 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 14.';
                    CaptionClass = GetCaptionClassValue(14);
                    Editable = FieldEditable14_G;
                    Visible = FieldVisible14_G;
                }
                field("Create Variant Size 15"; Rec."Create Variant Size 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 15.';
                    CaptionClass = GetCaptionClassValue(15);
                    Editable = FieldEditable15_G;
                    Visible = FieldVisible15_G;
                }
                field("Create Variant Size 16"; Rec."Create Variant Size 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 16.';
                    CaptionClass = GetCaptionClassValue(16);
                    Editable = FieldEditable16_G;
                    Visible = FieldVisible16_G;
                }
                field("Create Variant Size 17"; Rec."Create Variant Size 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 17.';
                    CaptionClass = GetCaptionClassValue(17);
                    Editable = FieldEditable17_G;
                    Visible = FieldVisible17_G;
                }
                field("Create Variant Size 18"; Rec."Create Variant Size 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 18.';
                    CaptionClass = GetCaptionClassValue(18);
                    Editable = FieldEditable18_G;
                    Visible = FieldVisible18_G;
                }
                field("Create Variant Size 19"; Rec."Create Variant Size 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 19.';
                    CaptionClass = GetCaptionClassValue(19);
                    Editable = FieldEditable19_G;
                    Visible = FieldVisible19_G;
                }
                field("Create Variant Size 20"; Rec."Create Variant Size 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 20.';
                    CaptionClass = GetCaptionClassValue(20);
                    Editable = FieldEditable20_G;
                    Visible = FieldVisible20_G;
                }
                field("Create Variant Size 21"; Rec."Create Variant Size 21")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 21.';
                    CaptionClass = GetCaptionClassValue(21);
                    Editable = FieldEditable21_G;
                    Visible = FieldVisible21_G;
                }
                field("Create Variant Size 22"; Rec."Create Variant Size 22")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 22.';
                    CaptionClass = GetCaptionClassValue(22);
                    Editable = FieldEditable22_G;
                    Visible = FieldVisible22_G;
                }
                field("Create Variant Size 23"; Rec."Create Variant Size 23")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 23.';
                    CaptionClass = GetCaptionClassValue(23);
                    Editable = FieldEditable23_G;
                    Visible = FieldVisible23_G;
                }
                field("Create Variant Size 24"; Rec."Create Variant Size 24")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 24.';
                    CaptionClass = GetCaptionClassValue(24);
                    Editable = FieldEditable24_G;
                    Visible = FieldVisible24_G;
                }
                field("Create Variant Size 25"; Rec."Create Variant Size 25")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 25.';
                    CaptionClass = GetCaptionClassValue(25);
                    Editable = FieldEditable25_G;
                    Visible = FieldVisible25_G;
                }
                field("Create Variant Size 26"; Rec."Create Variant Size 26")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 26.';
                    CaptionClass = GetCaptionClassValue(26);
                    Editable = FieldEditable26_G;
                    Visible = FieldVisible26_G;
                }
                field("Create Variant Size 27"; Rec."Create Variant Size 27")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 27.';
                    CaptionClass = GetCaptionClassValue(27);
                    Editable = FieldEditable27_G;
                    Visible = FieldVisible27_G;
                }
                field("Create Variant Size 28"; Rec."Create Variant Size 28")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 28.';
                    CaptionClass = GetCaptionClassValue(28);
                    Editable = FieldEditable28_G;
                    Visible = FieldVisible28_G;
                }
                field("Create Variant Size 29"; Rec."Create Variant Size 29")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 29.';
                    CaptionClass = GetCaptionClassValue(29);
                    Editable = FieldEditable29_G;
                    Visible = FieldVisible29_G;
                }
                field("Create Variant Size 30"; Rec."Create Variant Size 30")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 30.';
                    CaptionClass = GetCaptionClassValue(30);
                    Editable = FieldEditable30_G;
                    Visible = FieldVisible30_G;
                }
                field("Create Variant Size 31"; Rec."Create Variant Size 31")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 31.';
                    CaptionClass = GetCaptionClassValue(31);
                    Editable = FieldEditable31_G;
                    Visible = FieldVisible31_G;
                }
                field("Create Variant Size 32"; Rec."Create Variant Size 32")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 32.';
                    CaptionClass = GetCaptionClassValue(32);
                    Editable = FieldEditable32_G;
                    Visible = FieldVisible32_G;
                }
                field("Create Variant Size 33"; Rec."Create Variant Size 33")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 33.';
                    CaptionClass = GetCaptionClassValue(33);
                    Editable = FieldEditable33_G;
                    Visible = FieldVisible33_G;
                }
                field("Create Variant Size 34"; Rec."Create Variant Size 34")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 34.';
                    CaptionClass = GetCaptionClassValue(34);
                    Editable = FieldEditable34_G;
                    Visible = FieldVisible34_G;
                }
                field("Create Variant Size 35"; Rec."Create Variant Size 35")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 35.';
                    CaptionClass = GetCaptionClassValue(35);
                    Editable = FieldEditable35_G;
                    Visible = FieldVisible35_G;
                }
                field("Create Variant Size 36"; Rec."Create Variant Size 36")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 36.';
                    CaptionClass = GetCaptionClassValue(36);
                    Editable = FieldEditable36_G;
                    Visible = FieldVisible36_G;
                }
                field("Create Variant Size 37"; Rec."Create Variant Size 37")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 37.';
                    CaptionClass = GetCaptionClassValue(37);
                    Editable = FieldEditable37_G;
                    Visible = FieldVisible37_G;
                }
                field("Create Variant Size 38"; Rec."Create Variant Size 38")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 38.';
                    CaptionClass = GetCaptionClassValue(38);
                    Editable = FieldEditable38_G;
                    Visible = FieldVisible38_G;
                }
                field("Create Variant Size 39"; Rec."Create Variant Size 39")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 39.';
                    CaptionClass = GetCaptionClassValue(39);
                    Editable = FieldEditable39_G;
                    Visible = FieldVisible39_G;
                }
                field("Create Variant Size 40"; Rec."Create Variant Size 40")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 40.';
                    CaptionClass = GetCaptionClassValue(40);
                    Editable = FieldEditable40_G;
                    Visible = FieldVisible40_G;
                }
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
                action("Set size run as current colour")
                {
                    ApplicationArea = All;
                    Caption = 'Set size run as current colour';
                    Tooltip = 'Set size run as current colour';
                    Image = ApplyTemplate;

                    trigger OnAction()
                    begin
                        SetSelectionsAsCurrentColour();
                    end;
                }
                action("Update Item Variants")
                {
                    ApplicationArea = All;
                    Caption = 'Update Item Variants';
                    Tooltip = 'Update Item Variants';
                    Image = Start;

                    trigger OnAction()
                    begin
                        if UpdateItemVariants() then begin
                            PreventOnCloseTrigger := true;
                            CurrPage.Close();
                        end;
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Update Item Variants_Promoted"; "Update Item Variants")
                {
                }
            }
        }
    }
    var
        PreventOnCloseTrigger: Boolean;

    trigger OnAfterGetCurrRecord()
    begin
        ShowSize();
    end;

    trigger OnAfterGetRecord()
    begin
        SetFieldsEditable();    //FN ROP 03.07.18
    end;

    trigger OnClosePage()
    begin
        if not PreventOnCloseTrigger then begin
            UpdateItemVariants(); //BEDAV SF 18.03.16
            DeleteTable();
        end;
    end;

    trigger OnOpenPage()
    begin
        CreateTable();
        SetFieldsVisible();//FN DP 22.12.15
        PreventOnCloseTrigger := false;
    end;

    var
        SizeCaption_G: array[40] of Code[30];
        ItemNo_G: Code[20];
        FieldVisible2_G: Boolean;
        FieldVisible3_G: Boolean;
        FieldVisible4_G: Boolean;
        FieldVisible5_G: Boolean;
        FieldVisible6_G: Boolean;
        FieldVisible7_G: Boolean;
        FieldVisible8_G: Boolean;
        FieldVisible9_G: Boolean;
        FieldVisible10_G: Boolean;
        FieldVisible11_G: Boolean;
        FieldVisible12_G: Boolean;
        FieldVisible13_G: Boolean;
        FieldVisible14_G: Boolean;
        FieldVisible15_G: Boolean;
        FieldVisible16_G: Boolean;
        FieldVisible17_G: Boolean;
        FieldVisible18_G: Boolean;
        FieldVisible19_G: Boolean;
        FieldVisible20_G: Boolean;
        FieldVisible21_G: Boolean;
        FieldVisible22_G: Boolean;
        FieldVisible23_G: Boolean;
        FieldVisible24_G: Boolean;
        FieldVisible25_G: Boolean;
        FieldVisible26_G: Boolean;
        FieldVisible27_G: Boolean;
        FieldVisible28_G: Boolean;
        FieldVisible29_G: Boolean;
        FieldVisible30_G: Boolean;
        FieldVisible31_G: Boolean;
        FieldVisible32_G: Boolean;
        FieldVisible33_G: Boolean;
        FieldVisible34_G: Boolean;
        FieldVisible35_G: Boolean;
        FieldVisible36_G: Boolean;
        FieldVisible37_G: Boolean;
        FieldVisible38_G: Boolean;
        FieldVisible39_G: Boolean;
        FieldVisible40_G: Boolean;
        FieldEditable2_G: Boolean;
        FieldEditable3_G: Boolean;
        FieldEditable4_G: Boolean;
        FieldEditable5_G: Boolean;
        FieldEditable6_G: Boolean;
        FieldEditable7_G: Boolean;
        FieldEditable8_G: Boolean;
        FieldEditable9_G: Boolean;
        FieldEditable10_G: Boolean;
        FieldEditable11_G: Boolean;
        FieldEditable12_G: Boolean;
        FieldEditable13_G: Boolean;
        FieldEditable14_G: Boolean;
        FieldEditable15_G: Boolean;
        FieldEditable16_G: Boolean;
        FieldEditable17_G: Boolean;
        FieldEditable18_G: Boolean;
        FieldEditable19_G: Boolean;
        FieldEditable20_G: Boolean;
        FieldEditable21_G: Boolean;
        FieldEditable22_G: Boolean;
        FieldEditable23_G: Boolean;
        FieldEditable24_G: Boolean;
        FieldEditable25_G: Boolean;
        FieldEditable26_G: Boolean;
        FieldEditable27_G: Boolean;
        FieldEditable28_G: Boolean;
        FieldEditable29_G: Boolean;
        FieldEditable30_G: Boolean;
        FieldEditable31_G: Boolean;
        FieldEditable32_G: Boolean;
        FieldEditable33_G: Boolean;
        FieldEditable34_G: Boolean;
        FieldEditable35_G: Boolean;
        FieldEditable36_G: Boolean;
        FieldEditable37_G: Boolean;
        FieldEditable38_G: Boolean;
        FieldEditable39_G: Boolean;
        FieldEditable40_G: Boolean;

    procedure ShowSize()
    begin
        Clear(SizeCaption_G);
        SizeCaption_G[1] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '1' + ',' + Rec."Size 1";
        SizeCaption_G[2] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '2' + ',' + Rec."Size 2";
        SizeCaption_G[3] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '3' + ',' + Rec."Size 3";
        SizeCaption_G[4] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '4' + ',' + Rec."Size 4";
        SizeCaption_G[5] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '5' + ',' + Rec."Size 5";
        SizeCaption_G[6] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '6' + ',' + Rec."Size 6";
        SizeCaption_G[7] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '7' + ',' + Rec."Size 7";
        SizeCaption_G[8] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '8' + ',' + Rec."Size 8";
        SizeCaption_G[9] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '9' + ',' + Rec."Size 9";
        SizeCaption_G[10] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '10' + ',' + Rec."Size 10";
        SizeCaption_G[11] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '11' + ',' + Rec."Size 11";
        SizeCaption_G[12] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '12' + ',' + Rec."Size 12";
        SizeCaption_G[13] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '13' + ',' + Rec."Size 13";
        SizeCaption_G[14] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '14' + ',' + Rec."Size 14";
        SizeCaption_G[15] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '15' + ',' + Rec."Size 15";
        SizeCaption_G[16] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '16' + ',' + Rec."Size 16";
        SizeCaption_G[17] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '17' + ',' + Rec."Size 17";
        SizeCaption_G[18] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '18' + ',' + Rec."Size 18";
        SizeCaption_G[19] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '19' + ',' + Rec."Size 19";
        SizeCaption_G[20] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '20' + ',' + Rec."Size 20";

        //FN ROP 11.06.18...
        SizeCaption_G[21] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '21' + ',' + Rec."Size 21";
        SizeCaption_G[22] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '22' + ',' + Rec."Size 22";
        SizeCaption_G[23] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '23' + ',' + Rec."Size 23";
        SizeCaption_G[24] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '24' + ',' + Rec."Size 24";
        SizeCaption_G[25] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '25' + ',' + Rec."Size 25";
        SizeCaption_G[26] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '26' + ',' + Rec."Size 26";
        SizeCaption_G[27] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '27' + ',' + Rec."Size 27";
        SizeCaption_G[28] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '28' + ',' + Rec."Size 28";
        SizeCaption_G[29] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '29' + ',' + Rec."Size 29";
        SizeCaption_G[30] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '30' + ',' + Rec."Size 30";
        SizeCaption_G[31] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '31' + ',' + Rec."Size 31";
        SizeCaption_G[32] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '32' + ',' + Rec."Size 32";
        SizeCaption_G[33] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '33' + ',' + Rec."Size 33";
        SizeCaption_G[34] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '34' + ',' + Rec."Size 34";
        SizeCaption_G[35] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '35' + ',' + Rec."Size 35";
        SizeCaption_G[36] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '36' + ',' + Rec."Size 36";
        SizeCaption_G[37] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '37' + ',' + Rec."Size 37";
        SizeCaption_G[38] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '38' + ',' + Rec."Size 38";
        SizeCaption_G[39] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '39' + ',' + Rec."Size 39";
        SizeCaption_G[40] := '11,' + ConvertStr(Rec."Size Run", ',', '.') + ',' + '40' + ',' + Rec."Size 40";
        // ...FN ROP 11.06.18
    end;

    procedure CheckIfVariantExists(ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]): Boolean
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        // BEDAV USC 04.11.15 ColourCode_P Code10=>Code35
        ItemVariant_LT.Reset();
        ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant_LT.SetRange("Item No.", ItemNo_P);
        ItemVariant_LT.SetRange("BET FN Size Run", SizeRunCode_P);
        ItemVariant_LT.SetRange("BET FN Size", SizeCode_P);
        ItemVariant_LT.SetRange("BET FN Colour", ColourCode_P);
        exit(not ItemVariant_LT.IsEmpty());
    end;

    procedure CreateTable()
    var
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        RecRef_LTR: RecordRef;
        FieldRef_L: FieldRef;
        SizeArray_L: array[40] of Code[10];
        Index_L: Integer;
        FieldNo_L: Integer;
    begin
        Rec.Reset();
        Rec.SetRange("Item No.", ItemNo_G);
        Rec.DeleteAll();

        Rec.FilterGroup(2);
        SizeRunsAssigned_LT.Reset();
        SizeRunsAssigned_LT.SetCurrentKey("Item No.");
        SizeRunsAssigned_LT.SetRange("Item No.", ItemNo_G);
        if SizeRunsAssigned_LT.Find('-') then begin
            repeat
                Clear(SizeArray_L);
                SizesAssigned_LT.Reset();
                SizesAssigned_LT.SetCurrentKey("Size Run", Sequence, Size);
                SizesAssigned_LT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                if SizesAssigned_LT.Find('-') then begin
                    Index_L := 1;
                    repeat
                        SizeArray_L[Index_L] := SizesAssigned_LT.Size;
                        Index_L := Index_L + 1;
                    until SizesAssigned_LT.Next() = 0;
                end;

                ColoursAssigned_LT.Reset();
                ColoursAssigned_LT.SetRange("Item No.", ItemNo_G);
                if ColoursAssigned_LT.Find('-') then begin
                    repeat
                        Rec.Init();
                        Rec."Item No." := ItemNo_G;
                        Rec."Size Run" := SizeRunsAssigned_LT."Size Run";
                        Rec.Colour := ColoursAssigned_LT."Colour Code";
                        Rec."Colour Description" := ColoursAssigned_LT."Colour Description";

                        RecRef_LTR.GetTable(Rec);
                        Index_L := 1;
                        //FN ROP 11.06.18...
                        for FieldNo_L := Rec.FieldNo("Size 1") to Rec.FieldNo("Size 40") do begin
                            //statt:for FieldNo_L := FieldNo("Size 1") to FieldNo("Size 20") do begin
                            // ...FN ROP 11.06.18
                            FieldRef_L := RecRef_LTR.Field(FieldNo_L);
                            FieldRef_L.Value(SizeArray_L[Index_L]);

                            FieldRef_L := RecRef_LTR.Field(FieldNo_L + (Rec.FieldNo("Create Variant Size 1") - Rec.FieldNo("Size 1")));
                            FieldRef_L.Value(CheckIfVariantExists(Rec."Item No.", SizeRunsAssigned_LT."Size Run",
                              SizeArray_L[Index_L], ColoursAssigned_LT."Colour Code"));
                            Index_L := Index_L + 1;
                        end;
                        RecRef_LTR.Insert();
                    until ColoursAssigned_LT.Next() = 0;
                end;
            until SizeRunsAssigned_LT.Next() = 0;
        end;
    end;

    procedure DeleteTable()
    begin
        Rec.Reset();
        Rec.SetRange("Item No.", Rec."Item No.");
        Rec.DeleteAll();
    end;

    procedure UpdateItemVariants(): Boolean
    var
        CreateVariants_LT: Record "BET FN Create Variants";
        ItemVariant_LT: Record "Item Variant";
        CreateVariants_LC: Codeunit "BET FN Create Vrnts And More";
        RecRef_LTR: RecordRef;
        CreateVariantForSize_L: Boolean;
        SizeCode_L: Code[10];
        CreatedVariants_L: Integer;
        DeletedVariants_L: Integer;
        FieldNo_L: Integer;
        CreatedVariantCode_L: Code[10];
        MultipleVariantsFoundErr: Label 'Multiple variants found.';
        VariantsCreatedDeletedMsg: Label '%1 variant(s) created, %2 variant(s) deleted.', Comment = '%1 %2';
        UpdateItemVariantsQst: Label 'Update item variants?';
    begin
        if not Confirm(UpdateItemVariantsQst, false) then
            exit(false);

        CreateVariants_LT.Reset();
        CreateVariants_LT.SetRange("Item No.", Rec."Item No.");
        if CreateVariants_LT.Find('-') then begin
            repeat
                RecRef_LTR.GetTable(CreateVariants_LT);
                //FN ROP 11.06.18...
                for FieldNo_L := Rec.FieldNo("Create Variant Size 1") to Rec.FieldNo("Create Variant Size 40") do begin
                    //statt:for FieldNo_L := FieldNo("Create Variant Size 1") to FieldNo("Create Variant Size 20") do begin
                    // ...FN ROP 11.06.18
                    Evaluate(CreateVariantForSize_L, Format(RecRef_LTR.Field(FieldNo_L)));
                    SizeCode_L := Format(RecRef_LTR.Field(FieldNo_L - (Rec.FieldNo("Create Variant Size 1") - Rec.FieldNo("Size 1"))));
                    if CreateVariantForSize_L then begin
                        if not CheckIfVariantExists(CreateVariants_LT."Item No.", CreateVariants_LT."Size Run", SizeCode_L,
                           CreateVariants_LT.Colour)
                        then begin
                            CreatedVariantCode_L := CreateVariants_LC.CreateNewVariant(CreateVariants_LT."Item No.", CreateVariants_LT.Colour,
                              CreateVariants_LT."Size Run", SizeCode_L);
                            CreatedVariants_L := CreatedVariants_L + 1;

                            // check if prices should be added
                            CheckIfPurchasePriceExists(CreateVariants_LT."Item No.", CreatedVariantCode_L);
                            CheckIfSalesPriceExists(CreateVariants_LT."Item No.", CreatedVariantCode_L);
                        end;
                    end else begin
                        ItemVariant_LT.Reset();
                        ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                        ItemVariant_LT.SetRange("Item No.", CreateVariants_LT."Item No.");
                        ItemVariant_LT.SetRange("BET FN Colour", CreateVariants_LT.Colour);
                        ItemVariant_LT.SetRange("BET FN Size Run", CreateVariants_LT."Size Run");
                        ItemVariant_LT.SetRange("BET FN Size", SizeCode_L);
                        if ItemVariant_LT.FindFirst() then begin
                            ItemVariant_LT.Delete(true);
                            if not ItemVariant_LT.IsEmpty() then
                                Error(MultipleVariantsFoundErr);
                            DeletedVariants_L := DeletedVariants_L + 1;
                        end;
                    end;
                end;
            until CreateVariants_LT.Next() = 0;
        end;

        Commit();
        Message(VariantsCreatedDeletedMsg, CreatedVariants_L, DeletedVariants_L);
        exit(true);
    end;

    procedure SetSelectionsAsCurrentColour()
    var
        CreateVariants_LT: Record "BET FN Create Variants";
        RecRef_LTR: RecordRef;
        RecRefCurrentColour_LTR: RecordRef;
        FieldRef_L: FieldRef;
        FieldNo_L: Integer;
        CreateVariantForSize_L: Boolean;
    begin
        CreateVariants_LT.Reset();
        CreateVariants_LT.SetRange("Item No.", Rec."Item No.");
        CreateVariants_LT.SetRange("Size Run", Rec."Size Run");
        if CreateVariants_LT.Find('-') then begin
            repeat
                RecRef_LTR.GetTable(CreateVariants_LT);
                RecRefCurrentColour_LTR.GetTable(Rec);
                //FN ROP 11.06.18...
                for FieldNo_L := Rec.FieldNo("Create Variant Size 1") to Rec.FieldNo("Create Variant Size 40") do begin
                    //statt:for FieldNo_L := FieldNo("Create Variant Size 1") to FieldNo("Create Variant Size 20") do begin
                    // ...FN ROP 11.06.18
                    FieldRef_L := RecRef_LTR.Field(FieldNo_L);
                    Evaluate(CreateVariantForSize_L, Format(RecRefCurrentColour_LTR.Field(FieldNo_L)));
                    FieldRef_L.Value(CreateVariantForSize_L);
                end;
                RecRef_LTR.Modify();
            until CreateVariants_LT.Next() = 0;
        end;
    end;

    procedure DefItem(ItemNo_P: Code[20])
    begin
        ItemNo_G := ItemNo_P;
    end;

    procedure GetCaptionClassValue(FieldNo_P: Integer): Text[30]
    begin
        if SizeCaption_G[FieldNo_P] = '' then
            exit(' ')
        else
            exit(SizeCaption_G[FieldNo_P]);
    end;

    procedure SetFieldsVisible()
    var
        SizeRunsTotal_LT: Record "BET FN Size Runs Total";
        MaxSizeRunLength_L: Integer;
    begin
        //FN DP 22.12.15
        MaxSizeRunLength_L := 1;

        //FN ROP 03.07.18...
        if Rec.FindSet() then;
        repeat
            // ...FN ROP 03.07.18
            if SizeRunsTotal_LT.Get(Rec."Size Run") then begin
                SizeRunsTotal_LT.CalcFields("No. of Sizes");
                if MaxSizeRunLength_L < SizeRunsTotal_LT."No. of Sizes" then //FN ROP 03.07.18
                    MaxSizeRunLength_L := SizeRunsTotal_LT."No. of Sizes";
            end;

            FieldVisible2_G := 1 < MaxSizeRunLength_L;
            FieldVisible3_G := 2 < MaxSizeRunLength_L;
            FieldVisible4_G := 3 < MaxSizeRunLength_L;
            FieldVisible5_G := 4 < MaxSizeRunLength_L;
            FieldVisible6_G := 5 < MaxSizeRunLength_L;
            FieldVisible7_G := 6 < MaxSizeRunLength_L;
            FieldVisible8_G := 7 < MaxSizeRunLength_L;
            FieldVisible9_G := 8 < MaxSizeRunLength_L;
            FieldVisible10_G := 9 < MaxSizeRunLength_L;
            FieldVisible11_G := 10 < MaxSizeRunLength_L;
            FieldVisible12_G := 11 < MaxSizeRunLength_L;
            FieldVisible13_G := 12 < MaxSizeRunLength_L;
            FieldVisible14_G := 13 < MaxSizeRunLength_L;
            FieldVisible15_G := 14 < MaxSizeRunLength_L;
            FieldVisible16_G := 15 < MaxSizeRunLength_L;
            FieldVisible17_G := 16 < MaxSizeRunLength_L;
            FieldVisible18_G := 17 < MaxSizeRunLength_L;
            FieldVisible19_G := 18 < MaxSizeRunLength_L;
            FieldVisible20_G := 19 < MaxSizeRunLength_L;

            //FN ROP 11.06.18...
            FieldVisible21_G := 20 < MaxSizeRunLength_L;
            FieldVisible22_G := 21 < MaxSizeRunLength_L;
            FieldVisible23_G := 22 < MaxSizeRunLength_L;
            FieldVisible24_G := 23 < MaxSizeRunLength_L;
            FieldVisible25_G := 24 < MaxSizeRunLength_L;
            FieldVisible26_G := 25 < MaxSizeRunLength_L;
            FieldVisible27_G := 26 < MaxSizeRunLength_L;
            FieldVisible28_G := 27 < MaxSizeRunLength_L;
            FieldVisible29_G := 28 < MaxSizeRunLength_L;
            FieldVisible30_G := 29 < MaxSizeRunLength_L;
            FieldVisible31_G := 30 < MaxSizeRunLength_L;
            FieldVisible32_G := 31 < MaxSizeRunLength_L;
            FieldVisible33_G := 32 < MaxSizeRunLength_L;
            FieldVisible34_G := 33 < MaxSizeRunLength_L;
            FieldVisible35_G := 34 < MaxSizeRunLength_L;
            FieldVisible36_G := 35 < MaxSizeRunLength_L;
            FieldVisible37_G := 36 < MaxSizeRunLength_L;
            FieldVisible38_G := 37 < MaxSizeRunLength_L;
            FieldVisible39_G := 38 < MaxSizeRunLength_L;
            FieldVisible40_G := 39 < MaxSizeRunLength_L;
        // ...FN ROP 11.06.18

        until Rec.Next() = 0;   //beterna CB MTH 03.07.18
    end;

    local procedure SetFieldsEditable()
    var
        SizeRunsTotal_LT: Record "BET FN Size Runs Total";
    begin
        //FN ROP 03.07.18

        if SizeRunsTotal_LT.Get(Rec."Size Run") then begin
            SizeRunsTotal_LT.CalcFields("No. of Sizes");
        end;

        FieldEditable2_G := 1 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable3_G := 2 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable4_G := 3 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable5_G := 4 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable6_G := 5 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable7_G := 6 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable8_G := 7 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable9_G := 8 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable10_G := 9 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable11_G := 10 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable12_G := 11 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable13_G := 12 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable14_G := 13 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable15_G := 14 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable16_G := 15 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable17_G := 16 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable18_G := 17 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable19_G := 18 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable20_G := 19 < SizeRunsTotal_LT."No. of Sizes";

        FieldEditable21_G := 20 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable22_G := 21 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable23_G := 22 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable24_G := 23 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable25_G := 24 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable26_G := 25 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable27_G := 26 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable28_G := 27 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable29_G := 28 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable30_G := 29 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable31_G := 30 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable32_G := 31 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable33_G := 32 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable34_G := 33 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable35_G := 34 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable36_G := 35 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable37_G := 36 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable38_G := 37 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable39_G := 38 < SizeRunsTotal_LT."No. of Sizes";
        FieldEditable40_G := 39 < SizeRunsTotal_LT."No. of Sizes";
    end;

    /// <summary>
    /// Create notification if item variant has no sales price.
    /// </summary>
    /// <param name="ItemNo">item no.</param>
    /// <param name="VariantCode">variant code</param>
    local procedure CheckIfSalesPriceExists(ItemNo: Code[20]; VariantCode: Code[10])
    var
        SPNotification: Notification;
        NoSalesPriceMsg: Label 'Item %1 is using variant-dependent sales prices. For variant %2 a price may have to be added.', Comment = '%1: Item no., %2: Variant code';
    begin
        if VariantPriceListLineExists(Enum::"Price Type"::Sale) then begin
            SPNotification.Scope := SPNotification.Scope::LocalScope;
            SPNotification.Message := StrSubstNo(NoSalesPriceMsg, ItemNo, VariantCode);
            SPNotification.Send();
        end;
    end;

    /// <summary>
    /// Create notification if item variant has no purchase price.
    /// </summary>
    /// <param name="ItemNo">item no.</param>
    /// <param name="VariantCode">variant code</param>
    local procedure CheckIfPurchasePriceExists(ItemNo: Code[20]; VariantCode: Code[10])
    var
        SPNotification: Notification;
        NoSalesPriceMsg: Label 'Item %1 is using variant-dependent purchases prices. For variant %2 a price may have to be added.', Comment = '%1: Item no., %2: Variant code';
    begin
        if VariantPriceListLineExists(Enum::"Price Type"::Purchase) then begin
            SPNotification.Scope := SPNotification.Scope::LocalScope;
            SPNotification.Message := StrSubstNo(NoSalesPriceMsg, ItemNo, VariantCode);
            SPNotification.Send();
        end;
    end;

    /// <summary>
    /// Find price list line for the given parameters.
    /// </summary>
    /// <param name="PriceType">Price Type</param>
    /// <returns>true if price list line exists</returns>
    local procedure VariantPriceListLineExists(PriceType: Enum "Price Type"): Boolean
    var
        PriceListLine: Record "Price List Line";
    begin
        PriceListLine.Reset();
        PriceListLine.SetRange(Status, PriceListLine.Status::Active);
        PriceListLine.SetRange("Price Type", PriceType);
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Any);
        PriceListLine.SetFilter("Ending Date", '%1|>=%2', 0D, WorkDate());
        PriceListLine.SetFilter("Variant Code", '<>%1', '');
        exit(not PriceListLine.IsEmpty());
    end;

}

