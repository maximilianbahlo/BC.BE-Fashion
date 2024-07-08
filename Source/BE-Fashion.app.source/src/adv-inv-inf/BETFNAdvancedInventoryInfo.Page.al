/// <summary>
/// [adv-inv-inf]
/// Modules: 
/// </summary>
page 5232691 "BET FN Advanced Inventory Info"
{
    // Übernommen aus Schoeffel
    // beterna ROP 13.06.18 - #1141 "Value 21".."Value 40"

    ApplicationArea = All;
    UsageCategory = None;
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
    ObsoleteState = Pending;
    ObsoleteReason = '#31008 Pending removal - page will be replaced with Page BET FN Advanced Invt Info';
    ObsoleteTag = '23.5';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control71068)
                {
                    ShowCaption = false;
                    field(ItemNoFilter; ItemNoFilterGlobal)
                    {
                        ToolTip = 'Specifies the Item No. Filter.';
                        Caption = 'Item Filter';
                        TableRelation = Item;

                        trigger OnAssistEdit()
                        var
                            BETFNItemSearch: Page "BET FN Item Search";
                        begin
                            Clear(BETFNItemSearch);
                            //ItemSearch_LP.CalledFromSingleField();    //### BEDAV SCH ASH 150930
                            BETFNItemSearch.RunModal();
                            ItemNoFilterGlobal := BETFNItemSearch.GetSelectedItemNo();
                        end;
                    }
                    field(ItemNo2Filter; ItemNo2FilterGlobal)
                    {
                        ToolTip = 'Specifies the Item No. 2 Filter.';
                        Caption = 'Item No. 2 Filter';
                    }
                    field(ColourFilter; ColourFilterGlobal)
                    {
                        ToolTip = 'Specifies the Colour Filter.';
                        Caption = 'Colour Filter';
                        TableRelation = "BET FN Colour";
                    }
                    field(SizeFilter; SizeFilterGlobal)
                    {
                        ToolTip = 'Specifies the Size Filter.';
                        Caption = 'Size Filter';
                        TableRelation = "BET FN Sizes Total";
                    }
                }
                group(Control71814)
                {
                    ShowCaption = false;
                    field(LocGroupFilter; LocGroupFilterGlobal)
                    {
                        ToolTip = 'Specifies the location group filter.';
                        Caption = 'Location group filter';
                        TableRelation = "BET FN Location Group";

                        trigger OnValidate()
                        var
                            BETFNLocationGroup: Record "BET FN Location Group";
                        begin
                            //### BEDAV SCH ASH 160112...
                            if LocGroupFilterGlobal <> '' then begin
                                LocationFilterGlobal := '';
                                LocationFilterGlobal := CopyStr(BETFNLocationGroup.GetLocationFilter(LocGroupFilterGlobal, CompanyName()), 1, 100);
                            end;
                            //### ...BEDAV SCH ASH 160112
                        end;
                    }
                    field(LocationFilter; LocationFilterGlobal)
                    {
                        ToolTip = 'Specifies the Location Filter.';
                        Caption = 'Location Filter';
                        TableRelation = Location;
                    }
                    field(CurrDateTime; CurrDateTimeGlobal)
                    {
                        ToolTip = 'Specifies the Current Date Time.';
                        Caption = 'Current Date Time';
                        Editable = false;
                    }
                    field(GroupLocations; GroupLocationsGlobal)
                    {
                        ToolTip = 'Specifies the Group Locations.';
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
                field("Text"; Rec.Text)
                {
                    ToolTip = 'Specifies the Text.';
                    StyleExpr = StyleGlobal;
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                    StyleExpr = StyleGlobal;
                }
                field("Option Order"; Rec."Option Order")
                {
                    ToolTip = 'Specifies if the document is an Option Order.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                    Enabled = false;
                    StyleExpr = StyleGlobal;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ToolTip = 'Specifies the Item No. 2.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the Vendor Name.';
                    Editable = false;
                    Visible = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                    HideValue = HideValueGlobal;
                    StyleExpr = StyleGlobal;
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                    StyleExpr = StyleGlobal;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                    HideValue = HideValueGlobal;
                    StyleExpr = StyleGlobal;
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ToolTip = 'Specifies the Lot No. of the Item.';
                    Visible = LotNosVisible;
                }
                field("Calendar Week"; Rec."Calendar Week")
                {
                    ToolTip = 'Specifies the Calendar Week.';
                    StyleExpr = StyleGlobal;
                }
                field("Calendar Year"; Rec."Calendar Year")
                {
                    ToolTip = 'Specifies the Calendar Year.';
                    StyleExpr = StyleGlobal;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                    StyleExpr = StyleGlobal;
                }
                field("From Date"; Rec."From Date")
                {
                    ToolTip = 'Specifies the Starting Date.';
                    StyleExpr = StyleGlobal;
                    Visible = false;
                }
                field("To Date"; Rec."To Date")
                {
                    ToolTip = 'Specifies the Ending Date.';
                    StyleExpr = StyleGlobal;
                    Visible = false;
                }
                field("Activity Date"; Rec."Activity Date")
                {
                    ToolTip = 'Specifies the Activity Date.';
                    StyleExpr = StyleGlobal;
                }
                field("Calendar Week Sorting"; Rec."Calendar Week Sorting")
                {
                    ToolTip = 'Specifies the Calendar Week Sorting.';
                    Visible = false;
                }
                field("Calendar Year Sorting"; Rec."Calendar Year Sorting")
                {
                    ToolTip = 'Specifies the Calendar Year Sorting.';
                    Visible = false;
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    ToolTip = 'Specifies the Total Quantity.';
                    StyleExpr = StyleGlobal;
                }
                field("Value 1"; Rec."Value 1")
                {
                    ToolTip = 'Specifies the Value 1.';
                    CaptionClass = GetCaptionClassValue(1);
                    StyleExpr = StyleGlobal;
                }
                field("Value 2"; Rec."Value 2")
                {
                    ToolTip = 'Specifies the Value 2.';
                    CaptionClass = GetCaptionClassValue(2);
                    StyleExpr = StyleGlobal;
                }
                field("Value 3"; Rec."Value 3")
                {
                    ToolTip = 'Specifies the Value 3.';
                    CaptionClass = GetCaptionClassValue(3);
                    StyleExpr = StyleGlobal;
                }
                field("Value 4"; Rec."Value 4")
                {
                    ToolTip = 'Specifies the Value 4.';
                    CaptionClass = GetCaptionClassValue(4);
                    StyleExpr = StyleGlobal;
                }
                field("Value 5"; Rec."Value 5")
                {
                    ToolTip = 'Specifies the Value 5.';
                    CaptionClass = GetCaptionClassValue(5);
                    StyleExpr = StyleGlobal;
                }
                field("Value 6"; Rec."Value 6")
                {
                    ToolTip = 'Specifies the Value 6.';
                    CaptionClass = GetCaptionClassValue(6);
                    StyleExpr = StyleGlobal;
                }
                field("Value 7"; Rec."Value 7")
                {
                    ToolTip = 'Specifies the Value 7.';
                    CaptionClass = GetCaptionClassValue(7);
                    StyleExpr = StyleGlobal;
                }
                field("Value 8"; Rec."Value 8")
                {
                    ToolTip = 'Specifies the Value 8.';
                    CaptionClass = GetCaptionClassValue(8);
                    StyleExpr = StyleGlobal;
                }
                field("Value 9"; Rec."Value 9")
                {
                    ToolTip = 'Specifies the Value 9.';
                    CaptionClass = GetCaptionClassValue(9);
                    StyleExpr = StyleGlobal;
                }
                field("Value 10"; Rec."Value 10")
                {
                    ToolTip = 'Specifies the Value 10.';
                    CaptionClass = GetCaptionClassValue(10);
                    StyleExpr = StyleGlobal;
                }
                field("Value 11"; Rec."Value 11")
                {
                    ToolTip = 'Specifies the Value 11.';
                    CaptionClass = GetCaptionClassValue(11);
                    StyleExpr = StyleGlobal;
                }
                field("Value 12"; Rec."Value 12")
                {
                    ToolTip = 'Specifies the Value 12.';
                    CaptionClass = GetCaptionClassValue(12);
                    StyleExpr = StyleGlobal;
                }
                field("Value 13"; Rec."Value 13")
                {
                    ToolTip = 'Specifies the Value 13.';
                    CaptionClass = GetCaptionClassValue(13);
                    StyleExpr = StyleGlobal;
                }
                field("Value 14"; Rec."Value 14")
                {
                    ToolTip = 'Specifies the Value 14.';
                    CaptionClass = GetCaptionClassValue(14);
                    StyleExpr = StyleGlobal;
                }
                field("Value 15"; Rec."Value 15")
                {
                    ToolTip = 'Specifies the Value 15.';
                    CaptionClass = GetCaptionClassValue(15);
                    StyleExpr = StyleGlobal;
                }
                field("Value 16"; Rec."Value 16")
                {
                    ToolTip = 'Specifies the Value 16.';
                    CaptionClass = GetCaptionClassValue(16);
                    StyleExpr = StyleGlobal;
                }
                field("Value 17"; Rec."Value 17")
                {
                    ToolTip = 'Specifies the Value 17.';
                    CaptionClass = GetCaptionClassValue(17);
                    StyleExpr = StyleGlobal;
                }
                field("Value 18"; Rec."Value 18")
                {
                    ToolTip = 'Specifies the Value 18.';
                    CaptionClass = GetCaptionClassValue(18);
                    StyleExpr = StyleGlobal;
                }
                field("Value 19"; Rec."Value 19")
                {
                    ToolTip = 'Specifies the Value 19.';
                    CaptionClass = GetCaptionClassValue(19);
                    StyleExpr = StyleGlobal;
                }
                field("Value 20"; Rec."Value 20")
                {
                    ToolTip = 'Specifies the Value 20.';
                    CaptionClass = GetCaptionClassValue(20);
                    StyleExpr = StyleGlobal;
                }
                field("Value 21"; Rec."Value 21")
                {
                    ToolTip = 'Specifies the Value 21.';
                    CaptionClass = GetCaptionClassValue(21);
                    StyleExpr = StyleGlobal;
                }
                field("Value 22"; Rec."Value 22")
                {
                    ToolTip = 'Specifies the Value 22.';
                    CaptionClass = GetCaptionClassValue(22);
                    StyleExpr = StyleGlobal;
                }
                field("Value 23"; Rec."Value 23")
                {
                    ToolTip = 'Specifies the Value 23.';
                    CaptionClass = GetCaptionClassValue(23);
                    StyleExpr = StyleGlobal;
                }
                field("Value 24"; Rec."Value 24")
                {
                    ToolTip = 'Specifies the Value 24.';
                    CaptionClass = GetCaptionClassValue(24);
                    StyleExpr = StyleGlobal;
                }
                field("Value 25"; Rec."Value 25")
                {
                    ToolTip = 'Specifies the Value 25.';
                    CaptionClass = GetCaptionClassValue(25);
                    StyleExpr = StyleGlobal;
                }
                field("Value 26"; Rec."Value 26")
                {
                    ToolTip = 'Specifies the Value 26.';
                    CaptionClass = GetCaptionClassValue(26);
                    StyleExpr = StyleGlobal;
                }
                field("Value 27"; Rec."Value 27")
                {
                    ToolTip = 'Specifies the Value 27.';
                    CaptionClass = GetCaptionClassValue(27);
                    StyleExpr = StyleGlobal;
                }
                field("Value 28"; Rec."Value 28")
                {
                    ToolTip = 'Specifies the Value 28.';
                    CaptionClass = GetCaptionClassValue(28);
                    StyleExpr = StyleGlobal;
                }
                field("Value 29"; Rec."Value 29")
                {
                    ToolTip = 'Specifies the Value 29.';
                    CaptionClass = GetCaptionClassValue(29);
                    StyleExpr = StyleGlobal;
                }
                field("Value 30"; Rec."Value 30")
                {
                    ToolTip = 'Specifies the Value 30.';
                    CaptionClass = GetCaptionClassValue(30);
                    StyleExpr = StyleGlobal;
                }
                field("Value 31"; Rec."Value 31")
                {
                    ToolTip = 'Specifies the Value 31.';
                    CaptionClass = GetCaptionClassValue(31);
                    StyleExpr = StyleGlobal;
                }
                field("Value 32"; Rec."Value 32")
                {
                    ToolTip = 'Specifies the Value 32.';
                    CaptionClass = GetCaptionClassValue(32);
                    StyleExpr = StyleGlobal;
                }
                field("Value 33"; Rec."Value 33")
                {
                    ToolTip = 'Specifies the Value 33.';
                    CaptionClass = GetCaptionClassValue(33);
                    StyleExpr = StyleGlobal;
                }
                field("Value 34"; Rec."Value 34")
                {
                    ToolTip = 'Specifies the Value 34.';
                    CaptionClass = GetCaptionClassValue(34);
                    StyleExpr = StyleGlobal;
                }
                field("Value 35"; Rec."Value 35")
                {
                    ToolTip = 'Specifies the Value 35.';
                    CaptionClass = GetCaptionClassValue(35);
                    StyleExpr = StyleGlobal;
                }
                field("Value 36"; Rec."Value 36")
                {
                    ToolTip = 'Specifies the Value 36.';
                    CaptionClass = GetCaptionClassValue(36);
                    StyleExpr = StyleGlobal;
                }
                field("Value 37"; Rec."Value 37")
                {
                    ToolTip = 'Specifies the Value 37.';
                    CaptionClass = GetCaptionClassValue(37);
                    StyleExpr = StyleGlobal;
                }
                field("Value 38"; Rec."Value 38")
                {
                    ToolTip = 'Specifies the Value 38.';
                    CaptionClass = GetCaptionClassValue(38);
                    StyleExpr = StyleGlobal;
                }
                field("Value 39"; Rec."Value 39")
                {
                    ToolTip = 'Specifies the Value 39.';
                    CaptionClass = GetCaptionClassValue(39);
                    StyleExpr = StyleGlobal;
                }
                field("Value 40"; Rec."Value 40")
                {
                    ToolTip = 'Specifies the Value 40.';
                    CaptionClass = GetCaptionClassValue(40);
                    StyleExpr = StyleGlobal;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Search)
            {
                Caption = 'Search';
                ToolTip = 'Search';
                Image = View;
                ShortcutKey = 'F7';

                trigger OnAction()
                begin
                    CallCreation();
                end;
            }
            action(OpenDocument)
            {
                Caption = 'Open Document';
                ToolTip = 'Open Document';
                Image = "Order";

                trigger OnAction()
                begin
                    BETFNAdvancedInvtInfoMgtGlobal.OpenDocument(Rec);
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
        TempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary;
    begin
        TempBETFNAdvancedInventoryInfo.Copy(Rec, true);
        if TempBETFNAdvancedInventoryInfo.Get(Rec."Entry No.") then
            ShowSizeCaption(TempBETFNAdvancedInventoryInfo);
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
    var
        IsHandled: Boolean;
    begin
        BETFNFashionSetup.Get();
        LotNosVisible := BETFNFashionSetup."Advanced Invt Inf with Lots";
        if FilterSetGlobal then
            CallCreation()
        else begin
            OnBeforeSetLocationFilter2(LocationFilterGlobal, Ishandled);
            if not IsHandled then
                if LocationFilterGlobal = '' then
                    BETFNAdvancedInvtInfoMgtGlobal.SetLocationFilter(LocationFilterGlobal);
        end;

    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNAdvancedInvtInfoMgtGlobal: Codeunit "BET FN Advanced Invt Info Mgt";
        LotNosVisible: Boolean;
        FilterSetGlobal: Boolean;
        GroupLocationsGlobal: Boolean;
        HideValueGlobal: Boolean;
        LocGroupFilterGlobal: Code[10];
        SizeCaptionGlobal: array[40] of Code[30];
        CurrDateTimeGlobal: DateTime;
        AdvancedInventoryInformationLbl: Label 'Advanced Inventory Information';
        StyleGlobal: Text;
        ColourFilterGlobal: Text;
        ItemNo2FilterGlobal: Text;
        ItemNoFilterGlobal: Text;
        LocationFilterGlobal: Text;
        SizeFilterGlobal: Text;

    /// <summary>
    /// Call Creation.
    /// </summary>
    procedure CallCreation()
    begin
        Clear(BETFNAdvancedInvtInfoMgtGlobal);
        BETFNAdvancedInvtInfoMgtGlobal.SetFilters(ItemNoFilterGlobal,
                                                      ColourFilterGlobal,
                                                      LocationFilterGlobal,
                                                      SizeFilterGlobal,
                                                      ItemNo2FilterGlobal);

        BETFNAdvancedInvtInfoMgtGlobal.CreateAdvancedInventoryMatrix(Rec, GroupLocationsGlobal);
        CurrDateTimeGlobal := CurrentDateTime();
    end;

    /// <summary>
    /// Show Size Caption.
    /// </summary>
    /// <param name="BETFNAdvancedInventoryInfo">Record "BET FN Advanced Inventory Info".</param>
    procedure ShowSizeCaption(BETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info")
    var
        ItemVariant: Record "Item Variant";
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        ItemVariantCode: Code[10];
        i: Integer;
    begin
        Clear(SizeCaptionGlobal);
        RecordRef.GetTable(BETFNAdvancedInventoryInfo);
        for i := 1 to 40 do begin
            FieldRef := RecordRef.Field(100 + i);
            ItemVariantCode := FieldRef.Value;
            if ItemVariant.Get(BETFNAdvancedInventoryInfo."Item No.", ItemVariantCode) then
                SizeCaptionGlobal[i] := '11,' + ConvertStr(BETFNAdvancedInventoryInfo."Size Run", ',', '.') + ',' + Format(i) + ',' + Format(ItemVariant."BET FN Size");
        end;
    end;

    /// <summary>
    /// Get Caption Class Value.
    /// </summary>
    /// <param name="FieldNo">Integer.</param>
    /// <returns>Return value of type Text[30].</returns>
    procedure GetCaptionClassValue(FieldNo: Integer): Text[30]
    begin
        if SizeCaptionGlobal[FieldNo] <> '' then
            exit(SizeCaptionGlobal[FieldNo])
        else
            exit(' ');
    end;

    /// <summary>
    /// Set Style.
    /// </summary>
    procedure SetStyle()
    begin
        StyleGlobal := 'Standard';

        //### BEDAV SCH ASH 151124...
        case Rec."Line Type" of
            Rec."Line Type"::Inventory:
                StyleGlobal := 'Strong';
            Rec."Line Type"::Location:
                StyleGlobal := 'Standard';

            //### Verkauf: rot
            Rec."Line Type"::"Sales Order":
                StyleGlobal := 'Unfavorable';
            Rec."Line Type"::"Sales Order Detail":
                StyleGlobal := 'Attention';

            //### Einkauf: blau
            Rec."Line Type"::"Purchase Order":
                StyleGlobal := 'StrongAccent';
            Rec."Line Type"::"Assembly Output Detail":
                StyleGlobal := 'AttentionAccent';

            //### Montagezugang: blau
            Rec."Line Type"::"Assembly Output":
                StyleGlobal := 'StrongAccent';

            //### Produktion: Blau
            Rec."Line Type"::"Production Output":
                StyleGlobal := 'StrongAccent';
            Rec."Line Type"::"Production Output Detail":
                StyleGlobal := 'AttentionAccent';

            //### Avis: Blau
            Rec."Line Type"::"Advice Order":
                StyleGlobal := 'StrongAccent';
            Rec."Line Type"::"Advice Order Detail":
                StyleGlobal := 'AttentionAccent';

            //### ausgehende Umlagerung: rot
            Rec."Line Type"::"Transfer Shipment":
                StyleGlobal := 'Unfavorable';
            Rec."Line Type"::"Transfer Shipment Detail":
                StyleGlobal := 'Attention';

            //### eingehende Umlagerung: blau
            Rec."Line Type"::"Transfer Receipt":
                StyleGlobal := 'StrongAccent';
            Rec."Line Type"::"Transfer Receipt Detail":
                StyleGlobal := 'AttentionAccent';

            //### Montageverbrauch (reserviert + nicht reserviert): rot
            Rec."Line Type"::"Assembly Cons.":
                StyleGlobal := 'Unfavorable';
            Rec."Line Type"::"Assembly Cons. Detail":
                StyleGlobal := 'Attention';

            //### Produktion: Rot
            Rec."Line Type"::"Production Consumption":
                StyleGlobal := 'Attention';
            Rec."Line Type"::"Production Consumption Detail":
                StyleGlobal := 'Attention';

            //### theor. Bestand:
            Rec."Line Type"::TheoreticalInv:
                StyleGlobal := 'Ambiguous';


        end;

        //### ...BEDAV SCH ASH 151124
    end;

    /// <summary>
    /// Set Hide.
    /// </summary>
    procedure SetHide()
    begin
        HideValueGlobal := not (Rec."Line Type" in [Rec."Line Type"::Inventory]);
    end;

    /// <summary>
    /// Set Item Filter.
    /// </summary>
    /// <param name="FilterValue">Code[20].</param>
    procedure SetItemFilter(FilterValue: Code[20])
    begin
        //SCH AxS 04.11.15
        ItemNoFilterGlobal := FilterValue;
        FilterSetGlobal := true;
    end;

    /// <summary>
    /// Set Colour Filter.
    /// </summary>
    /// <param name="FilterValue">Code[35].</param>
    procedure SetLocationFIlter(FilterValue: Code[10])
    begin
        //SCH AxS 04.11.15
        LocationFilterGlobal := FilterValue;
        FilterSetGlobal := true;
    end;

    /// <summary>
    /// Set Colour Filter.
    /// </summary>
    /// <param name="FilterValue">Code[35].</param>
    procedure SetColourFilter(FilterValue: Code[35])
    begin
        //SCH AxS 04.11.15
        ColourFilterGlobal := FilterValue;
        FilterSetGlobal := true;
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('#32289 Pending removal - Parameter LocationFilter length 1024->Inf. ', '24.2')]
    local procedure OnBeforeSetLocationFilter(var LocationFilter: Text[1024]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetLocationFilter2(var LocationFilter: Text; var IsHandled: Boolean)
    begin
    end;
}
