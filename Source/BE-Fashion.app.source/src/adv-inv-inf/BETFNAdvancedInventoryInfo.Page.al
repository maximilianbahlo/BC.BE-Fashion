/// <summary>
/// [adv-inv-inf]
/// Modules: 
/// </summary>
page 5232691 "BET FN Advanced Inventory Info"
{
    // Übernommen aus Schoeffel
    // beterna ROP 13.06.18 - #1141 "Value 21".."Value 40"

    ApplicationArea = All;
    UsageCategory = Tasks;
    Caption = 'Advanced Inventory Information';
    DataCaptionExpression = AdvancedInventoryInformationLbl;
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    PopulateAllFields = true;
    SourceTable = "BET FN Advanced Inventory Info";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control71068)
                {
                    ShowCaption = false;
                    field(ItemNoFilter; ItemNoFilter_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No. Filter.';
                        Caption = 'Item Filter';
                        TableRelation = Item;

                        trigger OnAssistEdit()
                        var
                            ItemSearch_LP: Page "BET FN Item Search";
                        begin
                            Clear(ItemSearch_LP);
                            //ItemSearch_LP.CalledFromSingleField();    //### BEDAV SCH ASH 150930
                            ItemSearch_LP.RunModal();
                            ItemNoFilter_G := ItemSearch_LP.GetSelectedItemNo();
                        end;
                    }
                    field(ItemNo2Filter; ItemNo2Filter_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No. 2 Filter.';
                        Caption = 'Item No. 2 Filter';
                    }
                    field(ColourFilter; ColourFilter_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Colour Filter.';
                        Caption = 'Colour Filter';
                        TableRelation = "BET FN Colour";
                    }
                    field(SizeFilter; SizeFilter_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Size Filter.';
                        Caption = 'Size Filter';
                        TableRelation = "BET FN Sizes Total";
                    }
                }
                group(Control71814)
                {
                    ShowCaption = false;
                    field(LocGroupFilter; LocGroupFilter_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the location group filter.';
                        Caption = 'Location group filter';
                        TableRelation = "BET FN Location Group";

                        trigger OnValidate()
                        var
                            LocationGroup_LT: Record "BET FN Location Group";
                        begin
                            //### BEDAV SCH ASH 160112...
                            if LocGroupFilter_G <> '' then begin
                                LocationFilter_G := '';
                                LocationFilter_G := LocationGroup_LT.GetLocationFilter(LocGroupFilter_G, CompanyName());
                            end;
                            //### ...BEDAV SCH ASH 160112
                        end;
                    }
                    field(LocationFilter; LocationFilter_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Location Filter.';
                        Caption = 'Location Filter';
                        TableRelation = Location;
                    }
                    field(CurrDateTime; CurrDateTime_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Current Date Time.';
                        Caption = 'Current Date Time';
                        Editable = false;
                    }
                    field(GroupLocations; GroupLocations_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Group Locations.';
                        Caption = 'Group Locations';
                    }
                }
            }
            repeater(Group)
            {
                Editable = false;
                FreezeColumn = "Total Quantity";
                IndentationColumn = Rec.Indentation;
                IndentationControls = "Item No.";
                ShowAsTree = true;
                field(Text; Rec.Text)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Text.';
                    StyleExpr = Style_G;
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    StyleExpr = Style_G;
                }
                field("Option Order"; Rec."Option Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document is an Option Order.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Enabled = false;
                    StyleExpr = Style_G;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
                    Editable = false;
                    Visible = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                    HideValue = HideValue_G;
                    StyleExpr = Style_G;
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    StyleExpr = Style_G;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    HideValue = HideValue_G;
                    StyleExpr = Style_G;
                }
                field("Calendar Week"; Rec."Calendar Week")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calendar Week.';
                    StyleExpr = Style_G;
                }
                field("Calendar Year"; Rec."Calendar Year")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calendar Year.';
                    StyleExpr = Style_G;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    StyleExpr = Style_G;
                }
                field("From Date"; Rec."From Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Date.';
                    StyleExpr = Style_G;
                    Visible = false;
                }
                field("To Date"; Rec."To Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ending Date.';
                    StyleExpr = Style_G;
                    Visible = false;
                }
                field("Activity Date"; Rec."Activity Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Activity Date.';
                    StyleExpr = Style_G;
                }
                field("Calendar Week Sorting"; Rec."Calendar Week Sorting")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calendar Week Sorting.';
                    Visible = false;
                }
                field("Calendar Year Sorting"; Rec."Calendar Year Sorting")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calendar Year Sorting.';
                    Visible = false;
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Quantity.';
                    StyleExpr = Style_G;
                }
                field("Value 1"; Rec."Value 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 1.';
                    CaptionClass = GetCaptionClassValue(1);
                    StyleExpr = Style_G;
                }
                field("Value 2"; Rec."Value 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 2.';
                    CaptionClass = GetCaptionClassValue(2);
                    StyleExpr = Style_G;
                }
                field("Value 3"; Rec."Value 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 3.';
                    CaptionClass = GetCaptionClassValue(3);
                    StyleExpr = Style_G;
                }
                field("Value 4"; Rec."Value 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 4.';
                    CaptionClass = GetCaptionClassValue(4);
                    StyleExpr = Style_G;
                }
                field("Value 5"; Rec."Value 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 5.';
                    CaptionClass = GetCaptionClassValue(5);
                    StyleExpr = Style_G;
                }
                field("Value 6"; Rec."Value 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 6.';
                    CaptionClass = GetCaptionClassValue(6);
                    StyleExpr = Style_G;
                }
                field("Value 7"; Rec."Value 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 7.';
                    CaptionClass = GetCaptionClassValue(7);
                    StyleExpr = Style_G;
                }
                field("Value 8"; Rec."Value 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 8.';
                    CaptionClass = GetCaptionClassValue(8);
                    StyleExpr = Style_G;
                }
                field("Value 9"; Rec."Value 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 9.';
                    CaptionClass = GetCaptionClassValue(9);
                    StyleExpr = Style_G;
                }
                field("Value 10"; Rec."Value 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 10.';
                    CaptionClass = GetCaptionClassValue(10);
                    StyleExpr = Style_G;
                }
                field("Value 11"; Rec."Value 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 11.';
                    CaptionClass = GetCaptionClassValue(11);
                    StyleExpr = Style_G;
                }
                field("Value 12"; Rec."Value 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 12.';
                    CaptionClass = GetCaptionClassValue(12);
                    StyleExpr = Style_G;
                }
                field("Value 13"; Rec."Value 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 13.';
                    CaptionClass = GetCaptionClassValue(13);
                    StyleExpr = Style_G;
                }
                field("Value 14"; Rec."Value 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 14.';
                    CaptionClass = GetCaptionClassValue(14);
                    StyleExpr = Style_G;
                }
                field("Value 15"; Rec."Value 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 15.';
                    CaptionClass = GetCaptionClassValue(15);
                    StyleExpr = Style_G;
                }
                field("Value 16"; Rec."Value 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 16.';
                    CaptionClass = GetCaptionClassValue(16);
                    StyleExpr = Style_G;
                }
                field("Value 17"; Rec."Value 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 17.';
                    CaptionClass = GetCaptionClassValue(17);
                    StyleExpr = Style_G;
                }
                field("Value 18"; Rec."Value 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 18.';
                    CaptionClass = GetCaptionClassValue(18);
                    StyleExpr = Style_G;
                }
                field("Value 19"; Rec."Value 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 19.';
                    CaptionClass = GetCaptionClassValue(19);
                    StyleExpr = Style_G;
                }
                field("Value 20"; Rec."Value 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 20.';
                    CaptionClass = GetCaptionClassValue(20);
                    StyleExpr = Style_G;
                }
                field("Value 21"; Rec."Value 21")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 21.';
                    CaptionClass = GetCaptionClassValue(21);
                    StyleExpr = Style_G;
                }
                field("Value 22"; Rec."Value 22")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 22.';
                    CaptionClass = GetCaptionClassValue(22);
                    StyleExpr = Style_G;
                }
                field("Value 23"; Rec."Value 23")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 23.';
                    CaptionClass = GetCaptionClassValue(23);
                    StyleExpr = Style_G;
                }
                field("Value 24"; Rec."Value 24")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 24.';
                    CaptionClass = GetCaptionClassValue(24);
                    StyleExpr = Style_G;
                }
                field("Value 25"; Rec."Value 25")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 25.';
                    CaptionClass = GetCaptionClassValue(25);
                    StyleExpr = Style_G;
                }
                field("Value 26"; Rec."Value 26")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 26.';
                    CaptionClass = GetCaptionClassValue(26);
                    StyleExpr = Style_G;
                }
                field("Value 27"; Rec."Value 27")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 27.';
                    CaptionClass = GetCaptionClassValue(27);
                    StyleExpr = Style_G;
                }
                field("Value 28"; Rec."Value 28")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 28.';
                    CaptionClass = GetCaptionClassValue(28);
                    StyleExpr = Style_G;
                }
                field("Value 29"; Rec."Value 29")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 29.';
                    CaptionClass = GetCaptionClassValue(29);
                    StyleExpr = Style_G;
                }
                field("Value 30"; Rec."Value 30")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 30.';
                    CaptionClass = GetCaptionClassValue(30);
                    StyleExpr = Style_G;
                }
                field("Value 31"; Rec."Value 31")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 31.';
                    CaptionClass = GetCaptionClassValue(31);
                    StyleExpr = Style_G;
                }
                field("Value 32"; Rec."Value 32")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 32.';
                    CaptionClass = GetCaptionClassValue(32);
                    StyleExpr = Style_G;
                }
                field("Value 33"; Rec."Value 33")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 33.';
                    CaptionClass = GetCaptionClassValue(33);
                    StyleExpr = Style_G;
                }
                field("Value 34"; Rec."Value 34")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 34.';
                    CaptionClass = GetCaptionClassValue(34);
                    StyleExpr = Style_G;
                }
                field("Value 35"; Rec."Value 35")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 35.';
                    CaptionClass = GetCaptionClassValue(35);
                    StyleExpr = Style_G;
                }
                field("Value 36"; Rec."Value 36")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 36.';
                    CaptionClass = GetCaptionClassValue(36);
                    StyleExpr = Style_G;
                }
                field("Value 37"; Rec."Value 37")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 37.';
                    CaptionClass = GetCaptionClassValue(37);
                    StyleExpr = Style_G;
                }
                field("Value 38"; Rec."Value 38")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 38.';
                    CaptionClass = GetCaptionClassValue(38);
                    StyleExpr = Style_G;
                }
                field("Value 39"; Rec."Value 39")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 39.';
                    CaptionClass = GetCaptionClassValue(39);
                    StyleExpr = Style_G;
                }
                field("Value 40"; Rec."Value 40")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 40.';
                    CaptionClass = GetCaptionClassValue(40);
                    StyleExpr = Style_G;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Search)
            {
                ApplicationArea = All;
                Caption = 'Search';
                Tooltip = 'Search';
                Image = View;
                ShortCutKey = 'F7';

                trigger OnAction()
                begin
                    CallCreation();
                end;
            }
            action(OpenDocument)
            {
                ApplicationArea = All;
                Caption = 'Open Document';
                Tooltip = 'Open Document';
                Image = "Order";

                trigger OnAction()
                begin
                    AdvancedInvInformationMgt_GC.OpenDocument(Rec);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';

                actionref(Search_Promoted; Search)
                {
                }
                actionref(OpenDocument_Promoted; OpenDocument)
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';
            }
            group(Category_Category4)
            {
                Caption = 'Documents', Comment = 'Generated from the PromotedActionCategories property index 3.';
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    var
        TempBETFNAdvancedInventoryInfo_LTT: Record "BET FN Advanced Inventory Info" temporary;
    begin
        TempBETFNAdvancedInventoryInfo_LTT.Copy(Rec, true);
        if TempBETFNAdvancedInventoryInfo_LTT.Get(Rec."Entry No.") then
            ShowSizeCaption(TempBETFNAdvancedInventoryInfo_LTT);
    end;

    trigger OnAfterGetRecord()
    begin
        SetStyle();
        SetHide();
    end;

    trigger OnInit()
    begin
        Rec.Init();
        Rec.Insert();
    end;

    trigger OnOpenPage()
    begin
        if FilterSet_G then begin
            CallCreation();
        end else begin
            if LocationFilter_G = '' then
                AdvancedInvInformationMgt_GC.SetLocationFilter(LocationFilter_G);
        end;
    end;

    var
        AdvancedInvInformationMgt_GC: Codeunit "BET FN Advanced Invt Info Mgt";
        SizeCaption_G: array[40] of Code[30];
        ItemNoFilter_G: Text[1024];
        ColourFilter_G: Text[1024];
        SizeFilter_G: Text[1024];
        LocationFilter_G: Text[1024];
        CurrDateTime_G: DateTime;
        AdvancedInventoryInformationLbl: Label 'Advanced Inventory Information';
        Style_G: Text;
        HideValue_G: Boolean;
        FilterSet_G: Boolean;
        GroupLocations_G: Boolean;
        LocGroupFilter_G: Code[10];
        ItemNo2Filter_G: Text[1024];

    procedure CallCreation()
    begin
        Clear(AdvancedInvInformationMgt_GC);
        AdvancedInvInformationMgt_GC.SetGlobalFilters(ItemNoFilter_G,
                                                      ColourFilter_G,
                                                      LocationFilter_G,
                                                      SizeFilter_G,
                                                      ItemNo2Filter_G);

        AdvancedInvInformationMgt_GC.CreateAdvancedInventoryMatrix(Rec, GroupLocations_G);
        CurrDateTime_G := CurrentDateTime();
    end;

    [Obsolete('Pending removal - replaced by procedure ShowSizeCaption', '20.2')]
    procedure ShowSize()
    begin
        Clear(SizeCaption_G);
        SizeCaption_G[1] := GetSizeCaption(Rec."Item No.", Rec."Variant 1");
        SizeCaption_G[2] := GetSizeCaption(Rec."Item No.", Rec."Variant 2");
        SizeCaption_G[3] := GetSizeCaption(Rec."Item No.", Rec."Variant 3");
        SizeCaption_G[4] := GetSizeCaption(Rec."Item No.", Rec."Variant 4");
        SizeCaption_G[5] := GetSizeCaption(Rec."Item No.", Rec."Variant 5");
        SizeCaption_G[6] := GetSizeCaption(Rec."Item No.", Rec."Variant 6");
        SizeCaption_G[7] := GetSizeCaption(Rec."Item No.", Rec."Variant 7");
        SizeCaption_G[8] := GetSizeCaption(Rec."Item No.", Rec."Variant 8");
        SizeCaption_G[9] := GetSizeCaption(Rec."Item No.", Rec."Variant 9");
        SizeCaption_G[10] := GetSizeCaption(Rec."Item No.", Rec."Variant 10");
        SizeCaption_G[11] := GetSizeCaption(Rec."Item No.", Rec."Variant 11");
        SizeCaption_G[12] := GetSizeCaption(Rec."Item No.", Rec."Variant 12");
        SizeCaption_G[13] := GetSizeCaption(Rec."Item No.", Rec."Variant 13");
        SizeCaption_G[14] := GetSizeCaption(Rec."Item No.", Rec."Variant 14");
        SizeCaption_G[15] := GetSizeCaption(Rec."Item No.", Rec."Variant 15");
        SizeCaption_G[16] := GetSizeCaption(Rec."Item No.", Rec."Variant 16");
        SizeCaption_G[17] := GetSizeCaption(Rec."Item No.", Rec."Variant 17");
        SizeCaption_G[18] := GetSizeCaption(Rec."Item No.", Rec."Variant 18");
        SizeCaption_G[19] := GetSizeCaption(Rec."Item No.", Rec."Variant 19");
        SizeCaption_G[20] := GetSizeCaption(Rec."Item No.", Rec."Variant 20");

        //FN ROP 13.06.18...
        SizeCaption_G[21] := GetSizeCaption(Rec."Item No.", Rec."Variant 21");
        SizeCaption_G[22] := GetSizeCaption(Rec."Item No.", Rec."Variant 22");
        SizeCaption_G[23] := GetSizeCaption(Rec."Item No.", Rec."Variant 23");
        SizeCaption_G[24] := GetSizeCaption(Rec."Item No.", Rec."Variant 24");
        SizeCaption_G[25] := GetSizeCaption(Rec."Item No.", Rec."Variant 25");
        SizeCaption_G[26] := GetSizeCaption(Rec."Item No.", Rec."Variant 26");
        SizeCaption_G[27] := GetSizeCaption(Rec."Item No.", Rec."Variant 27");
        SizeCaption_G[28] := GetSizeCaption(Rec."Item No.", Rec."Variant 28");
        SizeCaption_G[29] := GetSizeCaption(Rec."Item No.", Rec."Variant 29");
        SizeCaption_G[30] := GetSizeCaption(Rec."Item No.", Rec."Variant 30");
        SizeCaption_G[31] := GetSizeCaption(Rec."Item No.", Rec."Variant 31");
        SizeCaption_G[32] := GetSizeCaption(Rec."Item No.", Rec."Variant 32");
        SizeCaption_G[33] := GetSizeCaption(Rec."Item No.", Rec."Variant 33");
        SizeCaption_G[34] := GetSizeCaption(Rec."Item No.", Rec."Variant 34");
        SizeCaption_G[35] := GetSizeCaption(Rec."Item No.", Rec."Variant 35");
        SizeCaption_G[36] := GetSizeCaption(Rec."Item No.", Rec."Variant 36");
        SizeCaption_G[37] := GetSizeCaption(Rec."Item No.", Rec."Variant 37");
        SizeCaption_G[38] := GetSizeCaption(Rec."Item No.", Rec."Variant 38");
        SizeCaption_G[39] := GetSizeCaption(Rec."Item No.", Rec."Variant 39");
        SizeCaption_G[40] := GetSizeCaption(Rec."Item No.", Rec."Variant 40");

        // ...FN ROP 13.06.18
    end;

    [Obsolete('Pending removal - replaced by procedure ShowSizeCaption', '20.2')]
    procedure GetSizeCaption(ItemNo_P: Code[20]; VariantCode_P: Code[10]): Code[10]
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        if ItemVariant_LT.Get(ItemNo_P, VariantCode_P) then
            exit(ItemVariant_LT."BET FN Size")
        else
            exit('');


        // if ItemSizeRatio_LT.Get(ItemNo_P,VariantCode_P) then begin
        //  if SizeRunsTotal_LT.Get(ItemSizeRatio_LT."Size Run") then
        //    exit(ItemSizeRatio_LT.Size + SizeRunsTotal_LT.Cup)
        //  else
        //    exit(ItemSizeRatio_LT.Size);
        // end else
        //  exit('');
        //### ...BEDAV SCH ASH 150930
    end;

    procedure ShowSizeCaption(BETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info")
    var
        ItemVariant: Record "Item Variant";
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        I_L: Integer;
        ItemVariantCode: Code[10];
    begin
        Clear(SizeCaption_G);
        RecRef_L.GetTable(BETFNAdvancedInventoryInfo);
        for I_L := 1 to 40 do begin
            FieldRef_L := RecRef_L.Field(100 + I_L);
            ItemVariantCode := FieldRef_L.Value;
            if ItemVariant.Get(BETFNAdvancedInventoryInfo."Item No.", ItemVariantCode) then
                SizeCaption_G[I_L] := '11,' + ConvertStr(BETFNAdvancedInventoryInfo."Size Run", ',', '.') + ',' + Format(I_L) + ',' + Format(ItemVariant."BET FN Size");
        end;
    end;

    procedure GetCaptionClassValue(FieldNo_P: Integer): Text[30]
    begin
        if SizeCaption_G[FieldNo_P] <> '' then
            exit(SizeCaption_G[FieldNo_P])
        else
            exit(' ');
    end;

    procedure SetStyle()
    begin
        Style_G := 'Standard';

        //### BEDAV SCH ASH 151124...
        case Rec."Line Type" of
            Rec."Line Type"::Inventory:
                Style_G := 'Strong';
            Rec."Line Type"::Location:
                Style_G := 'Standard';

            //### Verkauf: rot
            Rec."Line Type"::"Sales Order":
                Style_G := 'Unfavorable';
            Rec."Line Type"::"Sales Order Detail":
                Style_G := 'Attention';

            //### Einkauf: blau
            Rec."Line Type"::"Purchase Order":
                Style_G := 'StrongAccent';
            Rec."Line Type"::"Assembly Output Detail":
                Style_G := 'AttentionAccent';

            //### Montagezugang: blau
            Rec."Line Type"::"Assembly Output":
                Style_G := 'StrongAccent';

            //### Produktion: Blau
            Rec."Line Type"::"Production Output":
                Style_G := 'StrongAccent';
            Rec."Line Type"::"Production Output Detail":
                Style_G := 'AttentionAccent';

            //### Avis: Blau
            Rec."Line Type"::"Advice Order":
                Style_G := 'StrongAccent';
            Rec."Line Type"::"Advice Order Detail":
                Style_G := 'AttentionAccent';

            //### ausgehende Umlagerung: rot
            Rec."Line Type"::"Transfer Shipment":
                Style_G := 'Unfavorable';
            Rec."Line Type"::"Transfer Shipment Detail":
                Style_G := 'Attention';

            //### eingehende Umlagerung: blau
            Rec."Line Type"::"Transfer Receipt":
                Style_G := 'StrongAccent';
            Rec."Line Type"::"Transfer Receipt Detail":
                Style_G := 'AttentionAccent';

            //### Montageverbrauch (reserviert + nicht reserviert): rot
            Rec."Line Type"::"Assembly Cons.":
                Style_G := 'Unfavorable';
            Rec."Line Type"::"Assembly Cons. Detail":
                Style_G := 'Attention';

            //### Produktion: Rot
            Rec."Line Type"::"Production Consumption":
                Style_G := 'Attention';
            Rec."Line Type"::"Production Consumption Detail":
                Style_G := 'Attention';

            //### theor. Bestand:
            Rec."Line Type"::TheoreticalInv:
                Style_G := 'Ambiguous';


        end;

        //### ...BEDAV SCH ASH 151124
    end;

    procedure SetHide()
    begin
        HideValue_G := not (Rec."Line Type" in [Rec."Line Type"::Inventory]);
    end;

    procedure SetItemFilter(FilterValue_P: Code[20])
    begin
        //SCH AxS 04.11.15
        ItemNoFilter_G := FilterValue_P;
        FilterSet_G := true;
    end;

    procedure SetLocationFIlter(FilterValue_P: Code[10])
    begin
        //SCH AxS 04.11.15
        LocationFilter_G := FilterValue_P;
        FilterSet_G := true;
    end;

    procedure SetColourFilter(FilterValue_P: Code[10])
    begin
        //SCH AxS 04.11.15
        ColourFilter_G := FilterValue_P;
        FilterSet_G := true;
    end;
}
