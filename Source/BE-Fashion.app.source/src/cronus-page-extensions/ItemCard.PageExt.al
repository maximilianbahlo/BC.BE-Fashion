pageextension 5079203 "Item Card Ext" extends "Item Card"
{
    // beterna SKe 17.02.2020 "Attachment Preview Part", "Item Picture Part" auskommentiert -> CLient stürzt in AL ab

    layout
    {
        addafter("No.")
        {
            field("No. 2"; "No. 2")
            {
            }
        }
        addafter("Item Category Code")
        {
            field(Division; Division)
            {
            }
            field("Main Waregroup"; "Main Waregroup")
            {
            }
        }
        addlast(Item)
        {
            field(Season; Season)
            {
            }
            field(Brand; Brand)
            {
            }
            field("Retail Consigment Type"; "Retail Consigment Type")
            {
            }
            field("To Correct"; "To Correct")
            {
            }
            field("Ident Numbers Type"; "Ident Numbers Type")
            {
            }
        }
        addafter("Unit Cost")
        {
            field("No Check Unit Cost necessary"; "No Check Unit Cost necessary")
            {
            }
        }
        addafter("Price Includes VAT")
        {
            field("Label Price (LCY)"; "Label Price (LCY)")
            {
            }
        }
        addafter("Lead Time Calculation")
        {
            field(NOS; NOS)
            {
            }
            field("Replenishment by"; "Replenishment by")
            {
            }
            field("NOS Starting Date"; "NOS Starting Date")
            {
            }
            field("NOS Ending Date"; "NOS Ending Date")
            {
            }
            field("NOS Order Limit Quantity"; "NOS Order Limit Quantity")
            {
            }
            field("NOS Pick Quantity"; "NOS Pick Quantity")
            {
            }
            field("Depository Item"; "Depository Item")
            {
            }
        }
        addlast(Purchase)
        {
            field("Purchase Type"; "Purchase Type")
            {
            }
            field("Sales Zone"; "Sales Zone")
            {
            }
        }
        addlast(Replenishment_Production)
        {
            field("Providing Unit of Measure"; "Providing Unit of Measure")
            {
                Editable = Ingredient;
            }
        }
        addlast(content)
        {
            group(Analysis)
            {
                Caption = 'Analysis';
                field("In-Season Item Tracking Active"; "In-Season Item Tracking Active")
                {
                }
                field("In-Season Show Item Tracking"; "In-Season Show Item Tracking")
                {
                }
            }
            group(Dimensions)
            {
                Caption = 'Dimensions';
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                }
                field("Set Item"; "Set Item")
                {
                }
                field(FDim1; FDim1)
                {
                    Editable = FDim1Editable_G;
                }
                field("FDim1 Description"; "FDim1 Description")
                {
                }
                field(FDim2; FDim2)
                {
                    Editable = FDim2Editable_G;
                }
                field("FDim2 Description"; "FDim2 Description")
                {
                }
                field(FDim3; FDim3)
                {
                    Editable = FDim3Editable_G;
                }
                field("FDim3 Description"; "FDim3 Description")
                {
                }
                field(FDim4; FDim4)
                {
                    Editable = FDim4Editable_G;
                }
                field("FDim4 Description"; "FDim4 Description")
                {
                }
                field(FDim5; FDim5)
                {
                    Editable = FDim5Editable_G;
                }
                field("FDim5 Description"; "FDim5 Description")
                {
                }
                field(FDim6; FDim6)
                {
                    Editable = FDim6Editable_G;
                }
                field("FDim6 Description"; "FDim6 Description")
                {
                }
                field(FDim7; FDim7)
                {
                    Editable = FDim7Editable_G;
                }
                field("FDim7 Description"; "FDim7 Description")
                {
                }
                field(FDim8; FDim8)
                {
                    Editable = FDim8Editable_G;
                }
                field("FDim8 Description"; "FDim8 Description")
                {
                }
                field(FDim9; FDim9)
                {
                    Editable = FDim9Editable_G;
                }
                field("FDim9 Description"; "FDim9 Description")
                {
                }
                field(FDim10; FDim10)
                {
                    Editable = FDim10Editable_G;
                }
                field("FDim10 Description"; "FDim10 Description")
                {
                }
            }
            group(PDM)
            {
                Caption = 'PDM';
                field(Ingredient; Ingredient)
                {
                }
                field("Model Status"; "Model Status")
                {
                }
                field("Item Type"; "Item Type")
                {
                }
            }
        }
        //factboxes
        modify(ItemPicture)
        {
            Visible = false; // disable Cronus Image factbox
        }
        modify(ItemAttributesFactbox)
        {
            visible = false;
        }
        addlast(factboxes)
        {
            part(Control1902175407; "Item Picture Part")
            {
                SubPageLink = "No." = FIELD("No.");
                SubPageView = SORTING("No.");
                // Visible = (NOT ShowColourPicture_G);
            }
            // part(AttachmentPreviewPart; "Attachment Preview Part")
            // {
            //     Caption = 'Preview';
            //     Provider = Control5079226;
            //     SubPageLink = "Item Filter" = FIELD("Item No."),
            //                   "Colour Filter" = FIELD("Colour Code");
            //     Visible = ShowColourPicture_G;
            // }
            part(Control1907416307; "Fashion Item Detail Part")
            {
                SubPageLink = "No." = FIELD("No.");
                Visible = true;
            }
            part(Control5079226; "Model Assigned Colours FactBox")
            {
                SubPageLink = "Item No." = FIELD("No.");
            }
            part(Control1901314507; "Item Invoicing FactBox")
            {
                SubPageLink = "No." = FIELD("No.");
                Visible = true;
            }
            part(Control1903326807; "Item Replenishment FactBox")
            {
                SubPageLink = "No." = FIELD("No.");
                Visible = false;
            }
            part(Control1906840407; "Item Planning FactBox")
            {
                SubPageLink = "No." = FIELD("No.");
                Visible = true;
            }
            part(Control1901796907; "Item Warehouse FactBox")
            {
                SubPageLink = "No." = FIELD("No.");
                Visible = false;
            }
            part("Quality Checks"; "Quality Check Overview Factbox")
            {
                Caption = 'Quality Checks';
                SubPageLink = "Item No." = FIELD("No.");
            }
        }
    }

    actions
    {
        addlast(Functions)
        {
            action("C&opy Item")
            {
                Caption = 'C&opy Item';
                Image = ItemSubstitution;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ReturnItem: Record Item;
                    CopyItem: Report "Item Copy";
                    CopyItemQst: Label 'Do you want to copy the item?';
                begin
                    CopyItem.ItemDef(Rec);
                    CopyItem.RunModal();
                    if CopyItem.ItemReturn(ReturnItem) then
                        if Confirm(CopyItemQst, true) then
                            Rec := ReturnItem;
                end;
            }
            action("Create &Variants")
            {
                Caption = 'Create &Variants';
                Image = ItemVariant;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ItemVar_LT: Record "Item Variant";
                    CreateVariantsView_LP: Page "Create Variants View";
                begin
                    if "Ident Numbers Type" = "Ident Numbers Type"::Default then begin
                        ItemVar_LT.Reset();
                        ItemVar_LT.SetRange(ItemVar_LT."Item No.", "No.");
                        ItemVar_LT.FilterGroup(2);
                        Page.RunModal(Page::"Item Variants", ItemVar_LT);
                    end else begin
                        Clear(CreateVariantsView_LP);
                        CreateVariantsView_LP.DefItem("No.");
                        CreateVariantsView_LP.RunModal();
                    end;
                end;
            }
            action("Create &EAN Numbers")
            {
                Caption = 'Create &EAN Numbers';
                Image = BarCode;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ItemFunctions_LC: Codeunit "Item Functions";
                    CreateEANCardQst: Label 'Create EAN Card now?';
                begin
                    if not Confirm(CreateEANCardQst, false) then
                        exit;
                    ItemFunctions_LC.CreateEANCards_FN(Rec);
                end;
            }
            action("Create &Lot's")
            {
                Caption = 'Create &Lot''s';
                Image = NewLotProperties;

                trigger OnAction()
                var
                    LotMgt_LC: Codeunit "Lot Mgt.";
                begin
                    LotMgt_LC.CreateLot(Rec);
                end;
            }
            action("Start Item Correction")
            {
                Caption = 'Start Item Correction';
                Image = Start;

                trigger OnAction()
                var
                    CorrectionMgtItem_LC: Codeunit "Correction Mgt. Item";
                begin
                    Clear(CorrectionMgtItem_LC);
                    CorrectionMgtItem_LC.StartItemCorrection("No.", true);
                end;
            }
            action(CreatePrices)
            {
                Caption = 'Create Prices';
                Image = PriceAdjustment;
                RunObject = Page "Create Item Prices";
                RunPageLink = "No." = FIELD("No.");
                RunPageView = SORTING("No.")
                                  ORDER(Ascending);
            }
        }
        addlast(ItemActionGroup)
        {
            action("Manual Restocking")
            {
                Caption = 'Manual Restocking';
                Image = TransferToLines;

                trigger OnAction()
                var
                    InventoryMatrixRestacking_LP: Page "Inventory Matrix Restacking";
                begin
                    InventoryMatrixRestacking_LP.SetRecord(Rec);
                    InventoryMatrixRestacking_LP.Run();
                end;
            }
        }
        addlast(Entries)
        {
            action("Stock Value Entry")
            {
                Caption = 'Stock Value Entry';
                Image = CostLedger;
                RunObject = Page "Stock Value Entries";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.");
            }
            action("Deducer Entries")
            {
                Caption = 'Deducer Entries';
                Image = ValueLedger;
                RunObject = Page "Price Management Entries";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Entry No.");
            }
            action("Sales Bonus Entries")
            {
                Caption = 'Sales Bonus Entries';
                Image = EntriesList;
                RunObject = Page "Sales Bonus Entries";
                RunPageLink = "Item No." = FIELD("No.");
            }
            action("Correction Entries")
            {
                Caption = 'Correction Entries';
                Image = EntriesList;
                RunObject = Page "Correction Entry Item";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.", "Correction Done");
            }
            action("NOS Sales Entry to Replenish")
            {
                Caption = 'NOS Sales Entry to Replenish';
                Image = EntriesList;
                RunObject = Page "NOS Sales Entry to Replenish";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.");
            }
        }
        addlast(Availability)
        {

            action("Items b&y colours and sizes")
            {
                Caption = 'Items b&y colours and sizes';
                Image = ItemTrackingLines;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    InventoryMatrix_LP: Page "Inventory Matrix";
                begin
                    Clear(InventoryMatrix_LP);
                    InventoryMatrix_LP.SetItemNoFilter("No.");
                    InventoryMatrix_LP.RunModal();
                end;
            }
            action("Advanced Inventory Information")
            {
                Caption = 'Advanced Inventory Information';
                Image = ItemTracing;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    AdvancedInventoryInformation_LP: Page "Advanced InventoryInformation";
                begin
                    Clear(AdvancedInventoryInformation_LP);
                    AdvancedInventoryInformation_LP.SetItemFilter("No.");
                    AdvancedInventoryInformation_LP.Run();
                end;
            }
        }
        addlast(ItemAvailabilityBy)
        {
            action("Item Availibilitymatrix")
            {
                Caption = 'Item Availibilitymatrix';
                Image = CalculateLines;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ItemAvailabilityMatrix_LP: Page "Item Availability Matrix";
                begin
                    Clear(ItemAvailabilityMatrix_LP);
                    ItemAvailabilityMatrix_LP.SetItemNoFilter("No.");
                    ItemAvailabilityMatrix_LP.RunModal();
                end;
            }
        }
        addlast(Navigation_Item)
        {
            action(Colours)
            {
                Caption = 'Colours';
                Image = Category;
                RunObject = Page "Assigned Colours";
                RunPageLink = "Item No." = FIELD("No.");
            }
            action("Season Colour")
            {
                Caption = 'Season Colour';
                Image = Category;
                RunObject = Page "Season Colour";
                RunPageLink = "Item No." = FIELD("No.");
            }
            action("Size Runs")
            {
                Caption = 'Size Runs';
                Image = ShowMatrix;
                RunObject = Page "Assigned Size Runs";
                RunPageLink = "Item No." = FIELD("No.");
            }
            action(Lots)
            {
                Caption = 'Lots';
                Image = Lot;
                RunObject = Page "Lot List";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.", "Lot Code");
            }
            action("Ident Nos.")
            {
                Caption = 'Ident Nos.';
                Image = SerialNo;
                RunObject = Page "Ident Numbers List";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.");
            }
            action(EAN)
            {
                Caption = 'EAN';
                Image = BarCode;
                RunObject = Page "EAN List";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.");
            }
            action("&Picture")
            {
                Caption = '&Picture';
                Image = Picture;
                RunObject = Page "Item Picture";
                RunPageLink = "No." = FIELD("No."),
                                  "Date Filter" = FIELD("Date Filter"),
                                  "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                                  "Global Dimension 2 Filter" = FIELD("Global Dimension 2 Filter"),
                                  "Location Filter" = FIELD("Location Filter"),
                                  "Drop Shipment Filter" = FIELD("Drop Shipment Filter"),
                                  "Variant Filter" = FIELD("Variant Filter");
            }
            action(Oversizes)
            {
                Caption = 'Oversizes';
                Image = Segment;
                RunObject = Page "Item Oversizes";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.", "Size Run", Size);
            }
            action("Keep in Stock Quantities")
            {
                Caption = 'Keep in Stock Quantities';
                Image = SKU;
                RunObject = Page "Keep in Stock Quantity List";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.", "Variant Code", "Location Code", "Starting Date");
            }
            action("Retail Actions")
            {
                Caption = 'Retail Actions';
                Image = "Action";
                RunObject = Page "Retail Actions";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.", Action);
            }
            action("Nonstoc&k Items")
            {
                Caption = 'Nonstoc&k Items';
                Image = NonStockItem;
                RunObject = Page "Catalog Item List";
            }
            action(AdvancedTexts)
            {
                Caption = 'Advanced Texts';
                Image = Text;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    AdvancedTextMgt_LC: Codeunit "Advanced Text Mgt.";
                    RecordRef_LRR: RecordRef;
                begin
                    // Fashion TB
                    RecordRef_LRR.GetTable(Rec);
                    AdvancedTextMgt_LC.EditAdvancedText(RecordRef_LRR, true);
                end;
            }
            group(Montage)
            {
                Caption = 'Montage';
                Image = AssemblyOrder;
                action("Assembly Header")
                {
                    Caption = 'Assembly Header';
                    Image = AssemblyOrder;
                    RunObject = Page "Assembly Orders";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.", "Variant Code", "Location Code", Status, "Due Date", Colour);
                }
                action("Assembly Lines")
                {
                    Caption = 'Assembly Lines';
                    Image = AssemblyOrder;
                    RunObject = Page "Assembly Lines";
                    RunPageLink = "No." = FIELD("No."),
                                      Type = CONST(Item);
                    RunPageView = SORTING(Type, "No.");
                }
            }
        }
        addafter(Action163)
        {
            action("Whs. Shipments")
            {
                Caption = 'Whs. Shipments';
                Image = ShipmentLines;
                Promoted = false;
                RunObject = Page "Whse. Shipment Lines";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.", "Location Code", "Variant Code", "Due Date");
            }
        }
        addafter(Action300)
        {
            action(Prices)
            {
                Caption = 'Prices';
                Image = SalesPrices;
                RunObject = Page "Sales Prices";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.");
            }
            action("Line Discounts")
            {
                Caption = 'Line Discounts';
                Image = LineDiscount;
                RunObject = Page "Sales Line Discounts";
                RunPageLink = Type = CONST(Item),
                                  Code = FIELD("No.");
                RunPageView = SORTING(Type, Code);
            }
            action("Sales Bonus")
            {
                Caption = 'Sales Bonus';
                Image = TeamSales;
                RunObject = Page "Sales Bonus Item";
                RunPageLink = Type = CONST(Item),
                                  Code = FIELD("No.");
                RunPageView = SORTING(Type, Code)
                                  WHERE(Type = CONST(Item));
            }
        }
        addlast(Sales)
        {
            action("Posted Whs. Shipments")
            {
                Caption = 'Posted Whs. Shipments';
                Image = PostedShipment;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Posted Whse. Shipment Lines";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.");
            }
            action("Sales Shipments")
            {
                Caption = 'Posted Sales Shipments';
                Image = PostedShipment;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Posted Sales Shipment Lines";
                RunPageLink = "No." = FIELD("No.");
                RunPageView = SORTING("No.", Colour, "Size Run", Size, "Posting Date");
            }
            action("Posted Invoices")
            {
                Caption = 'Posted Invoices';
                Image = PostedTaxInvoice;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Posted Sales Invoice Lines";
                RunPageLink = "No." = FIELD("No.");
                RunPageView = SORTING("No.", "Variant Code", "Bill-to Customer No.", Type);
            }
            action("Posted Credit Memos")
            {
                Caption = 'Posted Credit Memos';
                Image = PostedCreditMemo;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Posted Sales Credit Memo Lines";
                RunPageLink = "No." = FIELD("No.");
                RunPageView = SORTING("No.", Colour, "Size Run", Size, "Posting Date");
            }
        }
        addafter("Ven&dors")
        {
            action(Action1117300097)
            {
                Caption = 'Prices';
                Image = ResourcePrice;
                RunObject = Page "Purchase Prices";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.");
            }
            action(Action1117300096)
            {
                Caption = 'Line Discounts';
                Image = LineDiscount;
                RunObject = Page "Purchase Line Discounts";
                RunPageLink = "Item No." = FIELD("No.");
            }
            action(Action1117300095)
            {
                Caption = 'Prepa&yment Percentages';
                Image = PrepaymentPercentages;
                RunObject = Page "Purchase Prepmt. Percentages";
                RunPageLink = "Item No." = FIELD("No.");
            }
            action("Pla&nned Delivery Dates")
            {
                Caption = 'Pla&nned Delivery Dates';
                Image = CalendarWorkcenter;

                trigger OnAction()
                var
                    FashionSetup_LT: Record "Fashion Setup";
                    ProdPlan_LT: Record "Product Planning";
                    NoProductPlanDefinedErr: Label 'No Product Plan defined for Season %1.', Comment = '%1';
                begin
                    FashionSetup_LT.Get();
                    FashionSetup_LT.TestField(FashionSetup_LT."Current Purchase Season");
                    if not ProdPlan_LT.PlanExistsForItem(Rec, ProdPlan_LT) then
                        Error(NoProductPlanDefinedErr, FashionSetup_LT."Current Purchase Season")
                    else
                        Page.RunModal(0, ProdPlan_LT);
                end;
            }
        }
        addafter("Return Orders")
        {
            action(Advices)
            {
                Caption = 'Advices';
                Image = ViewDocumentLine;
                RunObject = Page "Advice Lines";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.", Colour, "Size Run", "Expected Receipt Date", "Location Code", Size);
            }
            action("Quality Check Documents")
            {
                Caption = 'Quality Check Documents';
                Image = Documents;
                RunObject = Page "Quality Checks";
                RunPageLink = "Item No." = FIELD("No.");
            }
            action("Purchase Receipts")
            {
                Caption = 'Purchase Receipts';
                Image = ShipmentLines;
                RunObject = Page "Posted Purchase Receipt Lines";
                RunPageLink = "No." = FIELD("No.");
                RunPageView = SORTING(Type, "No.", "Qty. Rcd. Not Invoiced", "Posting Date");
            }
            action(Action1117300104)
            {
                Caption = 'Posted Invoices';
                Image = PostedVendorBill;
                RunObject = Page "Posted Purchase Invoice Lines";
                RunPageLink = "No." = FIELD("No.");
                RunPageView = SORTING(Type, "No.", "Variant Code");
            }
            action(Action1117300103)
            {
                Caption = 'Posted Credit Memos';
                Image = PostedCreditMemo;
                RunObject = Page "Posted Purchase Cr. Memo Lines";
                RunPageLink = "No." = FIELD("No.");
                RunPageView = SORTING("No.", Colour, "Size Run", Size, "Posting Date");
            }
        }
        addbefore("Co&mments")
        {
            action("Model Card")
            {
                Caption = 'Model Card';
                Image = Item;
                RunObject = Page "Model Card";
                RunPageLink = "No." = FIELD("No.");
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Category4;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        //EnablePlanningControls;
        //EnableCostingControls;
        ShowDim_FN();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        // CalcFields("No. of Colours");
        // ShowColourPicture_G := "No. of Colours" <> 0;
    end;

    var
        FDim1Editable_G: Boolean;
        FDim2Editable_G: Boolean;
        FDim3Editable_G: Boolean;
        FDim4Editable_G: Boolean;
        FDim5Editable_G: Boolean;
        FDim6Editable_G: Boolean;
        FDim7Editable_G: Boolean;
        FDim8Editable_G: Boolean;
        FDim9Editable_G: Boolean;
        FDim10Editable_G: Boolean;

    procedure ShowDim_FN()
    var
        FashionDefDim_LT: Record "Fashion Default Dimension";
        DimEdit_L: array[10] of Boolean;
    begin
        FashionDefDim_LT.FashDimNeedInput(Database::"Item Category", "Item Category Code", DimEdit_L);

        FDim1Editable_G := DimEdit_L[1];
        FDim2Editable_G := DimEdit_L[2];
        FDim3Editable_G := DimEdit_L[3];
        FDim4Editable_G := DimEdit_L[4];
        FDim5Editable_G := DimEdit_L[5];
        FDim6Editable_G := DimEdit_L[6];
        FDim7Editable_G := DimEdit_L[7];
        FDim8Editable_G := DimEdit_L[8];
        FDim9Editable_G := DimEdit_L[9];
        FDim10Editable_G := DimEdit_L[10];
    end;
}
