/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407761 "BET FN EDI PRICAT FactBox"
{
    Caption = 'EDI Pricat FactBox';
    Editable = false;
    PageType = CardPart;
    SourceTable = "BET FN IN PRICAT Line";
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN EDI Brand Conversion" = r,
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
            field("Item Category (internal)"; Rec."Item Category (internal)")
            {
            }
            field("Size Run (internal)"; Rec."Size Run (internal)")
            {
            }
            field("Size (internal)"; Rec."Size (internal)")
            {
            }
            field("Colour (internal)"; Rec."Colour (internal)")
            {
            }
            field("Brand (internal)"; Rec."Brand (internal)")
            {
            }
            field("Season (internal)"; Rec."Season (internal)")
            {
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        ClearValue();
        CalcValues();
    end;

    var
        Brand_G: Code[10];
        ItemCategoryCode_G: Code[20];
        Season_G: Code[10];
        Size_G: Code[10];
        SizeRun_G: Code[10];

    procedure ClearValue()
    begin
        Clear(Size_G);
        Clear(SizeRun_G);
        Clear(ItemCategoryCode_G);
        Clear(Season_G);
        Clear(Brand_G);
    end;

    procedure CalcValues()
    var
        EDIBrandConversion_LT: Record "BET FN EDI Brand Conversion";
#pragma warning disable AL0432
        EDIItemCategoryConversion: Record "BET FN EDI Item Category Conv";
#pragma warning restore AL0432
        EDIItemCategoryConversion_LT: Record "BET FN EDI Item Category Con";
        EDISeasonConversion_LT: Record "BET FN EDI Season Conversion";
        EDISizeConversion_LT: Record "BET FN EDI Size Conversion";
        BETFNFeatureKeyManagement: Codeunit "BET FN Feature Key Mig";
    begin
        if EDISizeConversion_LT.Get(Rec."Vendor No.",
                                    Rec."Size 1",
                                    Rec."Size 2",
                                    Rec."Product Group Code Vendor",
                                    Rec."Product Group Code BTE",
                                    Rec."Product Group Code DTB")
        then begin
            Size_G := EDISizeConversion_LT."Size (internal)";
            SizeRun_G := EDISizeConversion_LT."Size Run (internal)";
        end;

        if BETFNFeatureKeyManagement.IsCronusEDIFieldLengthEnabled() then
#pragma warning disable PC0013
            if EDIItemCategoryConversion_LT.Get(Rec."Vendor No.",
                                                        Rec."Product Group Code Vendor",
                                            Rec."Product Group Code BTE",
                                            Rec."Product Group Code DTB") then
                ItemCategoryCode_G := EDIItemCategoryConversion_LT."Item Category Code"
            else
                if EDIItemCategoryConversion.Get(Rec."Vendor No.",
                                                            Rec."Product Group Code Vendor",
                                                            Rec."Product Group Code BTE",
                                                            Rec."Product Group Code DTB") then
#pragma warning restore PC0013
                    ItemCategoryCode_G := EDIItemCategoryConversion."Item Category Code";

        if EDISeasonConversion_LT.Get(Rec."Vendor No.",
                                      Rec.Season)
        then
            Season_G := EDISeasonConversion_LT."Season (internal)";

        if EDIBrandConversion_LT.Get(Rec."Vendor No.",
                                     Rec."Brand/Division")
        then
            Brand_G := EDIBrandConversion_LT."Brand (internal)";
    end;
}