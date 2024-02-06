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
        area(Content)
        {
            repeater(Group)
            {
                field("OUT Document No."; Rec."OUT Document No.")
                {
                    ToolTip = 'Specifies the OUT Document No.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Transfer-from Code"; Rec."Transfer-from Code")
                {
                    ToolTip = 'Specifies the Transfer-from Code.';
                }
                field("Transfer-to Code"; Rec."Transfer-to Code")
                {
                    ToolTip = 'Specifies the Transfer-to Code.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the Posting Date.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29271 Pending removal - field will be replaced with field Vendor Item No 50';
                    ObsoleteTag = '23.1';
                }
                field("Vendor Item No. 50"; Rec."Vendor Item No. 50")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field(EAN; Rec.EAN)
                {
                    ToolTip = 'Specifies the EAN.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Item Variant Code.';
                }
                field("Retail Consigment Type"; Rec."Retail Consigment Type")
                {
                    ToolTip = 'Specifies the Retail Consignment Type.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                }
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ToolTip = 'Specifies the EDI Partner Code.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ToolTip = 'Specifies the Source Type.';
                }
                field(Division; Rec.Division)
                {
                    ToolTip = 'Specifies the Division.';
                    Visible = DivisionVisible;
                }
                field("Main Waregroup"; Rec."Main Waregroup")
                {
                    ToolTip = 'Specifies the Main Waregroup.';
                    Visible = MainWaregroupVisible;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                }
                field("EDI Export Document Created"; Rec."EDI Export Document Created")
                {
                    ToolTip = 'Specifies the EDI Export Document Created.';
                }
                field("EDI Export Document No."; Rec."EDI Export Document No.")
                {
                    ToolTip = 'Specifies the EDI Export Document No.';
                }
                field("OUT Document Created"; Rec."OUT Document Created")
                {
                    ToolTip = 'Specifies if OUT-Document is created.';
                }
                field("OUT Document Creation Date"; Rec."OUT Document Creation Date")
                {
                    ToolTip = 'Specifies the OUT-Document Creation Date.';
                }
                field("OUT Document Exported"; Rec."OUT Document Exported")
                {
                    ToolTip = 'Specifies if OUT-Document is exported.';
                }
                field("OUT INVRPT Type"; Rec."OUT INVRPT Type")
                {
                    ToolTip = 'Specifies the OUT INVRPT Type.';
                }
                field("OUT INVRPT Document Type"; Rec."OUT INVRPT Document Type")
                {
                    ToolTip = 'Specifies the OUT INVRPT Document Type.';
                }
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the Entry No.';
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                    ToolTip = 'Specifies the Item Ledger Entry No.';
                }
                field("Value Entry No."; Rec."Value Entry No.")
                {
                    ToolTip = 'Specifies the Value Entry No.';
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