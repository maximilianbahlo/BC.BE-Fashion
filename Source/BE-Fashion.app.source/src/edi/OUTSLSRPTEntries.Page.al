page 5407766 "OUT SLSRPT Entries"
{
    Caption = 'OUT SLSRPT Entries';
    Editable = false;
    PageType = List;
    SourceTable = "EDI Export Entry";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("OUT Document No."; "OUT Document No.")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Vendor Item No."; "Vendor Item No.")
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
                field(EAN; EAN)
                {
                }
                field(Quantity; Quantity)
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
                field("Item No."; "Item No.")
                {
                }
                field("Variant Code"; "Variant Code")
                {
                }
                field("Retail Consigment Type"; "Retail Consigment Type")
                {
                }
                field("Vendor No."; "Vendor No.")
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
                field("EDI Export Document Created"; "EDI Export Document Created")
                {
                }
                field("EDI Export Document No."; "EDI Export Document No.")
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
                field(Invoiced; Invoiced)
                {
                }
                field("Entry No."; "Entry No.")
                {
                }
                field("Item Ledger Entry No."; "Item Ledger Entry No.")
                {
                }
                field("Value Entry No."; "Value Entry No.")
                {
                }
                field("Document No."; "Document No.")
                {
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
                Caption = 'Erstelle EK-Reklamationen für Kunderückgaben';
                Image = CreateCreditMemo;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    EDIExportEntry_LT: Record "EDI Export Entry";
                    ConsignmentMgt_LC: Codeunit "Consignment Mgt.";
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

