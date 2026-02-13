page 5594099 "BET FN Change Purch Line Value"
{
    Caption = 'Change Purch Line Value';
    PageType = StandardDialog;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "Purchase Line";
    InsertAllowed = false;
    DeleteAllowed = false;
    Extensible = true;


    layout
    {
        area(Content)
        {
            group(Group)
            {
                Caption = 'Details';
                field(Description; Rec.Description)
                {
                    Visible = VisibleDescription;
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    Visible = VisibleBuyFromVendorNo;
                }
                field("BET FN Size Run"; Rec."BET FN Size Run")
                {
                    Visible = VisibleBETFNSizeRun;
                }
                field("BET FN Colour"; Rec."BET FN Colour")
                {
                    Visible = VisibleBETFNColour;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    Visible = VisibleItemCategoryCode;
                    ToolTip = 'Specifies the item category code for the item.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    Visible = VisibleVendorItemNo;
                    ToolTip = 'Specifies the vendor item number for the item.';
                }
                field("No."; Rec."No.")
                {
                    Visible = VisibleNo;
                }
                field("Posting Group"; Rec."Posting Group")
                {
                    Visible = VisiblePostingGroup;
                    ToolTip = 'Specifies the posting group for the item.';
                    Editable = true;
                }
                field("BET FN Season"; Rec."BET FN Season")
                {
                    Visible = VisibleBETFNSeason;
                }
                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                    Visible = VisibleUnitCostLCY;
                }
                field("BET FN Gross Sales Price LCY"; Rec."BET FN Gross Sales Price LCY")
                {
                    Visible = VisibleBETFNGrossSalesPriceLCY;
                }
                field("BET FN Label Price LCY"; Rec."BET FN Label Price LCY")
                {
                    Visible = VisibleBETFNLabelPriceLCY;
                }
                field("BET FN Vendor Colour Code"; Rec."BET FN Vendor Colour Code")
                {
                    Visible = VisibleBETFNVendorColourCode;
                }
                field("BET FN Vendor Colour Desc"; Rec."BET FN Vendor Colour Desc")
                {
                    Visible = VisibleBETFNVendorColourDesc;
                }
                field("BET FN Division"; Rec."BET FN Division")
                {
                    Visible = VisibleBETFNDivision;
                }
                field("BET FN Main Waregroup"; Rec."BET FN Main Waregroup")
                {
                    Visible = VisibleBETFNMainWaregroup;
                    Editable = true;
                }
                field("BET FN Brand"; Rec."BET FN Brand")
                {
                    Visible = VisibleBETFNBrand;
                }
                field("Gen. Prod. Posting Group"; Rec."Gen. Prod. Posting Group")
                {
                    ToolTip = 'Specifies the general product posting group for the item.';
                    Visible = VisibleGenProdPostingGroup;
                }
                field("BET FN Ident Nos Type Enum"; Rec."BET FN Ident Nos Type Enum")
                {
                    Visible = VisibleBETFNIdentNosTypeEnum;
                }
            }
        }
    }

    var
        VisibleDescription, VisibleBuyFromVendorNo, VisibleBETFNSizeRun, VisibleBETFNColour, VisibleItemCategoryCode, VisibleVendorItemNo, VisibleNo, VisiblePostingGroup,
        VisibleBETFNSeason, VisibleUnitCostLCY, VisibleBETFNGrossSalesPriceLCY, VisibleBETFNLabelPriceLCY, VisibleBETFNVendorColourCode, VisibleBETFNVendorColourDesc,
        VisibleBETFNDivision, VisibleBETFNMainWaregroup, VisibleBETFNBrand, VisibleGenProdPostingGroup, VisibleBETFNIdentNosTypeEnum : Boolean;

    procedure SetVisibility(FieldNo: Integer)
    begin
        case FieldNo of
            Rec.FieldNo(Description):
                VisibleDescription := true;
            Rec.FieldNo("Buy-from Vendor No."):
                VisibleBuyFromVendorNo := true;
            Rec.FieldNo("BET FN Size Run"):
                VisibleBETFNSizeRun := true;
            Rec.FieldNo("BET FN Colour"):
                VisibleBETFNColour := true;
            Rec.FieldNo("Item Category Code"):
                VisibleItemCategoryCode := true;
            Rec.FieldNo("Vendor Item No."):
                VisibleVendorItemNo := true;
            Rec.FieldNo("No."):
                VisibleNo := true;
            Rec.FieldNo("Posting Group"):
                VisiblePostingGroup := true;
            Rec.FieldNo("BET FN Season"):
                VisibleBETFNSeason := true;
            Rec.FieldNo("Unit Cost (LCY)"):
                VisibleUnitCostLCY := true;
            Rec.FieldNo("BET FN Gross Sales Price LCY"):
                VisibleBETFNGrossSalesPriceLCY := true;
            Rec.FieldNo("BET FN Label Price LCY"):
                VisibleBETFNLabelPriceLCY := true;
            Rec.FieldNo("BET FN Vendor Colour Code"):
                VisibleBETFNVendorColourCode := true;
            Rec.FieldNo("BET FN Vendor Colour Desc"):
                VisibleBETFNVendorColourDesc := true;
            Rec.FieldNo("BET FN Division"):
                VisibleBETFNDivision := true;
            Rec.FieldNo("BET FN Main Waregroup"):
                VisibleBETFNMainWaregroup := true;
            Rec.FieldNo("BET FN Brand"):
                VisibleBETFNBrand := true;
            Rec.FieldNo("Gen. Prod. Posting Group"):
                VisibleGenProdPostingGroup := true;
            Rec.FieldNo("BET FN Ident Nos Type Enum"):
                VisibleBETFNIdentNosTypeEnum := true;
        end;
    end;
}