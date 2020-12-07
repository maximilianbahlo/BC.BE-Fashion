/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407767 "BET FN OUT SLSRPT Entry List"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'OUT SLSRPT Entry List';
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
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("OUT Document No."; "OUT Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "OUT Document No.".';
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                }
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Realized Gross Sales Amount"; "Realized Gross Sales Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Realized Gross Sales Amount.';
                    BlankZero = true;
                }
                field("Realized Gross Sales Price"; "Realized Gross Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Realized Gross Sales Price.';
                    BlankZero = true;
                }
                field("Exp. Direct Unit Cost"; "Exp. Direct Unit Cost")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Exp. Direct Unit Cost.';
                    BlankZero = true;
                }
                field("Cost Amount (Expected)"; "Cost Amount (Expected)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cost Amount (Expected).';
                    BlankZero = true;
                }
                field("Real. Direct Unit Cost"; "Real. Direct Unit Cost")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Real. Direct Unit Cost.';
                    BlankZero = true;
                }
                field("Cost Amount (Actual)"; "Cost Amount (Actual)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cost Amount (Actual).';
                    BlankZero = true;
                }
                field("Entry No."; "Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Item Ledger Entry No."; "Item Ledger Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Ledger Entry No.';
                }
                field("Value Entry No."; "Value Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value Entry No.';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Retail Consigment Type"; "Retail Consigment Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Retail Consigment Type.';
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                }
                field("EDI Partner Code"; "EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                }
                field("Source Type"; "Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                }
                field(Division; Division)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division.';
                }
                field("Main Waregroup"; "Main Waregroup")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Waregroup.';
                }
                field("Item Category Code"; "Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
                field("OUT Document Created"; "OUT Document Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if OUT-Document is created.';
                }
                field("OUT Document Creation Date"; "OUT Document Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT-Document Creation Date.';
                }
                field("OUT Document Exported"; "OUT Document Exported")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if OUT-Document is exported.';
                }
                field("Create Purch. Diff. Order"; "Create Purch. Diff. Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a purchase order should be created for the differences.';
                }
                field("Purch. Diff. Order Created"; "Purch. Diff. Order Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a purchase order has been created for the differences.';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        FilterGroup(2);
        SetRange("EDI Export Entry Type", "EDI Export Entry Type"::"OUT SLSRPT");
        FilterGroup(0);
    end;

    [Scope('OnPrem')]
    procedure SetTempRecord(var OUTSLSRPTEntry_PT: Record "BET FN EDI Export Entry")
    begin
        Copy(OUTSLSRPTEntry_PT, true);
        if FindFirst() then;
    end;

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
    procedure GetFocusTempRec(var OUTSLSRPTEntry_PT: Record "BET FN EDI Export Entry")
    begin
        OUTSLSRPTEntry_PT.Reset();
        OUTSLSRPTEntry_PT.Copy(Rec, true);
        CurrPage.SetSelectionFilter(OUTSLSRPTEntry_PT);
    end;
}

