/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079204 "BET FN Sales Quote Ext" extends "Sales Quote"
{
    layout
    {
        addafter("No.")
        {
            field("BET FN Order Type Variable"; Rec."BET FN Order Type Variable")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Order Type (variable).';
            }
        }

        modify("Sell-to Customer Name")
        {
            trigger OnAssistEdit()
            var
                CustomerSearch_LP: Page "BET FN Customer Search";
            begin
                CustomerSearch_LP.LookupMode(true);
                if CustomerSearch_LP.RunModal() = Action::LookupOK then
                    Rec.Validate("Sell-to Customer No.", CustomerSearch_LP.GetSelectedCustomerNo());
                CurrPage.Update(true);
            end;
        }

        addafter("No. of Archived Versions")
        {
            field("BET FN Order Season"; Rec."BET FN Order Season")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Order Season.';
            }
        }

        addafter("Work Description")
        {
            group("BET FN Fast Entry")
            {
                Caption = 'Fast Entry';
                field("BET FN FastEntry"; ItemNo2_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Enter an Item No. or an Item No. 2 to open the input matrix.';
                    Caption = 'Input Matrix (Item No./No. 2)';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Item_LT: Record Item;
                    begin
                        if Page.RunModal(0, Item_LT) = Action::LookupOK then
                            FastEntry(Item_LT."No. 2", Item_LT."No.");
                    end;

                    trigger OnValidate()
                    begin
                        FastEntry(ItemNo2_G, '');
                    end;

                }
            }
        }

        addafter("Payment Terms Code")
        {
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Terms Description.';
            }
        }

        addafter("Tax Area Code")
        {
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Method Description.';
            }
        }

        addafter(Control49)
        {
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Shipment Method Description.';
            }
        }

        addafter("Foreign Trade")
        {
            group("BET FN EDI")
            {
                Caption = 'EDI';
                field("BET FN PRICAT Catalog"; Rec."BET FN PRICAT Catalog")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if this sales quote is used as an PRICAT Catalog.';
                }
            }
        }

        addfirst(factboxes)
        {
            part("BET FN Item Picture Part"; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = SalesLines;
                SubPageLink = "No." = field("No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Provider = SalesLines;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("No."),
                              "Colour Code" = field("BET FN Colour");
            }
        }
    }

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
                        Customer_LT: Record Customer;
                        CreateQuoteAsPRICATCatalog_LR: Report "BET FN Crt Qte As PRICAT Ctlg";
                    begin
                        CreateQuoteAsPRICATCatalog_LR.SetSalesHeader(Rec);
                        Customer_LT.SetRange("No.", Rec."Sell-to Customer No.");
                        CreateQuoteAsPRICATCatalog_LR.SetTableView(Customer_LT);
                        CreateQuoteAsPRICATCatalog_LR.Run();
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
                        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
                        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
                    begin
                        EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Sales Header", Rec."Document Type".AsInteger(), Rec."No.",
                                        EDIExportHandler_LT."EDI Document Type"::"OUT PRICAT", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, true, 0);
                    end;
                }
                action("BET FN Item Proposal For PRICAT")
                {
                    ApplicationArea = All;
                    Caption = 'Item Proposal for PRICAT';
                    ToolTip = 'Item Proposal for PRICAT';
                    Image = CreateForm;

                    trigger OnAction()
                    var
                        ItemProporsalPRICAT_LR: Report "BET FN Item Proposal PRICAT";
                    begin
                        ItemProporsalPRICAT_LR.SetOfferForItemProposalPRICAT(Rec);
                        ItemProporsalPRICAT_LR.RunModal();
                    end;
                }
            }
        }
    }
    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        UseAssignedColours: Boolean;
        ItemNo2_G: Code[20];

    local procedure FastEntry(ItemNo2: Code[20]; ItemNo: Code[20])
    var
        BETFNSalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
    begin
        Rec.Modify(true);
        BETFNSalesHeaderFunctions.InsertSalesLineFromItemNo2_FN(ItemNo2, Rec, true, ItemNo);
        Clear(ItemNo2_G);
        CurrPage.Update(false);
    end;
}
