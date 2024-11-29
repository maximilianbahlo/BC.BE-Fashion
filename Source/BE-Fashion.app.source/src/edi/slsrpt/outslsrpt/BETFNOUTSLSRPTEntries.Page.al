/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407766 "BET FN OUT SLSRPT Entries"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'OUT SLSRPT Entries';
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
                }
                field("Posting Date"; Rec."Posting Date")
                {
                }
                field("Location Code"; Rec."Location Code")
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
                }
                field("EDI Export Document Created"; Rec."EDI Export Document Created")
                {
                    ToolTip = 'Specifies if EDI Export Document is Created.';
                }
                field("EDI Export Document No."; Rec."EDI Export Document No.")
                {
                }
                field("OUT Document Created"; Rec."OUT Document Created")
                {
                    ToolTip = 'Specifies if OUT-Document is Created.';
                }
                field("OUT Document Creation Date"; Rec."OUT Document Creation Date")
                {
                }
                field("OUT Document Exported"; Rec."OUT Document Exported")
                {
                    ToolTip = 'Specifies if OUT-Document is Exported.';
                }
                field("Create Purch. Diff. Order"; Rec."Create Purch. Diff. Order")
                {
                }
                field("Purch. Diff. Order Created"; Rec."Purch. Diff. Order Created")
                {
                }
                field(Invoiced; Rec.Invoiced)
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
                field("Document No."; Rec."Document No.")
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
        area(Processing)
        {
            action("Create Purch. Return Orders")
            {
                Caption = 'Create Purch. Return Orders for Customer Returns';
                ToolTip = 'Create Purch. Return Orders for Customer Returns';
                Image = CreateCreditMemo;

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
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';
                actionref("Create Purch. Return Orders_Promoted"; "Create Purch. Return Orders")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
    begin
        Rec.FilterGroup(2);
        Rec.SetRange("EDI Export Entry Type", Rec."EDI Export Entry Type"::"OUT SLSRPT");
        Rec.FilterGroup(0);

        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"BET FN OUT SLSRPT Entries");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"BET FN OUT SLSRPT Entries");
    end;

    var
        DivisionVisible: Boolean;
        MainWaregroupVisible: Boolean;
}