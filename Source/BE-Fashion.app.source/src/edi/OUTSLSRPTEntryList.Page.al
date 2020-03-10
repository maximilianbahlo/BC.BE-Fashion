page 5407767 "OUT SLSRPT Entry List"
{
    Caption = 'OUT SLSRPT Entry List';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "EDI Export Entry";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Posting Date"; "Posting Date")
                {
                }
                field("OUT Document No."; "OUT Document No.")
                {
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Size; Size)
                {
                }
                field(Colour; Colour)
                {
                }
                field("Realized Gross Sales Amount"; "Realized Gross Sales Amount")
                {
                    BlankZero = true;
                }
                field("Realized Gross Sales Price"; "Realized Gross Sales Price")
                {
                    BlankZero = true;
                }
                field("Exp. Direct Unit Cost"; "Exp. Direct Unit Cost")
                {
                    BlankZero = true;
                }
                field("Cost Amount (Expected)"; "Cost Amount (Expected)")
                {
                    BlankZero = true;
                }
                field("Real. Direct Unit Cost"; "Real. Direct Unit Cost")
                {
                    BlankZero = true;
                }
                field("Cost Amount (Actual)"; "Cost Amount (Actual)")
                {
                    BlankZero = true;
                }
                field("Entry No."; "Entry No.")
                {
                }
                field("Document No."; "Document No.")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Item Ledger Entry No."; "Item Ledger Entry No.")
                {
                }
                field("Value Entry No."; "Value Entry No.")
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Retail Consigment Type"; "Retail Consigment Type")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Variant Code"; "Variant Code")
                {
                }
                field("EDI Partner Code"; "EDI Partner Code")
                {
                }
                field("Source Type"; "Source Type")
                {
                }
                field(Division; Division)
                {
                }
                field("Main Waregroup"; "Main Waregroup")
                {
                }
                field("Item Category Code"; "Item Category Code")
                {
                }
                field("OUT Document Created"; "OUT Document Created")
                {
                }
                field("OUT Document Creation Date"; "OUT Document Creation Date")
                {
                }
                field("OUT Document Exported"; "OUT Document Exported")
                {
                }
                field("Create Purch. Diff. Order"; "Create Purch. Diff. Order")
                {
                }
                field("Purch. Diff. Order Created"; "Purch. Diff. Order Created")
                {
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
    procedure SetTempRecord(var OUTSLSRPTEntry_PT: Record "EDI Export Entry")
    begin
        Copy(OUTSLSRPTEntry_PT, true);
        if FindFirst() then;
    end;

    [Scope('OnPrem')]
    procedure CalcEdiExportSlsrptLines(var EDIExportHeader_PT: Record "EDI Export Header")
    var
        OUTSLSRPTEntry_LTT: Record "EDI Export Entry" temporary;
        OUTSLSRPTMgt_LC: Codeunit "OUT SLSRPT Mgt.";
    begin
        OUTSLSRPTEntry_LTT.Reset();

        Clear(OUTSLSRPTMgt_LC);
        OUTSLSRPTEntry_LTT.Copy(Rec, true);
        CurrPage.SetSelectionFilter(OUTSLSRPTEntry_LTT);
        // !! OUTSLSRPTMgt_LC.CreateEdiExportSlsrptLine(EDIExportHeader_PT,OUTSLSRPTEntry_LTT);
    end;

    [Scope('OnPrem')]
    procedure GetFocusTempRec(var OUTSLSRPTEntry_PT: Record "EDI Export Entry")
    begin
        OUTSLSRPTEntry_PT.Reset();
        OUTSLSRPTEntry_PT.Copy(Rec, true);
        CurrPage.SetSelectionFilter(OUTSLSRPTEntry_PT);
    end;
}

