/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407763 "BET FN EDI Unmapped Info"
{
    Caption = 'EDI Unmapped Information';
    Editable = false;
    PageType = ListPart;
    SourceTable = "BET FN GLN Participants";
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN EDI Brand Conversion" = r,
                      tabledata "BET FN EDI Colour Conversion" = r,
                      tabledata "BET FN EDI Item Category Con" = r,
#pragma warning disable AL0432
                      tabledata "BET FN EDI Item Category Conv" = r,
#pragma warning restore AL0432
                      tabledata "BET FN EDI Season Conversion" = r,
                      tabledata "BET FN EDI Size Conversion" = r;

    layout
    {
        area(Content)
        {
            group("Ungemappte Informationen")
            {
                field("Unmapped Item Category"; UnmappedItemCategory_G)
                {
                    ToolTip = 'Specifies the number of Unmapped Item Categories.';
                    Caption = 'Unmapped Item Categories';
#pragma warning disable AL0432                    
                    LookupPageId = "BET FN EDI Item Category Conv";
                    TableRelation = "BET FN EDI Item Category Conv" where("Vendor No. internal" = field("Source No."), "Item Category Code" = const(''));
#pragma warning restore AL0432
                    Visible = not this.EDIFieldsVisibility;
                }
                field("Unmapped Item Category 2"; UnmappedItemCategory_G)
                {
                    ToolTip = 'Specifies the number of Unmapped Item Categories.';
                    Caption = 'Unmapped Item Categories';
                    LookupPageId = "BET FN EDI Item Category Con";
                    TableRelation = "BET FN EDI Item Category Con" where("Vendor No. internal" = field("Source No."),
                                                                          "Item Category Code" = const(''));
                    Visible = this.EDIFieldsVisibility;
                }
                field("Unmapped Sizes"; UnmappedSizes_G)
                {
                    ToolTip = 'Specifies the number of Unmapped Sizes.';
                    Caption = 'Unmapped Sizes';
                    LookupPageId = "BET FN EDI Size Conversion";
                    TableRelation = "BET FN EDI Size Conversion" where("Vendor No. internal" = field("Source No."),
                                                                 "Size (internal)" = const(''));
                }
                field("Unmapped Seasons"; UnmappedSeasons_G)
                {
                    ToolTip = 'Specifies the number of Unmapped Seasons.';
                    Caption = 'Unmapped Seasons';
                    LookupPageId = "BET FN EDI Season Conversion";
                    TableRelation = "BET FN EDI Season Conversion" where("Vendor No. internal" = field("Source No."),
                                                                   "Season (internal)" = const(''));
                }
                field("Unmapped Brands"; UnmappedBrands_G)
                {
                    ToolTip = 'Specifies the number of Unmapped Brands.';
                    Caption = 'Unmapped Brands';
                    LookupPageId = "BET FN EDI Brand Conversion";
                    TableRelation = "BET FN EDI Brand Conversion" where("Vendor No. internal" = field("Source No."),
                                                                  "Brand (internal)" = const(''));
                }
                field("Unmapped Colours"; UnmappedColours_G)
                {
                    ToolTip = 'Specifies the number of Unmapped Colours.';
                    Caption = 'Unmapped Colours';
                    LookupPageId = "BET FN EDI Colour Conversion";
                    TableRelation = "BET FN EDI Colour Conversion" where("Vendor No. internal" = field("Source No."),
                                                                   "Colour (internal)" = const(''));
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        BETFNFeatureKeyManagement: Codeunit "BET FN Feature Key Mig";
    begin
        Clear(UnmappedItemCategory_G);
        Clear(UnmappedSizes_G);
        Clear(UnmappedSeasons_G);
        Clear(UnmappedBrands_G);
        Clear(UnmappedColours_G);
        Clear(UnmappedLabels_G);
        Clear(UnmappedCollars_G);
        Clear(UnmappedCuffs_G);
        Clear(UnmappedDessins_G);
        Clear(UnmappedItemGroups_G);
        Clear(UnmappedSleeveLengths_G);
        Clear(UnmappedMaterials_G);
        Clear(UnmappedForms_G);

        if Rec."SourceType" = Rec."SourceType"::Vendor then
            CalcValues();

        this.EDIFieldsVisibility := false;
        if BETFNFeatureKeyManagement.IsCronusEDIFieldLengthEnabled() then
            this.EDIFieldsVisibility := true;
    end;

    var
        UnmappedBrands_G: Integer;
        UnmappedCollars_G: Integer;
        UnmappedColours_G: Integer;
        UnmappedCuffs_G: Integer;
        UnmappedDessins_G: Integer;
        UnmappedForms_G: Integer;
        UnmappedItemCategory_G: Integer;
        UnmappedItemGroups_G: Integer;
        UnmappedLabels_G: Integer;
        UnmappedMaterials_G: Integer;
        UnmappedSeasons_G: Integer;
        UnmappedSizes_G: Integer;
        UnmappedSleeveLengths_G: Integer;
        EDIFieldsVisibility: Boolean;

    procedure CalcValues()
    var
        EDIBrandConversion_LT: Record "BET FN EDI Brand Conversion";
        EDIColourConversion_LT: Record "BET FN EDI Colour Conversion";
#pragma warning disable AL0432
        EDIItemCategoryConversion: Record "BET FN EDI Item Category Conv";
#pragma warning restore AL0432
        EDIItemCategoryConversion_LT: Record "BET FN EDI Item Category Con";
        EDISeasonConversion_LT: Record "BET FN EDI Season Conversion";
        EDISizeConversion_LT: Record "BET FN EDI Size Conversion";
        BETFNFeatureKeyManagement: Codeunit "BET FN Feature Key Mig";
    begin
        if BETFNFeatureKeyManagement.IsCronusEDIFieldLengthEnabled() then begin
            EDIItemCategoryConversion_LT.Reset();
            EDIItemCategoryConversion_LT.SetRange("Vendor No. internal", Rec."Source No.");
            EDIItemCategoryConversion_LT.SetFilter("Item Category Code", '%1', '');
            if not EDIItemCategoryConversion_LT.IsEmpty() then
                UnmappedItemCategory_G := EDIItemCategoryConversion_LT.Count();
        end else begin
            EDIItemCategoryConversion.Reset();
            EDIItemCategoryConversion.SetRange("Vendor No. internal", Rec."Source No.");
            EDIItemCategoryConversion.SetFilter("Item Category Code", '%1', '');
            if not EDIItemCategoryConversion.IsEmpty() then
                UnmappedItemCategory_G := EDIItemCategoryConversion.Count();
        end;

        EDISizeConversion_LT.Reset();
        EDISizeConversion_LT.SetRange("Vendor No. internal", Rec."Source No.");
        EDISizeConversion_LT.SetFilter("Size (internal)", '%1', '');
        if not EDISizeConversion_LT.IsEmpty() then
            UnmappedSizes_G := EDISizeConversion_LT.Count();

        EDISeasonConversion_LT.Reset();
        EDISeasonConversion_LT.SetRange("Vendor No. internal", Rec."Source No.");
        EDISeasonConversion_LT.SetFilter("Season (internal)", '%1', '');
        if not EDISeasonConversion_LT.IsEmpty() then
            UnmappedSeasons_G := EDISeasonConversion_LT.Count();

        EDIBrandConversion_LT.Reset();
        EDIBrandConversion_LT.SetRange("Vendor No. internal", Rec."Source No.");
        EDIBrandConversion_LT.SetFilter("Brand (internal)", '%1', '');
        if not EDIBrandConversion_LT.IsEmpty() then
            UnmappedBrands_G := EDIBrandConversion_LT.Count();

        EDIColourConversion_LT.Reset();
        EDIColourConversion_LT.SetRange("Vendor No. internal", Rec."Source No.");
        EDIColourConversion_LT.SetFilter("Colour (internal)", '%1', '');
        if not EDIColourConversion_LT.IsEmpty() then
            UnmappedColours_G := EDIColourConversion_LT.Count();
    end;
}