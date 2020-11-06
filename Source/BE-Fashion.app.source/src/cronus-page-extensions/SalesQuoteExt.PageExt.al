/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079204 "Sales Quote Ext" extends "Sales Quote"
{
    layout
    {
        addafter("No.")
        {
            field("Order Type (variable)"; "Order Type (variable)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order Type (variable).';
            }
        }

        modify("Sell-to Customer Name")
        {
            trigger OnAssistEdit()
            var
                CustomerSearch_LP: Page "Customer Search";
            begin
                CustomerSearch_LP.LookupMode(true);
                if CustomerSearch_LP.RunModal() = Action::LookupOK then
                    Validate("Sell-to Customer No.", CustomerSearch_LP.GetSelectedCustomerNo());
                CurrPage.Update(true);
            end;
        }

        addafter("No. of Archived Versions")
        {
            field("Order Season"; "Order Season")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order Season.';
            }
        }

        addafter("Work Description")
        {
            group("Fast Entry")
            {
                Caption = 'Fast Entry';
                field(FastEntry; ItemNo2_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Caption = 'Item No.  (alt. Nr.2)  Fast entry';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Item_LT: Record Item;
                        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
                    begin
                        if Page.RunModal(0, Item_LT) = Action::LookupOK then
                            ItemNo2_G := Item_LT."No. 2";

                        Modify(true);
                        SalesHeaderFunctions_LC.InsertSalesLineFromItemNo2_FN(ItemNo2_G, Rec, true);
                        Clear(ItemNo2_G);
                        CurrPage.Update(false);
                    end;

                    trigger OnValidate()
                    var
                        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
                    begin
                        Modify(true);
                        SalesHeaderFunctions_LC.InsertSalesLineFromItemNo2_FN(ItemNo2_G, Rec, true);
                        Clear(ItemNo2_G);
                        CurrPage.Update(false);
                    end;
                }
            }
        }

        addafter("Payment Terms Code")
        {
            field("Payment Terms Description"; "Payment Terms Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
        }

        addafter("Tax Area Code")
        {
            field("Payment Method Description"; "Payment Method Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
        }

        addafter(Control49)
        {
            field("Shipment Method Description"; "Shipment Method Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
        }

        addafter("Foreign Trade")
        {
            group(Control5079212)
            {
                Caption = 'EDI';
                field("PRICAT Catalog"; "PRICAT Catalog")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if this sales quote is used as an PRICAT Catalog.';
                }
            }
        }

        addfirst(factboxes)
        {
            part(Control5079320; "Item Picture Part")
            {
                ApplicationArea = All;
                Provider = SalesLines;
                SubPageLink = "No." = FIELD("No.");
            }
        }
    }

    actions
    {
        addafter(Action59)
        {
            group(EDI)
            {
                Caption = 'EDI';
                action("OUT PRICAT")
                {
                    ApplicationArea = All;
                    Caption = 'OUT PRICAT';
                    Tooltip = 'OUT PRICAT';
                    Image = New;
                    RunObject = Page "EDI Export Handler List";
                    RunPageLink = "Source Type" = CONST(36),
                                  "Source No." = FIELD("No."),
                                  "Source Subtype" = FIELD("Document Type");
                    RunPageView = SORTING("Entry No.");
                }
            }
        }

        moveafter("OUT PRICAT"; DocAttach)

        addafter("F&unctions")
        {
            group(Action5079305)
            {
                Caption = 'EDI';
                action("Create PRICAT Catalog")
                {
                    ApplicationArea = All;
                    Caption = 'Create PRICAT Catalog';
                    Tooltip = 'Create PRICAT Catalog';
                    Image = CreateDocument;

                    trigger OnAction()
                    var
                        Customer_LT: Record Customer;
                        CreateQuoteAsPRICATCatalog_LR: Report "Create Quote as PRICAT Catalog";
                    begin
                        CreateQuoteAsPRICATCatalog_LR.SetSalesHeader(Rec);
                        Customer_LT.SetRange("No.", "Sell-to Customer No.");
                        CreateQuoteAsPRICATCatalog_LR.SetTableView(Customer_LT);
                        CreateQuoteAsPRICATCatalog_LR.Run();
                    end;
                }
                action("Create OUT PRICAT")
                {
                    ApplicationArea = All;
                    Caption = 'Create OUT PRICAT';
                    Tooltip = 'Create OUT PRICAT';
                    Image = NewDocument;

                    trigger OnAction()
                    var
                        EDIExportHandler_LT: Record "EDI Export Handler";
                        EDIExportMgt_LC: Codeunit "EDI Export Mgt.";
                    begin
                        EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Sales Header", "Document Type".AsInteger(), "No.",
                                        EDIExportHandler_LT."EDI Document Type"::"OUT PRICAT", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, true, 0);
                    end;
                }
                action("Item Proposal for PRICAT")
                {
                    ApplicationArea = All;
                    Caption = 'Item Proposal for PRICAT';
                    Tooltip = 'Item Proposal for PRICAT';
                    Image = CreateForm;

                    trigger OnAction()
                    var
                        ItemProporsalPRICAT_LR: Report "Item Proposal PRICAT";
                    begin
                        ItemProporsalPRICAT_LR.SetOfferForItemProposalPRICAT(Rec);
                        ItemProporsalPRICAT_LR.RunModal();
                    end;
                }
            }
        }
    }

    var
        ItemNo2_G: Code[20];
}
