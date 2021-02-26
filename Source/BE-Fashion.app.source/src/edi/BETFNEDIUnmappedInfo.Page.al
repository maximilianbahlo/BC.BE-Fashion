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

    layout
    {
        area(content)
        {
            group("Ungemappte Informationen")
            {
                field("Unmapped Item Category"; UnmappedItemCategory_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Unmapped Item Categories.';
                    Caption = 'Unmapped Item Categories';
                    LookupPageID = "BET FN EDI Item Category Conv";
                    TableRelation = "BET FN EDI Item Category Conv" WHERE("Vendor No. internal" = FIELD("Source No."),
                                                                          "Item Category Code" = CONST(''));
                }
                field("Unmapped Sizes"; UnmappedSizes_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Unmapped Sizes.';
                    Caption = 'Unmapped Sizes';
                    LookupPageID = "BET FN EDI Size Conversion";
                    TableRelation = "BET FN EDI Size Conversion" WHERE("Vendor No. internal" = FIELD("Source No."),
                                                                 "Size (internal)" = CONST(''));
                }
                field("Unmapped Seasons"; UnmappedSeasons_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Unmapped Seasons.';
                    Caption = 'Unmapped Seasons';
                    LookupPageID = "BET FN EDI Season Conversion";
                    TableRelation = "BET FN EDI Season Conversion" WHERE("Vendor No. internal" = FIELD("Source No."),
                                                                   "Season (internal)" = CONST(''));
                }
                field("Unmapped Brands"; UnmappedBrands_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Unmapped Brands.';
                    Caption = 'Unmapped Brands';
                    LookupPageID = "BET FN EDI Brand Conversion";
                    TableRelation = "BET FN EDI Brand Conversion" WHERE("Vendor No. internal" = FIELD("Source No."),
                                                                  "Brand (internal)" = CONST(''));
                }
                field("Unmapped Colours"; UnmappedColours_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Unmapped Colours.';
                    Caption = 'Unmapped Colours';
                    LookupPageID = "BET FN EDI Colour Conversion";
                    TableRelation = "BET FN EDI Colour Conversion" WHERE("Vendor No. internal" = FIELD("Source No."),
                                                                   "Colour (internal)" = CONST(''));
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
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

        if Rec."Source Type" = Rec."Source Type"::Vendor then
            CalcValues();
    end;

    var
        UnmappedItemCategory_G: Integer;
        UnmappedSizes_G: Integer;
        UnmappedSeasons_G: Integer;
        UnmappedBrands_G: Integer;
        UnmappedColours_G: Integer;
        UnmappedLabels_G: Integer;
        UnmappedCollars_G: Integer;
        UnmappedCuffs_G: Integer;
        UnmappedDessins_G: Integer;
        UnmappedItemGroups_G: Integer;
        UnmappedSleeveLengths_G: Integer;
        UnmappedMaterials_G: Integer;
        UnmappedForms_G: Integer;

    [Scope('OnPrem')]
    procedure CalcValues()
    var
        EDIItemCategoryConversion_LT: Record "BET FN EDI Item Category Conv";
        EDISizeConversion_LT: Record "BET FN EDI Size Conversion";
        EDISeasonConversion_LT: Record "BET FN EDI Season Conversion";
        EDIBrandConversion_LT: Record "BET FN EDI Brand Conversion";
        EDIColourConversion_LT: Record "BET FN EDI Colour Conversion";
    begin

        EDIItemCategoryConversion_LT.Reset();
        EDIItemCategoryConversion_LT.SetRange("Vendor No. internal", Rec."Source No.");
        EDIItemCategoryConversion_LT.SetFilter("Item Category Code", '%1', '');
        if not EDIItemCategoryConversion_LT.IsEmpty() then
            UnmappedItemCategory_G := EDIItemCategoryConversion_LT.Count();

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

