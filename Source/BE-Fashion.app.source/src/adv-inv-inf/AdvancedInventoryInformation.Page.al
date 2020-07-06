page 5232691 "Advanced InventoryInformation"
{
    // Übernommen aus Schoeffel
    // beterna ROP 13.06.18 - #1141 "Value 21".."Value 40"

    Caption = 'Advanced Inventory Information';
    DataCaptionExpression = AdvancedInventoryInformationLbl;
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    PopulateAllFields = true;
    PromotedActionCategories = 'New,Process,Report,Documents';
    SourceTable = "Advanced Inventory Information";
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
                            ItemSearch_LP: Page "Item Search";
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
                        TableRelation = Colour;
                    }
                    field(SizeFilter; SizeFilter_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Size Filter.';
                        Caption = 'Size Filter';
                        TableRelation = "Sizes Total";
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
                        TableRelation = "Location Group";

                        trigger OnValidate()
                        var
                            LocationGroup_LT: Record "Location Group";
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
                IndentationColumn = Indentation;
                IndentationControls = "Item No.";
                ShowAsTree = true;
                field(Text; Text)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Text.';
                    StyleExpr = Style_G;
                }
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    StyleExpr = Style_G;
                }
                field("Option Order"; "Option Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document is an Option Order.';
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Enabled = false;
                    StyleExpr = Style_G;
                }
                field("Item No. 2"; "Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                }
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Vendor Name"; "Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
                    Editable = false;
                    Visible = false;
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                    HideValue = HideValue_G;
                    StyleExpr = Style_G;
                    Visible = false;
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    StyleExpr = Style_G;
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    HideValue = HideValue_G;
                    StyleExpr = Style_G;
                }
                field("Calendar Week"; "Calendar Week")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calendar Week.';
                    StyleExpr = Style_G;
                }
                field("Calendar Year"; "Calendar Year")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calendar Year.';
                    StyleExpr = Style_G;
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    StyleExpr = Style_G;
                }
                field("From Date"; "From Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Date.';
                    StyleExpr = Style_G;
                    Visible = false;
                }
                field("To Date"; "To Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ending Date.';
                    StyleExpr = Style_G;
                    Visible = false;
                }
                field("Activity Date"; "Activity Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Activity Date.';
                    StyleExpr = Style_G;
                }
                field("Calendar Week Sorting"; "Calendar Week Sorting")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calendar Week Sorting.';
                    Visible = false;
                }
                field("Calendar Year Sorting"; "Calendar Year Sorting")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calendar Year Sorting.';
                    Visible = false;
                }
                field("Total Quantity"; "Total Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Quantity.';
                    StyleExpr = Style_G;
                }
                field("Value 1"; "Value 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 1.';
                    CaptionClass = GetCaptionClassValue(1);
                    StyleExpr = Style_G;
                }
                field("Value 2"; "Value 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 2.';
                    CaptionClass = GetCaptionClassValue(2);
                    StyleExpr = Style_G;
                }
                field("Value 3"; "Value 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 3.';
                    CaptionClass = GetCaptionClassValue(3);
                    StyleExpr = Style_G;
                }
                field("Value 4"; "Value 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 4.';
                    CaptionClass = GetCaptionClassValue(4);
                    StyleExpr = Style_G;
                }
                field("Value 5"; "Value 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 5.';
                    CaptionClass = GetCaptionClassValue(5);
                    StyleExpr = Style_G;
                }
                field("Value 6"; "Value 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 6.';
                    CaptionClass = GetCaptionClassValue(6);
                    StyleExpr = Style_G;
                }
                field("Value 7"; "Value 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 7.';
                    CaptionClass = GetCaptionClassValue(7);
                    StyleExpr = Style_G;
                }
                field("Value 8"; "Value 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 8.';
                    CaptionClass = GetCaptionClassValue(8);
                    StyleExpr = Style_G;
                }
                field("Value 9"; "Value 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 9.';
                    CaptionClass = GetCaptionClassValue(9);
                    StyleExpr = Style_G;
                }
                field("Value 10"; "Value 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 10.';
                    CaptionClass = GetCaptionClassValue(10);
                    StyleExpr = Style_G;
                }
                field("Value 11"; "Value 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 11.';
                    CaptionClass = GetCaptionClassValue(11);
                    StyleExpr = Style_G;
                }
                field("Value 12"; "Value 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 12.';
                    CaptionClass = GetCaptionClassValue(12);
                    StyleExpr = Style_G;
                }
                field("Value 13"; "Value 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 13.';
                    CaptionClass = GetCaptionClassValue(13);
                    StyleExpr = Style_G;
                }
                field("Value 14"; "Value 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 14.';
                    CaptionClass = GetCaptionClassValue(14);
                    StyleExpr = Style_G;
                }
                field("Value 15"; "Value 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 15.';
                    CaptionClass = GetCaptionClassValue(15);
                    StyleExpr = Style_G;
                }
                field("Value 16"; "Value 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 16.';
                    CaptionClass = GetCaptionClassValue(16);
                    StyleExpr = Style_G;
                }
                field("Value 17"; "Value 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 17.';
                    CaptionClass = GetCaptionClassValue(17);
                    StyleExpr = Style_G;
                }
                field("Value 18"; "Value 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 18.';
                    CaptionClass = GetCaptionClassValue(18);
                    StyleExpr = Style_G;
                }
                field("Value 19"; "Value 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 19.';
                    CaptionClass = GetCaptionClassValue(19);
                    StyleExpr = Style_G;
                }
                field("Value 20"; "Value 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 20.';
                    CaptionClass = GetCaptionClassValue(20);
                    StyleExpr = Style_G;
                }
                field("Value 21"; "Value 21")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 21.';
                    CaptionClass = GetCaptionClassValue(21);
                    StyleExpr = Style_G;
                }
                field("Value 22"; "Value 22")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 22.';
                    CaptionClass = GetCaptionClassValue(22);
                    StyleExpr = Style_G;
                }
                field("Value 23"; "Value 23")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 23.';
                    CaptionClass = GetCaptionClassValue(23);
                    StyleExpr = Style_G;
                }
                field("Value 24"; "Value 24")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 24.';
                    CaptionClass = GetCaptionClassValue(24);
                    StyleExpr = Style_G;
                }
                field("Value 25"; "Value 25")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 25.';
                    CaptionClass = GetCaptionClassValue(25);
                    StyleExpr = Style_G;
                }
                field("Value 26"; "Value 26")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 26.';
                    CaptionClass = GetCaptionClassValue(26);
                    StyleExpr = Style_G;
                }
                field("Value 27"; "Value 27")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 27.';
                    CaptionClass = GetCaptionClassValue(27);
                    StyleExpr = Style_G;
                }
                field("Value 28"; "Value 28")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 28.';
                    CaptionClass = GetCaptionClassValue(28);
                    StyleExpr = Style_G;
                }
                field("Value 29"; "Value 29")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 29.';
                    CaptionClass = GetCaptionClassValue(29);
                    StyleExpr = Style_G;
                }
                field("Value 30"; "Value 30")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 30.';
                    CaptionClass = GetCaptionClassValue(30);
                    StyleExpr = Style_G;
                }
                field("Value 31"; "Value 31")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 31.';
                    CaptionClass = GetCaptionClassValue(31);
                    StyleExpr = Style_G;
                }
                field("Value 32"; "Value 32")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 32.';
                    CaptionClass = GetCaptionClassValue(32);
                    StyleExpr = Style_G;
                }
                field("Value 33"; "Value 33")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 33.';
                    CaptionClass = GetCaptionClassValue(33);
                    StyleExpr = Style_G;
                }
                field("Value 34"; "Value 34")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 34.';
                    CaptionClass = GetCaptionClassValue(34);
                    StyleExpr = Style_G;
                }
                field("Value 35"; "Value 35")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 35.';
                    CaptionClass = GetCaptionClassValue(35);
                    StyleExpr = Style_G;
                }
                field("Value 36"; "Value 36")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 36.';
                    CaptionClass = GetCaptionClassValue(36);
                    StyleExpr = Style_G;
                }
                field("Value 37"; "Value 37")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 37.';
                    CaptionClass = GetCaptionClassValue(37);
                    StyleExpr = Style_G;
                }
                field("Value 38"; "Value 38")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 38.';
                    CaptionClass = GetCaptionClassValue(38);
                    StyleExpr = Style_G;
                }
                field("Value 39"; "Value 39")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 39.';
                    CaptionClass = GetCaptionClassValue(39);
                    StyleExpr = Style_G;
                }
                field("Value 40"; "Value 40")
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
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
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
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    AdvancedInvInformationMgt_GC.OpenDocument(Rec);
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        ShowSize();
    end;

    trigger OnAfterGetRecord()
    begin
        SetStyle();
        SetHide();
    end;

    trigger OnInit()
    begin
        Init();
        Insert();
    end;

    trigger OnOpenPage()
    begin
        if FilterSet_G then
            CallCreation()
        else
            if LocationFilter_G = '' then
                AdvancedInvInformationMgt_GC.SetLocationFilter(LocationFilter_G);

    end;

    var
        AdvancedInvInformationMgt_GC: Codeunit "Advanced Inv.Information Mgt.";
        SizeCaption_G: array[40] of Code[30];
        ItemNoFilter_G: Text[100];
        ColourFilter_G: Text[100];
        SizeFilter_G: Text[100];
        LocationFilter_G: Text[100];
        CurrDateTime_G: DateTime;
        AdvancedInventoryInformationLbl: Label 'Advanced Inventory Information';
        Style_G: Text;
        HideValue_G: Boolean;
        FilterSet_G: Boolean;
        GroupLocations_G: Boolean;
        LocGroupFilter_G: Code[10];
        ItemNo2Filter_G: Text[100];

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
    procedure ShowSize()
    begin
        Clear(SizeCaption_G);
        SizeCaption_G[1] := GetSizeCaption("Item No.", "Variant 1");
        SizeCaption_G[2] := GetSizeCaption("Item No.", "Variant 2");
        SizeCaption_G[3] := GetSizeCaption("Item No.", "Variant 3");
        SizeCaption_G[4] := GetSizeCaption("Item No.", "Variant 4");
        SizeCaption_G[5] := GetSizeCaption("Item No.", "Variant 5");
        SizeCaption_G[6] := GetSizeCaption("Item No.", "Variant 6");
        SizeCaption_G[7] := GetSizeCaption("Item No.", "Variant 7");
        SizeCaption_G[8] := GetSizeCaption("Item No.", "Variant 8");
        SizeCaption_G[9] := GetSizeCaption("Item No.", "Variant 9");
        SizeCaption_G[10] := GetSizeCaption("Item No.", "Variant 10");
        SizeCaption_G[11] := GetSizeCaption("Item No.", "Variant 11");
        SizeCaption_G[12] := GetSizeCaption("Item No.", "Variant 12");
        SizeCaption_G[13] := GetSizeCaption("Item No.", "Variant 13");
        SizeCaption_G[14] := GetSizeCaption("Item No.", "Variant 14");
        SizeCaption_G[15] := GetSizeCaption("Item No.", "Variant 15");
        SizeCaption_G[16] := GetSizeCaption("Item No.", "Variant 16");
        SizeCaption_G[17] := GetSizeCaption("Item No.", "Variant 17");
        SizeCaption_G[18] := GetSizeCaption("Item No.", "Variant 18");
        SizeCaption_G[19] := GetSizeCaption("Item No.", "Variant 19");
        SizeCaption_G[20] := GetSizeCaption("Item No.", "Variant 20");

        //FN ROP 13.06.18...
        SizeCaption_G[21] := GetSizeCaption("Item No.", "Variant 21");
        SizeCaption_G[22] := GetSizeCaption("Item No.", "Variant 22");
        SizeCaption_G[23] := GetSizeCaption("Item No.", "Variant 23");
        SizeCaption_G[24] := GetSizeCaption("Item No.", "Variant 24");
        SizeCaption_G[25] := GetSizeCaption("Item No.", "Variant 25");
        SizeCaption_G[26] := GetSizeCaption("Item No.", "Variant 26");
        SizeCaption_G[27] := GetSizeCaption("Item No.", "Variant 27");
        SizeCaption_G[28] := GetSizeCaption("Item No.", "Variant 28");
        SizeCaption_G[29] := GetSizeCaption("Item No.", "Variant 29");
        SizeCaption_G[30] := GetSizeCaption("Item No.", "Variant 30");
        SizeCaption_G[31] := GetSizeCaption("Item No.", "Variant 31");
        SizeCaption_G[32] := GetSizeCaption("Item No.", "Variant 32");
        SizeCaption_G[33] := GetSizeCaption("Item No.", "Variant 33");
        SizeCaption_G[34] := GetSizeCaption("Item No.", "Variant 34");
        SizeCaption_G[35] := GetSizeCaption("Item No.", "Variant 35");
        SizeCaption_G[36] := GetSizeCaption("Item No.", "Variant 36");
        SizeCaption_G[37] := GetSizeCaption("Item No.", "Variant 37");
        SizeCaption_G[38] := GetSizeCaption("Item No.", "Variant 38");
        SizeCaption_G[39] := GetSizeCaption("Item No.", "Variant 39");
        SizeCaption_G[40] := GetSizeCaption("Item No.", "Variant 40");

        // ...FN ROP 13.06.18
    end;

    [Scope('OnPrem')]
    procedure GetSizeCaption(ItemNo_P: Code[20]; VariantCode_P: Code[10]): Code[10]
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        if ItemVariant_LT.Get(ItemNo_P, VariantCode_P) then
            exit(ItemVariant_LT.Size)
        else
            exit('');


        // IF ItemSizeRatio_LT.GET(ItemNo_P,VariantCode_P) THEN BEGIN
        //  IF SizeRunsTotal_LT.GET(ItemSizeRatio_LT."Size Run") THEN
        //    EXIT(ItemSizeRatio_LT.Size + SizeRunsTotal_LT.Cup)
        //  ELSE
        //    EXIT(ItemSizeRatio_LT.Size);
        // END ELSE
        //  EXIT('');
        //### ...BEDAV SCH ASH 150930
    end;

    [Scope('OnPrem')]
    procedure GetCaptionClassValue(FieldNo_P: Integer): Text[30]
    begin
        if SizeCaption_G[FieldNo_P] <> '' then
            exit(SizeCaption_G[FieldNo_P])
        else
            exit(' ');
    end;

    [Scope('OnPrem')]
    procedure SetStyle()
    begin
        Style_G := 'Standard';

        //### BEDAV SCH ASH 151124...
        case "Line Type" of
            "Line Type"::Inventory:
                Style_G := 'Strong';
            "Line Type"::Location:
                Style_G := 'Standard';

            //### Verkauf: rot
            "Line Type"::"Sales Order":
                Style_G := 'Unfavorable';
            "Line Type"::"Sales Order Detail":
                Style_G := 'Attention';

            //### Einkauf: blau
            "Line Type"::"Purchase Order":
                Style_G := 'StrongAccent';
            "Line Type"::"Assembly Output Detail":
                Style_G := 'AttentionAccent';

            //### Montagezugang: blau
            "Line Type"::"Assembly Output":
                Style_G := 'StrongAccent';

            //### Produktion: Blau
            "Line Type"::"Production Output":
                Style_G := 'StrongAccent';
            "Line Type"::"Production Output Detail":
                Style_G := 'AttentionAccent';

            //### Avis: Blau
            "Line Type"::"Advice Order":
                Style_G := 'StrongAccent';
            "Line Type"::"Advice Order Detail":
                Style_G := 'AttentionAccent';

            //### ausgehende Umlagerung: rot
            "Line Type"::"Transfer Shipment":
                Style_G := 'Unfavorable';
            "Line Type"::"Transfer Shipment Detail":
                Style_G := 'Attention';

            //### eingehende Umlagerung: blau
            "Line Type"::"Transfer Receipt":
                Style_G := 'StrongAccent';
            "Line Type"::"Transfer Receipt Detail":
                Style_G := 'AttentionAccent';

            //### Montageverbrauch (reserviert + nicht reserviert): rot
            "Line Type"::"Assembly Cons.":
                Style_G := 'Unfavorable';
            "Line Type"::"Assembly Cons. Detail":
                Style_G := 'Attention';

            //### Produktion: Rot
            "Line Type"::"Production Consumption":
                Style_G := 'Attention';
            "Line Type"::"Production Consumption Detail":
                Style_G := 'Attention';

            //### theor. Bestand:
            "Line Type"::TheoreticalInv:
                Style_G := 'Ambiguous';


        end;

        //### ...BEDAV SCH ASH 151124
    end;

    [Scope('OnPrem')]
    procedure SetHide()
    begin
        HideValue_G := not ("Line Type" in ["Line Type"::Inventory]);
    end;

    [Scope('OnPrem')]
    procedure SetItemFilter(FilterValue_P: Code[20])
    begin
        //SCH AxS 04.11.15
        ItemNoFilter_G := FilterValue_P;
        FilterSet_G := true;
    end;

    [Scope('OnPrem')]
    procedure SetLocationFIlter(FilterValue_P: Code[10])
    begin
        //SCH AxS 04.11.15
        LocationFilter_G := FilterValue_P;
        FilterSet_G := true;
    end;

    [Scope('OnPrem')]
    procedure SetColourFilter(FilterValue_P: Code[10])
    begin
        //SCH AxS 04.11.15
        ColourFilter_G := FilterValue_P;
        FilterSet_G := true;
    end;
}

