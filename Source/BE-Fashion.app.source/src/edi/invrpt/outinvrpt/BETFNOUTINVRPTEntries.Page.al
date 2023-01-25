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

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("OUT Document No."; Rec."OUT Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT Document No.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Transfer-from Code"; Rec."Transfer-from Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-from Code.';
                }
                field("Transfer-to Code"; Rec."Transfer-to Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-to Code.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field(EAN; Rec.EAN)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                }
                field("Retail Consigment Type"; Rec."Retail Consigment Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Retail Consignment Type.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                }
                field(Division; Rec.Division)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division.';
                    Visible = DivisionVisible;
                }
                field("Main Waregroup"; Rec."Main Waregroup")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Waregroup.';
                    Visible = MainWaregroupVisible;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
                field("EDI Export Document Created"; Rec."EDI Export Document Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Export Document Created.';
                }
                field("EDI Export Document No."; Rec."EDI Export Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Export Document No.';
                }
                field("OUT Document Created"; Rec."OUT Document Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if OUT-Document is created.';
                }
                field("OUT Document Creation Date"; Rec."OUT Document Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT-Document Creation Date.';
                }
                field("OUT Document Exported"; Rec."OUT Document Exported")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if OUT-Document is exported.';
                }
                field("OUT INVRPT Type"; Rec."OUT INVRPT Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT INVRPT Type.';
                }
                field("OUT INVRPT Document Type"; Rec."OUT INVRPT Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT INVRPT Document Type.';
                }
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Ledger Entry No.';
                }
                field("Value Entry No."; Rec."Value Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value Entry No.';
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

        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"BET FN OUT INVRPT Entries");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"BET FN OUT INVRPT Entries");
    end;

    var
        DivisionVisible: Boolean;
        MainWaregroupVisible: Boolean;
}