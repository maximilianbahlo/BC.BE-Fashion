pageextension 5079307 "BET FN Sales Quote" extends "Sales Quote"
{
    actions
    {
        addlast(navigation)
        {
            group("BET FN EDI2")
            {
                Caption = 'EDI';
                action("BET FN OUT PRICAT")
                {
                    ApplicationArea = All;
                    Caption = 'OUT PRICAT';
                    ToolTip = 'OUT PRICAT';
                    Image = ViewDocumentLine;
                    RunObject = page "BET FN EDI Export Handler List";
                    RunPageLink = "Source Type" = const(36),
                                  "Source No." = field("No."),
#pragma warning disable AL0603
                                  "Source Subtype" = field("Document Type");
#pragma warning restore AL0603
                    RunPageView = sorting("Entry No.");
                }
            }
        }

        moveafter("BET FN OUT PRICAT"; DocAttach)

        addafter("F&unctions")
        {
            group("BET FN PRICAT")
            {
                Caption = 'EDI';
                action("BET FN Create PRICAT Catalog")
                {
                    ApplicationArea = All;
                    Caption = 'Create PRICAT Catalog';
                    ToolTip = 'Create PRICAT Catalog';
                    Image = CreateDocument;

                    trigger OnAction()
                    var
                        Customer: Record Customer;
                        BETFNCreateQuoteAsPRICATCatalog: Report "BET FN Crt Qte As PRICAT Ctlg";
                    begin
                        BETFNCreateQuoteAsPRICATCatalog.SetSalesHeader(Rec);
                        Customer.SetRange("No.", Rec."Sell-to Customer No.");
                        BETFNCreateQuoteAsPRICATCatalog.SetTableView(Customer);
                        BETFNCreateQuoteAsPRICATCatalog.Run();
                    end;
                }
                action("BET FN Create OUT PRICAT")
                {
                    ApplicationArea = All;
                    Caption = 'Create OUT PRICAT';
                    ToolTip = 'Create OUT PRICAT';
                    Image = NewDocument;

                    trigger OnAction()
                    var
                        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
                        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
                    begin
                        BETFNEDIExportMgt.CreateEdiExportHandlerEntryEx(Database::"Sales Header", Rec."Document Type".AsInteger(), Rec."No.",
                                        BETFNEDIExportHandler."EDI Document Type"::"OUT PRICAT", BETFNEDIExportHandler, BETFNEDIExportHandler.Status::Create, true, Enum::"BET FN EDI OUT Processing Type"::" ");
                    end;
                }
                action("BET FN Item Proposal For PRICAT")
                {
                    ApplicationArea = All;
                    Caption = 'Item Proposal for PRICAT';
                    ToolTip = 'Item Proposal for PRICAT';
                    Image = CreateForm;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37237 Pending - No longer needed';
                    ObsoleteTag = '25.5';

                    trigger OnAction()
                    var
                        BETFNItemProporsalPRICAT: Report "BET FN Item Proposal PRICAT";
                    begin
                        BETFNItemProporsalPRICAT.SetOfferForItemProposalPRICAT(Rec);
                        BETFNItemProporsalPRICAT.RunModal();
                    end;
                }
            }
        }
    }
}