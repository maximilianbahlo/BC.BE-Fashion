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

    layout
    {
        area(content)
        {
            field("Item Category (internal)"; Rec."Item Category (internal)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item Category (internal).';
            }
            field("Size Run (internal)"; Rec."Size Run (internal)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run (internal).';
            }
            field("Size (internal)"; Rec."Size (internal)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size (internal).';
            }
            field("Colour (internal)"; Rec."Colour (internal)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour (internal).';
            }
            field("Brand (internal)"; Rec."Brand (internal)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Brand (internal).';
            }
            field("Season (internal)"; Rec."Season (internal)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Season (internal).';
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
        Size_G: Code[10];
        SizeRun_G: Code[10];
        ItemCategoryCode_G: Code[10];
        Season_G: Code[10];
        Brand_G: Code[10];

    [Scope('OnPrem')]
    procedure ClearValue()
    begin
        Clear(Size_G);
        Clear(SizeRun_G);
        Clear(ItemCategoryCode_G);
        Clear(Season_G);
        Clear(Brand_G);
    end;

    [Scope('OnPrem')]
    procedure CalcValues()
    var
        EDISizeConversion_LT: Record "BET FN EDI Size Conversion";
        EDIItemCategoryConversion_LT: Record "BET FN EDI Item Category Conv";
        EDISeasonConversion_LT: Record "BET FN EDI Season Conversion";
        EDIBrandConversion_LT: Record "BET FN EDI Brand Conversion";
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

        if EDIItemCategoryConversion_LT.Get(Rec."Vendor No.",
                                            Rec."Product Group Code Vendor",
                                            Rec."Product Group Code BTE",
                                            Rec."Product Group Code DTB")
        then begin
            ItemCategoryCode_G := EDIItemCategoryConversion_LT."Item Category Code";
        end;

        if EDISeasonConversion_LT.Get(Rec."Vendor No.",
                                      Rec.Season)
        then
            Season_G := EDISeasonConversion_LT."Season (internal)";

        if EDIBrandConversion_LT.Get(Rec."Vendor No.",
                                     Rec."Brand/Division")
        then begin
            Brand_G := EDIBrandConversion_LT."Brand (internal)";
        end;
    end;
}

