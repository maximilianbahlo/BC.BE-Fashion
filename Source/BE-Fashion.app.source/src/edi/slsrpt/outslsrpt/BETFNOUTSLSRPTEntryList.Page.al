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

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("OUT Document No."; Rec."OUT Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "OUT Document No.".';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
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
                field("Realized Gross Sales Amount"; Rec."Realized Gross Sales Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Realized Gross Sales Amount.';
                    BlankZero = true;
                }
                field("Realized Gross Sales Price"; Rec."Realized Gross Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Realized Gross Sales Price.';
                    BlankZero = true;
                }
                field("Exp. Direct Unit Cost"; Rec."Exp. Direct Unit Cost")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Exp. Direct Unit Cost.';
                    BlankZero = true;
                }
                field("Cost Amount (Expected)"; Rec."Cost Amount (Expected)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cost Amount (Expected).';
                    BlankZero = true;
                }
                field("Real. Direct Unit Cost"; Rec."Real. Direct Unit Cost")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Real. Direct Unit Cost.';
                    BlankZero = true;
                }
                field("Cost Amount (Actual)"; Rec."Cost Amount (Actual)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cost Amount (Actual).';
                    BlankZero = true;
                }
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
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
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Retail Consigment Type"; Rec."Retail Consigment Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Retail Consignment Type.';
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
                field("Create Purch. Diff. Order"; Rec."Create Purch. Diff. Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a purchase order should be created for the differences.';
                }
                field("Purch. Diff. Order Created"; Rec."Purch. Diff. Order Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a purchase order has been created for the differences.';
                }
                field("Purch. Diff. Ord pos. Entry No"; Rec."Purch. Diff. Ord pos. Entry No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the Purchase Difference Order comes from a positive Item Ledger Entry';
                }
                field("Purch. Diff. Ord neg. Entry No"; Rec."Purch. Diff. Ord neg. Entry No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the Purchase Difference Order comes from a negative Item Ledger Entry';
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

        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"BET FN OUT SLSRPT Entry List");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"BET FN OUT SLSRPT Entry List");
    end;

    procedure SetTempRecord(var OUTSLSRPTEntry_PT: Record "BET FN EDI Export Entry")
    begin
        Rec.Copy(OUTSLSRPTEntry_PT, true);
        if Rec.FindFirst() then;
    end;

    procedure CalcEdiExportSlsrptLines(var EDIExportHeader_PT: Record "BET FN EDI Export Header")
    var
        TempOUTSLSRPTEntry_LTT: Record "BET FN EDI Export Entry" temporary;
        OUTSLSRPTMgt_LC: Codeunit "BET FN OUT SLSRPT Mgt";
    begin
        TempOUTSLSRPTEntry_LTT.Reset();

        Clear(OUTSLSRPTMgt_LC);
        TempOUTSLSRPTEntry_LTT.Copy(Rec, true);
        CurrPage.SetSelectionFilter(TempOUTSLSRPTEntry_LTT);
        // !! OUTSLSRPTMgt_LC.CreateEdiExportSlsrptLine(EDIExportHeader_PT,TempOUTSLSRPTEntry_LTT);
    end;

    procedure GetFocusTempRec(var OUTSLSRPTEntry_PT: Record "BET FN EDI Export Entry")
    begin
        OUTSLSRPTEntry_PT.Reset();
        OUTSLSRPTEntry_PT.Copy(Rec, true);
        CurrPage.SetSelectionFilter(OUTSLSRPTEntry_PT);
    end;

    var
        DivisionVisible: Boolean;
        MainWaregroupVisible: Boolean;
}