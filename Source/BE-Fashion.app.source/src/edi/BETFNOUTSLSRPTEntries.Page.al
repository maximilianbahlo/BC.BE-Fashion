/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407766 "BET FN OUT SLSRPT Entries"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'OUT SLSRPT Entries';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN EDI Export Entry";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("OUT Document No."; "OUT Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT Document No.';
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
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
                field(EAN; EAN)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN.';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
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
                field("Retail Consigment Type"; "Retail Consigment Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Retail Consigment Type.';
                }
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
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
                field("EDI Export Document Created"; "EDI Export Document Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if EDI Export Document is Created.';
                }
                field("EDI Export Document No."; "EDI Export Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Export Document No.';
                }
                field("OUT Document Created"; "OUT Document Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if OUT-Document is Created.';
                }
                field("OUT Document Creation Date"; "OUT Document Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT-Document Creation Date.';
                }
                field("OUT Document Exported"; "OUT Document Exported")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if OUT-Document is Exported.';
                }
                field("Create Purch. Diff. Order"; "Create Purch. Diff. Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a Purchase Order for differences should be created.';
                }
                field("Purch. Diff. Order Created"; "Purch. Diff. Order Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a purchase order has been created for the differences.';
                }
                field(Invoiced; Invoiced)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if entry is invoiced.';
                }
                field("Entry No."; "Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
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
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Erstelle EK-Reklamationen für Kunderückgaben")
            {
                ApplicationArea = All;
                Caption = 'Erstelle EK-Reklamationen für Kunderückgaben';
                Tooltip = 'Erstelle EK-Reklamationen für Kunderückgaben';
                Image = CreateCreditMemo;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    EDIExportEntry_LT: Record "BET FN EDI Export Entry";
                    ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
                begin
                    // Erstellt/Bucht für die Konsignationsware die EK-Reklamationen + EK-Bestellungen
                    EDIExportEntry_LT.Reset();
                    CurrPage.SetSelectionFilter(EDIExportEntry_LT);

                    Clear(ConsignmentMgt_LC);
                    ConsignmentMgt_LC.CreateAndPostShipReceivePurchHeader(EDIExportEntry_LT,
                                                                        '',                             // EntryNoFilter
                                                                        '',                             // VendorNoFilter
                                                                        '',                             // LocationCodeFilter
                                                                        '');                            // PostingDateFilter
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        FilterGroup(2);
        SetRange("EDI Export Entry Type", "EDI Export Entry Type"::"OUT SLSRPT");
        FilterGroup(0);
    end;
}

