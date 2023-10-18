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
        if FilterSet_G then
            CallCreation()
        else
            if LocationFilter_G = '' then
                AdvancedInvInformationMgt_GC.SetLocationFilter(LocationFilter_G);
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

    procedure SetColourFilter(FilterValue_P: Code[35])
    begin
        //SCH AxS 04.11.15
        ColourFilter_G := FilterValue_P;
        FilterSet_G := true;
    end;
}
