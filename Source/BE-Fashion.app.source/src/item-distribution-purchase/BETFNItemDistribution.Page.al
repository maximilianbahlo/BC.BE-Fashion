/// <summary>
/// [item-distribution-purchase]
/// Modules: 
/// </summary>
page 5079310 "BET FN Item Distribution"
{
    // BEDAV YB 29.11.2016 Sollmengen erstellen (Ticket 750)
    // BEDAV DAN #786 23.12.16 Aufruf Verteilerposten

    Caption = 'Item Distribution';
    DataCaptionFields = "Allocation Type", "No.";
    PageType = Document;
    SourceTable = "BET FN Distribution Hdr Purch";
    UsageCategory = None;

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
                    field("Allocation Type"; Rec."Allocation Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Allocation Type.';
                    }
                    field("No."; Rec."No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No.';

                        trigger OnAssistEdit()
                        begin
                            if Rec.AssistEdit(xRec) then
                                CurrPage.Update();
                        end;
                    }
                    field("Item No."; Rec."Item No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No.';
                        Editable = Editable_G;

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field("Item Description"; Rec."Item Description")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item Description.';
                    }
                    field(Colour; Rec.Colour)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Colour.';
                        Editable = Editable_G;

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field("Colour Description"; Rec."Colour Description")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Colour Description.';
                    }
                    field("Size Run"; Rec."Size Run")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Size Run.';
                        Editable = Editable_G;
                    }
                    field("Distribute from Location Code"; Rec."Distribute from Location Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the location code from which will be distributed.';
                        Editable = Editable_G;
                    }
                    field(Stored; Rec.Stored)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if Stored.';
                        Editable = Rec.Stored;
                    }
                }
                group(Control5079213)
                {
                    ShowCaption = false;
                    field("Distribute %"; Rec."Distribute %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Distribute %.';

                        trigger OnValidate()
                        begin
                            CurrPage.Update(true);
                        end;
                    }
                    field("Distribution Option"; Rec."Distribution Option")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Distribution Option.';

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field("Purchaser Code"; Rec."Purchaser Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Purchaser Code.';
                    }
                    field("Purchasers Distribution Ranki."; Rec."Purchasers Distribution Ranki.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Purchasers Distribution Ranking.';
                    }
                    field("Distribution Key"; Rec."Distribution Key")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Distribution Key.';
                    }
                    field("Qty. of Proposal Lines"; Rec."Qty. of Proposal Lines")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Quantity of Proposal Lines.';
                    }
                    field("Distribute Rests"; Rec."Distribute Rests")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the Distribute Rests.';

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                }
            }
            part(DistribSubform; "BET FN Item Distribution Lines")
            {
                ApplicationArea = All;
                SubPageLink = "Allocation Type" = field("Allocation Type"),
                              "Distribution No." = field("No.");
                SubPageView = sorting("Attached to");
            }
        }
        area(factboxes)
        {
            part(Control5079203; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field(Colour);
            }
            part(Control5079202; "Item Replenishment FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("Item No.");
                Visible = true;
            }
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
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
                Caption = 'Functions';
                action("&Create New Distribution")
                {
                    ApplicationArea = All;
                    Caption = 'Create New Distribution';
                    Tooltip = 'Create New Distribution';
                    Image = NewWarehouseShipment;

                    trigger OnAction()
                    begin

                        CurrPage.SaveRecord();

                        Clear(ItemDistributionMgt_GC);
                        ItemDistributionMgt_GC.CreateDistrLines(Rec);
                    end;
                }
                action(Distribute)
                {
                    ApplicationArea = All;
                    Caption = 'Distribute';
                    Tooltip = 'Distribute';
                    Enabled = DistrEnabled_G;
                    Image = Track;

                    trigger OnAction()
                    begin
                        Clear(ItemDistributionMgt_GC);

                        case Rec."Distribution Option" of
                            Rec."Distribution Option"::Ranking:
                                ItemDistributionMgt_GC.DistributeQty(Rec);
                            Rec."Distribution Option"::"Packing Unit":
                                ItemDistributionMgt_GC.DistributeLots(Rec);
                        end;

                        if Rec."Distribute Rests" then
                            ItemDistributionMgt_GC.DistributeRest(Rec);
                    end;
                }
                action("Distribute &rests")
                {
                    ApplicationArea = All;
                    Caption = 'Distribute rests';
                    Tooltip = 'Distribute rests';
                    Enabled = RestEnabled_G;
                    Image = Reconcile;

                    trigger OnAction()
                    begin
                        Rec.TestField("Distribute Rests", false); // Manuelle Verteilung nicht erlaubt

                        Clear(ItemDistributionMgt_GC);
                        ItemDistributionMgt_GC.DistributeRest(Rec);
                    end;
                }
                action("C&opy Disribution")
                {
                    ApplicationArea = All;
                    Caption = 'Copy Disribution';
                    ToolTip = 'Copy Disribution';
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
                    ApplicationArea = All;
                    Caption = 'Direct Shipment Y/N';
                    ToolTip = 'Direct Shipment Y/N';
                    Image = CreateInteraction;
                    Visible = not CreateTransfOrderVisible_G;

                    trigger OnAction()
                    begin

                        Clear(ItemDistributionMgt_GC);
                        ItemDistributionMgt_GC.SetDirectShipment(Rec);
                    end;
                }
                action("Change Order &Quantities")
                {
                    ApplicationArea = All;
                    Caption = 'Change Order Quantities';
                    ToolTip = 'Change Order Quantities';
                    Image = SuggestLines;
                    Visible = not CreateTransfOrderVisible_G;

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
                    ApplicationArea = All;
                    Caption = 'Save (Create Direct Orders)';
                    Tooltip = 'Save (Create Direct Orders)';
                    Enabled = not CreateTransfOrderVisible_G;
                    Image = NewDocument;
                    Visible = not CreateTransfOrderVisible_G;

                    trigger OnAction()
                    begin
                        Clear(ItemDistributionMgt_GC);
                        ItemDistributionMgt_GC.StoreDistributionHeader(Rec);
                    end;
                }
                action("Sa&ve (Create Transfer Order)")
                {
                    ApplicationArea = All;
                    Caption = 'Save (Create Transfer Order)';
                    Tooltip = 'Save (Create Transfer Order)';
                    Enabled = CreateTransfOrderVisible_G;
                    Image = NewDocument;
                    Visible = CreateTransfOrderVisible_G;

                    trigger OnAction()
                    begin
                        Clear(ItemDistributionMgt_GC);
                        ItemDistributionMgt_GC.StoreDistributionHeader(Rec);
                    end;
                }
                action("Create IC Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Create IC Orders';
                    Tooltip = 'Create IC Orders';
                    Enabled = false;
                    Image = IntercompanyOrder;
                    Visible = false;

                    trigger OnAction()
                    begin
                        Clear(ItemDistributionMgt_GC);
                        ItemDistributionMgt_GC.CreateICSalesOrder(Rec);
                    end;
                }
                action("Create &Keep in Stock Qties.")
                {
                    ApplicationArea = All;
                    Caption = 'Create Keep in Stock Qties.';
                    Tooltip = 'Create Keep in Stock Qties.';
                    Image = CreateForm;

                    trigger OnAction()
                    var
                        KeepInStockMgt_LC: Codeunit "BET FN Keep In Stock Mgt";
                    begin
                        KeepInStockMgt_LC.CreateKeepInStockQtyFromDistribPurchaseFromDocument(Rec, true);
                    end;
                }
            }
            group("&Print")
            {
                Caption = 'Print';
                action("Distribution List")
                {
                    ApplicationArea = All;
                    Caption = 'Distribution List';
                    Tooltip = 'Distribution List';
                    Ellipsis = true;
                    Image = PrintDocument;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = "Report";

                    trigger OnAction()
                    var
                        DistributionHeader_LT: Record "BET FN Distribution Hdr Purch";
                    begin
                        DistributionHeader_LT.Reset();
                        DistributionHeader_LT.SetRange("Allocation Type", Rec."Allocation Type");
                        DistributionHeader_LT.SetRange("No.", Rec."No.");
                        Report.RunModal(Report::"BET FN Distribution List", true, true, DistributionHeader_LT);
                    end;
                }
            }
        }
        area(navigation)
        {
            action(Verteilerposten)
            {
                ApplicationArea = All;
                Caption = 'Verteilerposten';
                Tooltip = 'Verteilerposten';
                Image = Entries;
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Distribution Entries';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
                RunObject = Page "BET FN Distribution Entry List";
                RunPageLink = "Distribution No." = field("No."),
                              "Allocation Type" = field("Allocation Type");
                RunPageView = sorting("Distribution No.", "Item No.", "Variant Code", "Allocation Type");
            }
            action("Distribution Entries")
            {
                ApplicationArea = All;
                Caption = 'Distribution Entries';
                Tooltip = 'Distribution Entries.';
                Image = Entries;
                RunObject = Page "BET FN Distribution Entry List";
                RunPageLink = "Distribution No." = field("No."),
                              "Allocation Type" = field("Allocation Type");
                RunPageView = sorting("Distribution No.", "Item No.", "Variant Code", "Allocation Type");
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Create New Distribution_Promoted"; "&Create New Distribution")
                {
                }
                actionref(Distribute_Promoted; Distribute)
                {
                }
                actionref("Distribute &rests_Promoted"; "Distribute &rests")
                {
                }
                actionref("Direct &Shipment Y/N_Promoted"; "Direct &Shipment Y/N")
                {
                }
                actionref("Change Order &Quantities_Promoted"; "Change Order &Quantities")
                {
                }
                actionref("Sa&ve (Create Direct Orders)_Promoted"; "Sa&ve (Create Direct Orders)")
                {
                }
                actionref("Sa&ve (Create Transfer Order)_Promoted"; "Sa&ve (Create Transfer Order)")
                {
                }
                actionref("Create IC Orders_Promoted"; "Create IC Orders")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()

    begin
        SetEditable();
    end;

    trigger OnAfterGetCurrRecord()

    begin
        SetEditable();
    end;

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(FashionSetup_GT);
        if FashionSetup_GT."Item Picture Level" = FashionSetup_GT."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
        CurrPage.DistribSubform.Page.SetColumnVisible(FashionSetup_GT."Default Distribution Option");
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        ItemDistributionMgt_GC: Codeunit "BET FN Item Distribution Mgt";
        Editable_G: Boolean;
        DistrEnabled_G: Boolean;
        RestEnabled_G: Boolean;
        CreateTransfOrderVisible_G: Boolean;
        UseAssignedColours: Boolean;

    local procedure DeleteLines()
    var
        DistributionLine_LT: Record "BET FN Distribution Line Purch";
    begin
        Rec.TestField(Stored, false);

        DistributionLine_LT.Reset();
        DistributionLine_LT.SetRange("Allocation Type", Rec."Allocation Type");
        DistributionLine_LT.SetRange("Distribution No.", Rec."No.");
        DistributionLine_LT.DeleteAll();
    end;

    local procedure SetEditable()
    var
        DistribLinePurch_LT: Record "BET FN Distribution Line Purch";
    begin
        DistribLinePurch_LT.Reset();
        DistribLinePurch_LT.SetRange("Allocation Type", Rec."Allocation Type");
        DistribLinePurch_LT.SetRange("Distribution No.", Rec."No.");
        DistribLinePurch_LT.SetRange("Line Type", DistribLinePurch_LT."Line Type"::Size);
        DistribLinePurch_LT.SetRange("Item No.", Rec."Item No.");
        DistribLinePurch_LT.SetRange(Colour, Rec.Colour);
        if DistribLinePurch_LT.Find('-') then
            CurrPage.DistribSubform.Page.ShowSize(DistribLinePurch_LT);

        CurrPage.DistribSubform.Page.SetColumnVisible(Rec."Distribution Option");

        Editable_G := Rec."Allocation Type" = Rec."Allocation Type"::Inventory;
        DistrEnabled_G := not (Rec."Distribution Option" in [Rec."Distribution Option"::"Shop Class", Rec."Distribution Option"::Proposal]);
        RestEnabled_G := (not Rec."Distribute Rests") and (Rec."Distribution Option" in [Rec."Distribution Option"::Ranking, Rec."Distribution Option"::"Shop Class", Rec."Distribution Option"::"Packing Unit"]);
        CreateTransfOrderVisible_G := Rec."Allocation Type" <> Rec."Allocation Type"::Purchase;
    end;
}

