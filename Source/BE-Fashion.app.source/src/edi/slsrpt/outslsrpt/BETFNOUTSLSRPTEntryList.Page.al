/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407767 "BET FN OUT SLSRPT Entry List"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'OUT SLSRPT Entries';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN EDI Export Entry";
    SourceTableTemporary = true;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Posting Date"; Rec."Posting Date")
                {
                }
                field("OUT Document No."; Rec."OUT Document No.")
                {
                    ToolTip = 'Specifies the "OUT Document No.".';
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
                field("Vendor No."; Rec."Vendor No.")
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
                field("Realized Gross Sales Amount"; Rec."Realized Gross Sales Amount")
                {
                    BlankZero = true;
                }
                field("Realized Gross Sales Price"; Rec."Realized Gross Sales Price")
                {
                    BlankZero = true;
                }
                field("Exp. Direct Unit Cost"; Rec."Exp. Direct Unit Cost")
                {
                    BlankZero = true;
                }
                field("Cost Amount (Expected)"; Rec."Cost Amount (Expected)")
                {
                    BlankZero = true;
                }
                field("Real. Direct Unit Cost"; Rec."Real. Direct Unit Cost")
                {
                    BlankZero = true;
                }
                field("Cost Amount (Actual)"; Rec."Cost Amount (Actual)")
                {
                    BlankZero = true;
                }
                field("Entry No."; Rec."Entry No.")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                }
                field("Value Entry No."; Rec."Value Entry No.")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Retail Consigment Type"; Rec."Retail Consigment Type")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Variant Code"; Rec."Variant Code")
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
                field("OUT Document Created"; Rec."OUT Document Created")
                {
                }
                field("OUT Document Creation Date"; Rec."OUT Document Creation Date")
                {
                }
                field("OUT Document Exported"; Rec."OUT Document Exported")
                {
                }
                field("Create Purch. Diff. Order"; Rec."Create Purch. Diff. Order")
                {
                    ToolTip = 'Specifies if a purchase order should be created for the differences.';
                }
                field("Purch. Diff. Order Created"; Rec."Purch. Diff. Order Created")
                {
                }
                field("Purch. Diff. Ord pos. Entry No"; Rec."Purch. Diff. Ord pos. Entry No")
                {
                }
                field("Purch. Diff. Ord neg. Entry No"; Rec."Purch. Diff. Ord neg. Entry No")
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
        Rec.SetRange("EDI Export Entry Type", Rec."EDI Export Entry Type"::"OUT SLSRPT");
        Rec.FilterGroup(0);

        ItemCategoryCodeVisible := BETFNFashionCheckMgt.GetItemCategoryFieldVisibility(Page::"BET FN OUT SLSRPT Entry List");
        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"BET FN OUT SLSRPT Entry List");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"BET FN OUT SLSRPT Entry List");
    end;

    procedure SetTempRecord(var BETFNEDIExportEntry: Record "BET FN EDI Export Entry")
    begin
        Rec.Copy(BETFNEDIExportEntry, true);
        if Rec.FindFirst() then;
    end;

    procedure CalcEdiExportSlsrptLines(var BETFNEDIExportHeader: Record "BET FN EDI Export Header")
    var
        TempBETFNEDIExportEntry: Record "BET FN EDI Export Entry" temporary;
        BETFNOUTSLSRPTMgt: Codeunit "BET FN OUT SLSRPT Mgt";
    begin
        TempBETFNEDIExportEntry.Reset();

        Clear(BETFNOUTSLSRPTMgt);
        TempBETFNEDIExportEntry.Copy(Rec, true);
        CurrPage.SetSelectionFilter(TempBETFNEDIExportEntry);
    end;

    procedure GetFocusTempRec(var BETFNEDIExportEntry: Record "BET FN EDI Export Entry")
    begin
        BETFNEDIExportEntry.Reset();
        BETFNEDIExportEntry.Copy(Rec, true);
        CurrPage.SetSelectionFilter(BETFNEDIExportEntry);
    end;

    var
        DivisionVisible: Boolean;
        MainWaregroupVisible: Boolean;
        ItemCategoryCodeVisible: Boolean;
}