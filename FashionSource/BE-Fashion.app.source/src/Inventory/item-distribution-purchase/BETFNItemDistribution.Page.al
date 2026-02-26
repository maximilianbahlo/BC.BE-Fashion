/// <summary>
/// [item-distribution-purchase]
/// Modules: 
/// </summary>
page 5079310 "BET FN Item Distribution"
{

    Caption = 'Item Distribution';
    DataCaptionFields = "Allocation Type", "No.";
    PageType = Document;
    SourceTable = "BET FN Distribution Hdr Purch";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Distribution Hdr Purch" = r,
                      tabledata "BET FN Distribution Line Purch" = r,
                      tabledata "BET FN Fashion Setup" = r;

    layout
    {
        area(Content)
        {
            group(Kopf)
            {
                Caption = 'General';
                group(Control5079222)
                {
                    ShowCaption = false;
                    field("Allocation Type"; Rec."Allocation Type")
                    {
                    }
                    field("No."; Rec."No.")
                    {
                        trigger OnAssistEdit()
                        begin
                            if Rec.AssistEdit(xRec) then
                                CurrPage.Update();
                        end;
                    }
                    field("Item No."; Rec."Item No.")
                    {
                        Editable = Editable_G;
                    }
                    field("Item Description"; Rec."Item Description")
                    {
                    }
                    field(Colour; Rec.Colour)
                    {
                        Editable = Editable_G;
                    }
                    field("Colour Description"; Rec."Colour Description")
                    {
                    }
                    field("Size Run"; Rec."Size Run")
                    {
                        Editable = Editable_G;
                    }
                    field("Distribute from Location Code"; Rec."Distribute from Location Code")
                    {
                        Editable = Editable_G;
                    }
                    field(Stored; Rec.Stored)
                    {
                        Editable = Rec.Stored;
                    }
                    field("Consider Availability"; Rec."Consider Availability")
                    {
                        Editable = Editable_G;
                    }
                }
                group(Control5079213)
                {
                    ShowCaption = false;
                    field("Distribute %"; Rec."Distribute %")
                    {
                    }
                    field("Distribution Option"; Rec."Distribution Option")
                    {
                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field("Purchaser Code"; Rec."Purchaser Code")
                    {
                    }
                    field("Purchasers Distribution Ranki."; Rec."Purchasers Distribution Ranki.")
                    {
                    }
                    field("Distribution Key"; Rec."Distribution Key")
                    {
                    }
                    field("Qty. of Proposal Lines"; Rec."Qty. of Proposal Lines")
                    {
                    }
                    field("Distribute Rests"; Rec."Distribute Rests")
                    {
                    }
                }
            }
            part(DistribSubform; "BET FN Item Distribution Lines")
            {
                SubPageLink = "Allocation Type" = field("Allocation Type"),
                              "Distribution No." = field("No.");
                SubPageView = sorting("Attached to");
            }
        }
        area(FactBoxes)
        {
            part(Control5079203; "BET FN Item Picture Part")
            {
                SubPageLink = "No." = field("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field(Colour);
            }
            part(Control5079202; "Item Replenishment FactBox")
            {
                SubPageLink = "No." = field("Item No.");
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
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("&Create New Distribution")
                {
                    Caption = 'Create New Distribution';
                    ToolTip = 'Create New Distribution';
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
                    Caption = 'Distribute';
                    ToolTip = 'Distribute';
                    Enabled = DistrEnabled_G;
                    Image = Track;

                    trigger OnAction()
                    begin
                        Clear(ItemDistributionMgt_GC);

                        Rec.TestField(Stored, false);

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
                    Caption = 'Distribute rests';
                    ToolTip = 'Distribute rests';
                    Enabled = RestEnabled_G;
                    Image = Reconcile;

                    trigger OnAction()
                    begin
                        Rec.TestField("Distribute Rests", false); // Manuelle Verteilung nicht erlaubt
                        Rec.TestField(Stored, false);

                        Clear(ItemDistributionMgt_GC);
                        ItemDistributionMgt_GC.DistributeRest(Rec);
                    end;
                }
                action("C&opy Disribution")
                {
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
                    Caption = 'Change Order Quantities';
                    ToolTip = 'Change Order Quantities';
                    Image = SuggestLines;
                    Visible = not CreateTransfOrderVisible_G;

                    trigger OnAction()
                    var
                        ConfirmManagement: Codeunit "Confirm Management";
                        ChangeOrderQtyQst: Label 'Change order quantities?';
                    begin
                        Clear(ItemDistributionMgt_GC);

                        if ConfirmManagement.GetResponse(ChangeOrderQtyQst, true) then
                            ItemDistributionMgt_GC.AdjustOrderQuantity(Rec);
                    end;
                }
                action("Sa&ve (Create Direct Orders)")
                {
                    Caption = 'Save (Create Direct Orders)';
                    ToolTip = 'Save (Create Direct Orders)';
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
                    Caption = 'Save (Create Transfer Order)';
                    ToolTip = 'Save (Create Transfer Order)';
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
                    Caption = 'Create IC Orders';
                    ToolTip = 'Create IC Orders';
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
                    Caption = 'Create Keep in Stock Qties.';
                    ToolTip = 'Create Keep in Stock Qties.';
                    Image = CreateForm;

                    trigger OnAction()
                    var
                        KeepInStockMgt_LC: Codeunit "BET FN Keep In Stock Mgt";
                    begin
                        KeepInStockMgt_LC.CreateKeepInStockQtyFromDistribPurchaseFromDocument(Rec, true);
                    end;
                }
            }
            group("Related Information")
            {
                Caption = 'Related Information';
                action("Open Purchase Orders")
                {
                    Caption = 'Open Purchase Orders';
                    ToolTip = 'Open purchase orders created from this distribution';
                    Image = Purchase;
                    Visible = not CreateTransfOrderVisible_G;
                    Enabled = not CreateTransfOrderVisible_G;
                    RunObject = page "Purchase Order List";
                    RunPageLink = "BET FN Source Type" = const(Database::"BET FN Distribution Line Purch"),
                                        "BET FN Source No" = field("No.");
                }
                action("Open Transfer Orders")
                {
                    Caption = 'Open Transfer Orders';
                    ToolTip = 'Open transfer orders created from this distribution';
                    Image = TransferOrder;
                    Enabled = CreateTransfOrderVisible_G;
                    Visible = CreateTransfOrderVisible_G;
                    RunObject = page "Transfer Orders";
                    RunPageLink = "BET FN Source Type" = const(Database::"BET FN Distribution Line Purch"),
                                        "BET FN Source No" = field("No.");
                }
            }
            group("&Print")
            {
                Caption = 'Print';
                action("Distribution List")
                {
                    Caption = 'Distribution List';
                    ToolTip = 'Distribution List';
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
        area(Navigation)
        {
            action("Distribution Entries")
            {
                Caption = 'Distribution Entries';
                ToolTip = 'Distribution Entries.';
                Image = Entries;
                RunObject = page "BET FN Distribution Entry List";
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
                actionref("Open Purchase Orders_Promoted"; "Open Purchase Orders")
                {
                }
                actionref("Open Transfer Orders_Promoted"; "Open Transfer Orders")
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
        CreateTransfOrderVisible_G: Boolean;
        DistrEnabled_G: Boolean;
        Editable_G: Boolean;
        RestEnabled_G: Boolean;
        UseAssignedColours: Boolean;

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
            CurrPage.DistribSubform.Page.ShowSize(DistribLinePurch_LT)
        else
            CurrPage.DistribSubform.Page.ShowSize(DistribLinePurch_LT); // open page with empty size line

        CurrPage.DistribSubform.Page.SetColumnVisible(Rec."Distribution Option");

        Editable_G := Rec."Allocation Type" = Rec."Allocation Type"::Inventory;
        DistrEnabled_G := not (Rec."Distribution Option" in [Rec."Distribution Option"::"Shop Class", Rec."Distribution Option"::Proposal]);
        RestEnabled_G := (not Rec."Distribute Rests") and (Rec."Distribution Option" in [Rec."Distribution Option"::Ranking, Rec."Distribution Option"::"Shop Class", Rec."Distribution Option"::"Packing Unit"]);
        CreateTransfOrderVisible_G := Rec."Allocation Type" <> Rec."Allocation Type"::Purchase;
    end;
}

