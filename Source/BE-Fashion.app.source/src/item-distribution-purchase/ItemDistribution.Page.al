page 5079310 "Item Distribution"
{
    // BEDAV YB 29.11.2016 Sollmengen erstellen (Ticket 750)
    // BEDAV DAN #786 23.12.16 Aufruf Verteilerposten

    Caption = 'Item Distribution';
    DataCaptionFields = "Allocation Type", "No.";
    PageType = Document;
    SourceTable = "Distribution Header Purchase";

    layout
    {
        area(content)
        {
            group(Kopf)
            {
                Caption = 'General';
                group(Control5079222)
                {
                    ShowCaption = false;
                    field("Allocation Type"; "Allocation Type")
                    {
                    }
                    field("No."; "No.")
                    {

                        trigger OnAssistEdit()
                        begin
                            if AssistEdit(xRec) then
                                CurrPage.Update();
                        end;
                    }
                    field("Item No."; "Item No.")
                    {
                        Editable = Editable_G;

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field("Item Description"; "Item Description")
                    {
                    }
                    field(Colour; Colour)
                    {
                        Editable = Editable_G;

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field("Colour Description"; "Colour Description")
                    {
                    }
                    field("Size Run"; "Size Run")
                    {
                        Editable = Editable_G;
                    }
                    field("Distribute from Location Code"; "Distribute from Location Code")
                    {
                        Editable = Editable_G;
                    }
                    field(Stored; Stored)
                    {
                        Editable = Stored;
                    }
                }
                group(Control5079213)
                {
                    ShowCaption = false;
                    field("Distribute %"; "Distribute %")
                    {

                        trigger OnValidate()
                        begin
                            CurrPage.Update(true);
                        end;
                    }
                    field("Distribution Option"; "Distribution Option")
                    {

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field("Purchaser Code"; "Purchaser Code")
                    {
                    }
                    field("Purchasers Distribution Ranki."; "Purchasers Distribution Ranki.")
                    {
                    }
                    field("Distribution Key"; "Distribution Key")
                    {
                    }
                    field("Qty. of Proposal Lines"; "Qty. of Proposal Lines")
                    {
                    }
                    field("Distribute Rests"; "Distribute Rests")
                    {

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                }
            }
            part(DistribSubform; "Item Distribution Lines")
            {
                SubPageLink = "Allocation Type" = FIELD("Allocation Type"),
                              "Distribution No." = FIELD("No.");
                SubPageView = SORTING("Attached to");
            }
        }
        area(factboxes)
        {
            part(Control5079203; "Item Picture Part")
            {
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
            part(Control5079202; "Item Replenishment FactBox")
            {
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("&Create New Distribution")
                {
                    Caption = '&Create New Distribution';
                    Image = NewWarehouseShipment;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin

                        CurrPage.SaveRecord();

                        Clear(ItemDistributionMgt_GC);
                        ItemDistributionMgt_GC.CreateDistrLines(Rec);
                    end;
                }
                action(Distribute)
                {
                    Caption = 'Distribute';
                    Enabled = DistrEnabled_G;
                    Image = Track;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        Clear(ItemDistributionMgt_GC);

                        case "Distribution Option" of
                            "Distribution Option"::Ranking:
                                ItemDistributionMgt_GC.DistributeQty(Rec);
                            "Distribution Option"::"Packing Unit":
                                ItemDistributionMgt_GC.DistributeLots(Rec);
                        end;

                        if "Distribute Rests" then
                            ItemDistributionMgt_GC.DistributeRest(Rec);
                    end;
                }
                action("Distribute &rests")
                {
                    Caption = 'Distribute &rests';
                    Enabled = RestEnabled_G;
                    Image = Reconcile;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        TestField("Distribute Rests", false); // Manuelle Verteilung nicht erlaubt

                        Clear(ItemDistributionMgt_GC);
                        ItemDistributionMgt_GC.DistributeRest(Rec);
                    end;
                }
                action("C&opy Disribution")
                {
                    Caption = 'C&opy Disribution';
                    Image = CopyDocument;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        Clear(ItemDistributionMgt_GC);
                        ItemDistributionMgt_GC.CopyDistribution(Rec);
                    end;
                }
                action("Direct &Shipment Y/N")
                {
                    Caption = 'Direct &Shipment Y/N';
                    Image = CreateInteraction;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = NOT CreateTransfOrderVisible_G;

                    trigger OnAction()
                    begin

                        Clear(ItemDistributionMgt_GC);
                        ItemDistributionMgt_GC.SetDirectShipment(Rec);
                    end;
                }
                action("Change Order &Quantities")
                {
                    Caption = 'Change Order &Quantities';
                    Image = SuggestLines;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = NOT CreateTransfOrderVisible_G;

                    trigger OnAction()
                    var
                        ChangeOrderQtyQst: Label 'Change order quantities?';
                    begin
                        Clear(ItemDistributionMgt_GC);

                        if Confirm(ChangeOrderQtyQst, true) then
                            ItemDistributionMgt_GC.AdjustOrderQuantity(Rec);
                    end;
                }
                action("Sa&ve (Create Direct Orders)")
                {
                    Caption = 'Sa&ve (Create Direct Orders)';
                    Enabled = NOT CreateTransfOrderVisible_G;
                    Image = NewDocument;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = NOT CreateTransfOrderVisible_G;

                    trigger OnAction()
                    begin
                        Clear(ItemDistributionMgt_GC);
                        ItemDistributionMgt_GC.StoreDistributionHeader(Rec);
                    end;
                }
                action("Sa&ve (Create Transfer Order)")
                {
                    Caption = 'Sa&ve (Create Transfer Order)';
                    Enabled = CreateTransfOrderVisible_G;
                    Image = NewDocument;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = CreateTransfOrderVisible_G;

                    trigger OnAction()
                    begin
                        Clear(ItemDistributionMgt_GC);
                        ItemDistributionMgt_GC.StoreDistributionHeader(Rec);
                    end;
                }
                action("Create IC Orders")
                {
                    Caption = 'Create IC Orders';
                    Enabled = false;
                    Image = IntercompanyOrder;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = false;

                    trigger OnAction()
                    begin
                        Clear(ItemDistributionMgt_GC);
                        ItemDistributionMgt_GC.CreateICSalesOrder(Rec);
                    end;
                }
                action("Create &Keep in Stock Qties.")
                {
                    Caption = 'Create &Keep in Stock Qties.';
                    Image = CreateForm;

                    trigger OnAction()
                    var
                        FNPurchaseMgt_LC: Codeunit "FN Purchase Mgt.";
                    begin
                        // BEDAV YB 29.11.16 ...
                        FNPurchaseMgt_LC.CreateKeepInStockQtyFromDistribPurchaseFromDocument(Rec, true);
                        // ... BEDAV YB 29.11.16
                    end;
                }
            }
            group("&Print")
            {
                Caption = '&Print';
                action("Distribution List")
                {
                    Caption = 'Distribution List';
                    Ellipsis = true;
                    Image = PrintDocument;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = "Report";

                    trigger OnAction()
                    var
                        DistributionHeader_LT: Record "Distribution Header Purchase";
                    begin
                        DistributionHeader_LT.Reset();
                        DistributionHeader_LT.SetRange("Allocation Type", "Allocation Type");
                        DistributionHeader_LT.SetRange("No.", "No.");
                        Report.RunModal(Report::"Distribution List", true, true, DistributionHeader_LT);
                    end;
                }
            }
        }
        area(navigation)
        {
            action(Verteilerposten)
            {
                Caption = 'Verteilerposten';
                Image = Entries;
                RunObject = Page "Distribution Entry List";
                RunPageLink = "Distribution No." = FIELD("No."),
                              "Allocation Type" = FIELD("Allocation Type");
                RunPageView = SORTING("Distribution No.", "Item No.", "Variant Code", "Allocation Type");
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        DistribLinePurch_LT: Record "Distribution Line Purchase";
    begin
        DistribLinePurch_LT.Reset();
        DistribLinePurch_LT.SetRange("Allocation Type", "Allocation Type");
        DistribLinePurch_LT.SetRange("Distribution No.", "No.");
        DistribLinePurch_LT.SetRange("Line Type", DistribLinePurch_LT."Line Type"::Size);
        DistribLinePurch_LT.SetRange("Item No.", "Item No.");
        DistribLinePurch_LT.SetRange(Colour, Colour);
        if DistribLinePurch_LT.Find('-') then
            CurrPage.DistribSubform.Page.ShowSize(DistribLinePurch_LT);

        CurrPage.DistribSubform.Page.SetColumnVisible("Distribution Option");

        Editable_G := "Allocation Type" = "Allocation Type"::Inventory;
        DistrEnabled_G := not ("Distribution Option" in ["Distribution Option"::"Shop Class", "Distribution Option"::Proposal]);
        RestEnabled_G := (not "Distribute Rests") and ("Distribution Option" in ["Distribution Option"::Ranking, "Distribution Option"::"Shop Class", "Distribution Option"::"Packing Unit"]);
        CreateTransfOrderVisible_G := "Allocation Type" <> "Allocation Type"::Purchase;
    end;

    trigger OnOpenPage()
    begin
        FashionSetup_GT.Get();
        CurrPage.DistribSubform.Page.SetColumnVisible(FashionSetup_GT."Default Distribution Option");
    end;

    var
        FashionSetup_GT: Record "Fashion Setup";
        ItemDistributionMgt_GC: Codeunit "Item Distribution Mgt.";
        Editable_G: Boolean;
        DistrEnabled_G: Boolean;
        RestEnabled_G: Boolean;
        CreateTransfOrderVisible_G: Boolean;

    local procedure DeleteLines()
    var
        DistributionLine_LT: Record "Distribution Line Purchase";
    begin
        TestField(Stored, false);

        DistributionLine_LT.Reset();
        DistributionLine_LT.SetRange("Allocation Type", "Allocation Type");
        DistributionLine_LT.SetRange("Distribution No.", "No.");
        DistributionLine_LT.DeleteAll();
    end;
}

