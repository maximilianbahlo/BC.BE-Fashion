/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407772 "BET FN OUT INVRPT Entries"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'OUT INVRPT Entries';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN EDI Export Entry";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("OUT Document No."; Rec."OUT Document No.")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Transfer-from Code"; Rec."Transfer-from Code")
                {
                }
                field("Transfer-to Code"; Rec."Transfer-to Code")
                {
                }
                field("Posting Date"; Rec."Posting Date")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29271 Pending removal - field will be replaced with field Vendor Item No 50';
                    ObsoleteTag = '23.1';
                }
                field("Vendor Item No. 50"; Rec."Vendor Item No. 50")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field(EAN; Rec.EAN)
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                }
                field("Retail Consigment Type"; Rec."Retail Consigment Type")
                {
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                }
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                }
                field("Source Type"; Rec."Source Type")
                {
                }
                field(Division; Rec.Division)
                {
                    Visible = DivisionVisible;
                }
                field("Main Waregroup"; Rec."Main Waregroup")
                {
                    Visible = MainWaregroupVisible;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    Visible = ItemCategoryCodeVisible;
                }
                field("EDI Export Document Created"; Rec."EDI Export Document Created")
                {
                }
                field("EDI Export Document No."; Rec."EDI Export Document No.")
                {
                }
                field("OUT Document Created"; Rec."OUT Document Created")
                {
                }
                field("OUT Document Creation Date"; Rec."OUT Document Creation Date")
                {
                }
                field("OUT Document Exported"; Rec."OUT Document Exported")
                {
                }
                field("OUT INVRPT Type"; Rec."OUT INVRPT Type")
                {
                }
                field("OUT INVRPT Document Type"; Rec."OUT INVRPT Document Type")
                {
                }
                field("Entry No."; Rec."Entry No.")
                {
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                }
                field("Value Entry No."; Rec."Value Entry No.")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
    begin
        Rec.FilterGroup(2);
        Rec.SetRange("EDI Export Entry Type", Rec."EDI Export Entry Type"::"OUT INVRPT");
        Rec.FilterGroup(0);

        ItemCategoryCodeVisible := BETFNFashionCheckMgt.GetItemCategoryFieldVisibility(Page::"BET FN OUT INVRPT Entries");
        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"BET FN OUT INVRPT Entries");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"BET FN OUT INVRPT Entries");
    end;

    var
        DivisionVisible: Boolean;
        MainWaregroupVisible: Boolean;
        ItemCategoryCodeVisible: Boolean;
}