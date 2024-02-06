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
                    ToolTip = 'Specifies the OUT Document No.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the Posting Date.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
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
                field("Realized Gross Sales Amount"; Rec."Realized Gross Sales Amount")
                {
                    ToolTip = 'Specifies the Realized Gross Sales Amount.';
                    BlankZero = true;
                }
                field("Realized Gross Sales Price"; Rec."Realized Gross Sales Price")
                {
                    ToolTip = 'Specifies the Realized Gross Sales Price.';
                    BlankZero = true;
                }
                field("Exp. Direct Unit Cost"; Rec."Exp. Direct Unit Cost")
                {
                    ToolTip = 'Specifies the Exp. Direct Unit Cost.';
                    BlankZero = true;
                }
                field("Cost Amount (Expected)"; Rec."Cost Amount (Expected)")
                {
                    ToolTip = 'Specifies the Cost Amount (Expected).';
                    BlankZero = true;
                }
                field("Real. Direct Unit Cost"; Rec."Real. Direct Unit Cost")
                {
                    ToolTip = 'Specifies the Real. Direct Unit Cost.';
                    BlankZero = true;
                }
                field("Cost Amount (Actual)"; Rec."Cost Amount (Actual)")
                {
                    ToolTip = 'Specifies the Cost Amount (Actual).';
                    BlankZero = true;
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
                    ToolTip = 'Specifies if EDI Export Document is Created.';
                }
                field("EDI Export Document No."; Rec."EDI Export Document No.")
                {
                    ToolTip = 'Specifies the EDI Export Document No.';
                }
                field("OUT Document Created"; Rec."OUT Document Created")
                {
                    ToolTip = 'Specifies if OUT-Document is Created.';
                }
                field("OUT Document Creation Date"; Rec."OUT Document Creation Date")
                {
                    ToolTip = 'Specifies the OUT-Document Creation Date.';
                }
                field("OUT Document Exported"; Rec."OUT Document Exported")
                {
                    ToolTip = 'Specifies if OUT-Document is Exported.';
                }
                field("Create Purch. Diff. Order"; Rec."Create Purch. Diff. Order")
                {
                    ToolTip = 'Specifies if a Purchase Order for differences should be created.';
                }
                field("Purch. Diff. Order Created"; Rec."Purch. Diff. Order Created")
                {
                    ToolTip = 'Specifies if a purchase order has been created for the differences.';
                }
                field(Invoiced; Rec.Invoiced)
                {
                    ToolTip = 'Specifies if entry is invoiced.';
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
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                }
                field("Purch. Diff. Ord pos. Entry No"; Rec."Purch. Diff. Ord pos. Entry No")
                {
                    ToolTip = 'Specifies if the Purchase Difference Order comes from a positive Item Ledger Entry';
                }
                field("Purch. Diff. Ord neg. Entry No"; Rec."Purch. Diff. Ord neg. Entry No")
                {
                    ToolTip = 'Specifies if the Purchase Difference Order comes from a negative Item Ledger Entry';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Erstelle EK-Reklamationen für Kunderückgaben")
            {
                Caption = 'Create Purch. Return Orders for Customer Returns';
                ToolTip = 'Create Purch. Return Orders for Customer Returns';
                Image = CreateCreditMemo;
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#22602 Pending removal - action will be replaced by new action Process IN SLSRPT (Selection)';
                ObsoleteTag = '21.3';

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
#pragma warning disable AL0432
                actionref("Erstelle EK-Reklamationen für Kunderückgaben_Promoted"; "Erstelle EK-Reklamationen für Kunderückgaben")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22602 Pending removal - action will be replaced by new action Process IN SLSRPT (Selection)';
                    ObsoleteTag = '21.3';
                }
#pragma warning restore AL0432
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