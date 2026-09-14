/// <summary>
/// [fn-core]
/// Modules: [scancheck] [restacking] [price-management] [core-data-creation] [inventory-valuation] [licence]
/// </summary>
page 5079200 "BET FN Fashion Setup"
{
    ApplicationArea = All;
    Caption = 'BE-terna Fashion Setup';
    DataCaptionFields = "Key";
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "BET FN Fashion Setup";
    UsageCategory = Administration;
    Extensible = true;
    AdditionalSearchTerms = 'FN Setup';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Test Database"; Rec."Test Database")
                {
                }
                field("Test E-Mail Address"; Rec."Test E-Mail Address")
                {
                }
                field("Default Distribution Option"; Rec."Default Distribution Option")
                {
                }
                field("Printjob One Piece One Line"; Rec."Printjob One Piece One Line")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#35781 Pending removal - field unused (will be removed in version 30.0)';
                    ObsoleteTag = '28.0';
                    Visible = false;
                }
                field("Assembly Order with Produc.Bom"; Rec."Assembly Order with Produc.Bom")
                {
                }
                field("Use FN Production Handling"; Rec."Use FN Production Handling")
                {
                }
                field("Noti.LinkAddress Legal Details"; Rec."Noti.LinkAddress Legal Details")
                {
                }
                field("Calculation Type Shop Class"; Rec."Calculation Type Shop Class")
                {
                }
                field("Shop Class Sales Period"; Rec."Shop Class Sales Period")
                {
                }
                field("Suppress Commit"; Rec."Suppress Commit")
                {
                }
                field("Show Startup Message"; Rec."Show Startup Message")
                {
                }
                field("Washing Symbols licensed"; Rec."Washing Symbols licensed")
                {
                }
            }
            group("Phys. Inventory")
            {
                Caption = 'Phys. Inventory';
                field("Gen. Bus. Posting Gr. P. Inv."; Rec."Gen. Bus. Posting Gr. P. Inv.")
                {
                }
                field("Use Phys. Inventory Query"; Rec."Use Phys. Inventory Query")
                {
                }
            }
            #region [inventory-valuation]
            group(InventoryValuation)
            {
                Caption = 'Inventory Valuation';
                field(InventoryValuationNos; Rec."Inventory Valuation Nos.")
                {
                }
                field(RevaluationJournalTemplate; Rec."Revaluation Journal Template")
                {
                }
                field(GenBusPostingGroupReval; Rec."Gen. Bus. Posting Group Reval.")
                {
                }
                field("Skip Stock Value Entries"; Rec."Skip Stock Value Entries")
                {
                }
            }
            #endregion [inventory-valuation]
            group(Posting)
            {
                Caption = 'Posting';
                field("PostWithemptGen.Bus.PosGr.allo"; Rec."PostWithemptGen.Bus.PosGr.allo")
                {
                }
                field(PostWithEmptVATBusPosGrAllowed; Rec.PostWithEmptVATBusPosGrAllowed)
                {
                }
                field("Non Gross Sales Price necess."; Rec."Non Gross Sales Price necess.")
                {
                }
                field("No Cr. Memo Creation for Ret. Receipts"; Rec."No Cr.Memo Creat. for Ret.Rec.")
                {
                }
            }
            group(View)
            {
                Caption = 'View';
                field("Symb. Invalid Variants Matrix"; Rec."Symb. Invalid Variants Matrix")
                {
                }
                field("Matrix View for non editable"; Rec."Matrix View for non editable")
                {
                }
                field("Use former Matrix Calculation"; Rec."Use former Matrix Calculation")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#35781 Pending removal - Field will be removed. (30.0)';
                    ObsoleteTag = '28.0';
                }
                field("Show Lot Fields in Documents"; Rec."Show Lot Fields in Documents")
                {
                }
            }
            group(Availability)
            {
                Caption = 'Availability';
                field("Cumulative Availability"; Rec."Cumulative Availability")
                {
                }
                field("Availability with Assembly Ord"; Rec."Availability with Assembly Ord")
                {
                }
                field("Availability with Prod.Orders"; Rec."Availability with Prod.Orders")
                {
                }
                field("Availability with Trans.Order"; Rec."Availability with Trans.Order")
                {
                }
            }
            group(Logistics)
            {
                Caption = 'Logistics';
                field("Use FN Whse. Posting CODs"; Rec."Use FN Whse. Posting CODs")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#39631 Pending removal - Field will be removed. (27.6)';
                    ObsoleteTag = '27.4';
                }
                field("Central Warehouse Retail"; Rec."Central Warehouse Retail")
                {
                }
                field("Central Warehouse Whole Sale"; Rec."Central Warehouse Whole Sale")
                {
                }
                field("Default Return Location"; Rec."Default Return Location")
                {
                }
                field("Complete Whse. Receipts"; Rec."Complete Whse. Receipts")
                {
                }
                field("Complete Whse. Shipment"; Rec."Complete Whse. Shipment")
                {
                }
                field("Init. Whse. Qty. to Ship"; Rec."Init. Whse. Qty. to Ship")
                {
                }
                field("Logistic Corr. PostingGroup"; Rec."Logistic Corr. PostingGroup")
                {
                }
                field("Logistic Corr. Reason Code"; Rec."Logistic Corr. Reason Code")
                {
                }
                field("Negativ Inventory allowed"; Rec."Negativ Inventory allowed")
                {
                }
                field("Skip manual whse event test"; Rec."Skip manual whse event test")
                {
                }
                group(Transfer)
                {
                    Caption = 'Transfer';
                    field("Post direct Transfer with FN"; Rec."Post direct Transfer with FN")
                    {
                    }
                    field("Gen. Bus. Posting Group Tr."; Rec."Gen. Bus. Posting Group Tr.")
                    {
                    }
                    field("Complete Transfer Order"; Rec."Complete Transfer Order")
                    {
                    }
                    field("Reduction realized by transfer"; Rec."Reduction realized by transfer")
                    {
                    }
                }
                group("Over-Receipt")
                {
                    Caption = 'Over-Receipt';

                    field("Over-Receipt Percent Handling"; Rec."Over-Receipt Percent Handling")
                    {
                    }
                    field("Max. Over-Receipt %"; Rec."Max. Over-Receipt %")
                    {
                        Enabled = Rec."Over-Receipt Percent Handling" = Rec."Over-Receipt Percent Handling"::Limited;
                    }
                    field("Allow O.-Rec. without Wh. Rec."; Rec."Allow O.-Rec. without Wh. Rec.")
                    {
                    }
                    field("Under-Rec. Cancel Reason Code"; Rec."Under-Rec. Cancel Reason Code")
                    {
                    }
                }
            }
            group(Sales)
            {
                Caption = 'Sales';
                field("Retail Price Group"; Rec."Retail Price Group")
                {
                }
                field("Sales Preorder Order Type"; Rec."Sales Preorder Order Type")
                {
                }
                field("Sales Reorder Order Type"; Rec."Sales Reorder Order Type")
                {
                }
                field("Enable Sales Bonus"; Rec."Enable Sales Bonus")
                {
                }
                field("Check Current Sales Season"; Rec."Check Current Sales Season")
                {
                }
                field("Show Whse. Shpt. Crt. in SO"; Rec."Show Whse. Shpt. Crt. in SO")
                {
                }
                #region [intercompany]
                field("IC Order Type (Sale)"; Rec."IC Order Type (Sale)")
                {
                }
                #endregion
                field("Current Sales Season"; Rec."Current Sales Season")
                {
                }
                field("Current Season Of Evaluation"; Rec."Current Season Of Evaluation")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#35781 Pending removal - field unused (will be removed in version 30.0)';
                    ObsoleteTag = '28.0';
                    Visible = false;
                }
                field("Filter empty lines (Sales)"; Rec."Filter empty lines (Sales)")
                {
                }
                field("Sales Price per Shipment Date"; Rec."Sales Price per Shipment Date")
                {
                }
                field("Use Calendar for Sale"; Rec."Use Calendar for Sale")
                {
                }
                field("Centr. Whse. Def. Loc. In SO"; Rec."Centr. Whse. Def. Loc. In SO")
                {
                }
                field("Default Rounded Price Code"; Rec."Default Rounded Price Code")
                {
                }
                field("Img Attachment Type (Sales)"; Rec."Img Attachment Type (Sales)")
                {
                }
                field("Consider Returns in Sales Entries to Replenish"; Rec."CsdrRets in SalesEntrsToRplnsh")
                {
                }
                field("Overwrite ExtDocNo on SlsHdr"; Rec."Overwrite ExtDocNo on SlsHdr")
                {
                }
                field("Skip update address on Sls Inv"; Rec."Skip update address on Sls Inv")
                {
                }
                field("Default Inv. Corr. Location"; Rec."Def. Inv. Correction Location")
                {
                }
                field("Default Return Reason Inv. Corr."; Rec."Def. Return Reason Inv. Corr.")
                {
                }
                field("Disable Inv. Corr. with Orders"; Rec."Disable Inv. Corr. with Orders")
                {
                }
                field("Disable Cr. Memo with Orders"; Rec."Disable Cr. Memo with Orders")
                {
                }
                group("Mandatory Fields")
                {
                    Caption = 'Mandatory Fields';
                    field("Use Order Type (Variable) Sal."; Rec."Use Order Type (Variable) Sal.")
                    {
                    }
                    field("Check Sales Doc. Ret. Reason"; Rec."Check Sales Doc. Ret. Reason")
                    {
                    }
                    field("Check Sales Doc. Unit Price"; Rec."Check Sales Doc. Unit Price")
                    {
                    }
                    field("Check Whse. Ship. Status"; Rec."Check Whse. Ship. Status")
                    {
                    }
                    field("Check Whse. Ship Ship. Agent"; Rec."Check Whse. Ship Ship. Agent")
                    {
                    }
                    field("Skip Whse. Ship. Credit Limit"; Rec."Skip Whse. Ship. Credit Limit")
                    {
                    }
                    field("Overdue Tolerance Days"; Rec."Overdue Tolerance Days")
                    {
                    }
                }
            }
            group(Purchase)
            {
                Caption = 'Purchase';
                field("Purch. Preorder Order Type"; Rec."Purch. Preorder Order Type")
                {
                }
                field("Purch. Reorder Order Type"; Rec."Purch. Reorder Order Type")
                {
                }
                #region [intercompany]
                field("IC Order Type (Purchase)"; Rec."IC Order Type (Purchase)")
                {
                }
                #endregion
                field("Current Purchase Season"; Rec."Current Purchase Season")
                {
                }
                field("Filter empty lines (Purchase)"; Rec."Filter empty lines (Purchase)")
                {
                }
                field("Use Calendar for Purchase"; Rec."Use Calendar for Purchase")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37944 Pending - No functionality behind field (will be removed on version 29)';
                    ObsoleteTag = '26.0';
                }
                field("Img Attachment Type (Purchase)"; Rec."Img Attachment Type (Purchase)")
                {
                }
                field("Create Item f. Vendor Item No."; Rec."Create Item f. Vendor Item No.")
                {

                }
                group(Control5079318)
                {
                    Caption = 'Mandatory Fields';
                    field("Check PO Exp. Rec. Date"; Rec."Check PO Exp. Rec. Date")
                    {
                    }
                    field("Check PO Order Date"; Rec."Check PO Order Date")
                    {
                    }
                    field("Check Purch Doc. Ret. Reason"; Rec."Check Purch Doc. Ret. Reason")
                    {
                    }
                    field("Check Purch Direct Unit Cost"; Rec."Check Purch Direct Unit Cost")
                    {
                    }
                }
                group(Lot)
                {
                    Caption = 'Lot';
                    field("Sync Price for Lot Lines"; Rec."Sync Price for Lot Lines") { }
                }
            }
            group(Retail)
            {
                Caption = 'Retail';
                field(PullBackNos; Rec."Pull Back Nos.")
                {
                }
                field(RestackingNos; Rec."Restacking Nos.")
                {
                }
                field(RestackingScanNos; Rec."Restacking Scan Nos.")
                {
                }
                field(RestDefaultMaxQtyToLoc; Rec."Rest. default Max. Qty. To-Loc")
                {
                }
            }
            group(Masterdata)
            {
                Caption = 'Masterdata';
                field("Use FN Item Variant"; Rec."Use FN Item Variant")
                {
                }
                field("Division used"; Rec."Division used")
                {
                }
                field("Main Waregroups used"; Rec."Main Waregroups used")
                {
                }
                field("Use Item Category"; Rec."Use Item Category")
                {
                }
                field("Brands used"; Rec."Brands used")
                {
                }
                field("Default Colour"; Rec."Default Colour")
                {
                }
                field("Use Colour Seasons"; Rec."Use Colour Seasons")
                {
                }
                field("Use Vendor Colour as Internal"; Rec."Use Vendor Colour as Internal")
                {
                }
                field("Source for Colour Description"; Rec."Source for Colour Description")
                {
                }
                field("Save Serial-No.-Info-Record"; Rec."Save Serial-No.-Info-Record")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#35011 Pending removal - deprecated field (will be removed in version 30.5)';
                    ObsoleteTag = '27.5';
                    Visible = false;
                }
                field("Save Lot-No.-Info-Record"; Rec."Save Lot-No.-Info-Record")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#35011 Pending removal - deprecated field (will be removed in version 30.5)';
                    ObsoleteTag = '27.5';
                    Visible = false;
                }
                field("Create EAN card automaticly"; Rec."Create EAN card automaticly")
                {
                    ObsoleteState = Pending;
                    ObsoleteTag = '26.3';
                    ObsoleteReason = '#38558 replaced by GTIN Codes. Move to the new field immedialely.';
                    Visible = false;
                }
                field("Create GTIN automatically"; Rec."Create GTIN automatically")
                {
                }
                field("Single Ident Allowed"; Rec."Single Ident Allowed")
                {
                }
                field("Check Identcard existing"; Rec."Check Identcard existing")
                {
                }
                field("Use Item No. 2 in Reports"; Rec."Use Item No. 2 in Reports")
                {
                }
                field("Item Picture Level"; Rec."Item Picture Level")
                {
                }
                field("Skip Size Run Group Cons. Check"; Rec."Skip Size Run Grp Cons. Check")
                {
                }
                group("Item Creation from Purchase Order")
                {
                    Caption = 'Item Creation from Purchase Order';
                    field("Item Creation Purchase Prices"; Rec."Item Creation Purchase Price")
                    {
                    }
                    field("Item Creation Sales Prices"; Rec."Item Creation Sales Price")
                    {
                    }
                }
            }
            group("Sales Order")
            {
                Caption = 'Sales Order';
            }
            group(Numbering)
            {
                Caption = 'Numbering';
                field("Tracking Code Group Ident"; Rec."Tracking Code Group Ident")
                {
                }
                field("Group Ident Nos."; Rec."Group Ident Nos.")
                {
                }
                field("Tracking Code Single Ident"; Rec."Tracking Code Single Ident")
                {
                }
                field("Single Ident Nos."; Rec."Single Ident Nos.")
                {
                }
                field("EAN Codes"; Rec."EAN Codes")
                {
                    ObsoleteState = Pending;
                    ObsoleteTag = '26.3';
                    ObsoleteReason = '#38558 replaced by GTIN Codes. Move to the new field immedialely.';
                    Visible = false;
                }
                field("GTIN Codes"; Rec."GTIN Codes")
                {
                }
                field(Productplanning; Rec.Productplanning)
                {
                }
                field("Consignment Invoices"; Rec."Consignment Invoices")
                {
                }
                field("Whole Sale Price List"; Rec."Whole Sale Price List")
                {
                }
                field(Replenishments; Rec.Replenishments)
                {
                }
                field(Packages; Rec.Packages)
                {
                }
                field("Package Scans"; Rec."Package Scan Nos.")
                {
                }
                field("NOS Proposal"; Rec."NOS Proposal")
                {
                }
                field(Bundle; Rec.Bundle)
                {
                }
                field(Advices; Rec.Advices)
                {
                }
                field("Posted Advice Nos."; Rec."Posted Advice Nos.")
                {
                }
                field("Receipt Book"; Rec."Receipt Book")
                {
                }
                field(Distributions; Rec.Distributions)
                {
                }
                field("Retail Price Reductions"; Rec."Retail Price Reductions")
                {
                }
                field("Posted Retail Price Reductions"; Rec."Posted Retail Price Reductions")
                {
                }
                field(Gratifications; Rec.Gratifications)
                {
                }
                field("Posted Gratifications"; Rec."Posted Gratifications")
                {
                }
                field(Stocktakings; Rec.Stocktakings)
                {
                }
                field("Stocktaking Bin Check"; Rec."Stocktaking Bin Check")
                {
                }
                field("Label Print Job Nos."; Rec."Label Print Job Nos.")
                {
                }
                field(Allocations; Rec.Allocations)
                {
                }
                field("Sales Order Corrections"; Rec."Sales Order Corrections")
                {
                }
                field("Posted Sales Order Corrections"; Rec."Posted Sales Order Corrections")
                {
                }
                field("Sales Distribution"; Rec."Sales Distribution")
                {
                }
                field("Reg. Inv. Restacking Nos."; Rec."Reg. Inv. Restacking Nos.")
                {
                }
                field("Process Chain Nos."; Rec."Process Chain Nos.")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37157 Pending removal - Moved to process chain';
                    ObsoleteTag = '26.1';
                }
                field("Order Proposal Nos."; Rec."Order Proposal Nos.")
                {
                }
                field("Delivery Distribution Nos."; Rec."Delivery Distribution Nos.")
                {
                }
                field("Logistic Corr. Nos."; Rec."Logistic Corr. Nos.")
                {
                }
                field("Posted Logistic Corr. Nos."; Rec."Posted Logistic Corr. Nos.")
                {
                }
                field("Freight List Nos."; Rec."Freight List Nos.")
                {
                }
                field("Registered Freight List Nos."; Rec."Registered Freight List Nos.")
                {
                }
                field("Collective Invoice Nos."; Rec."Collective Invoice Nos.")
                {
                }
                #region [scancheck]
                field("Scan Check Nos."; Rec."Scan Check Nos.")
                {
                }
                #endregion [scancheck]
                #region [restacking]
                field("Restacking Nos."; Rec."Restacking Nos.")
                {
                    ToolTip = 'Specifies the number-series for Restacking.';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#35781. Pending removal - Reason (will be removed in [30.0])';
                    ObsoleteTag = '28.0';
                }
                field("Restacking Scan Nos."; Rec."Restacking Scan Nos.")
                {
                    ToolTip = 'Specifies the number-series for Restacking Scan.';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#35781. Pending removal - Reason (will be removed in [30.0])';
                    ObsoleteTag = '28.0';
                }
                #endregion [restacking]
                #region [purch-order-split]
                field("Split Order Nos."; Rec."Split Order Nos.")
                {
                }
                #endregion [purch-order-split]
                #region [intercompany]
                field("IC Order Nos."; Rec."IC Order Nos.")
                {
                }
                #endregion
            }
            group(Dimensions)
            {
                Caption = 'Dimensions';
                field("Manage FN Dim on Item Category"; Rec."Manage FN Dim on Item Category")
                {
                }
                field(FDim1; Rec.FDim1)
                {
                }
                field(FDim2; Rec.FDim2)
                {
                }
                field(FDim3; Rec.FDim3)
                {
                }
                field(FDim4; Rec.FDim4)
                {
                }
                field(FDim5; Rec.FDim5)
                {
                }
                field(FDim6; Rec.FDim6)
                {
                }
                field(FDim7; Rec.FDim7)
                {
                }
                field(FDim8; Rec.FDim8)
                {
                }
                field(FDim9; Rec.FDim9)
                {
                }
                field(FDim10; Rec.FDim10)
                {
                }
            }
            group("Additional Modules")
            {
                Caption = 'Additional Modules';
                group("Advice / Ship Difference")
                {
                    Caption = 'Advice / Ship Difference';
                    field("Finish Advice automatically"; Rec."Finish Advice automatically")
                    {
                    }
                    field("Dif. AdviceGenB. Posting Group"; Rec."Dif. AdviceGenB. Posting Group")
                    {
                    }
                    field("Dif. Advice Reason Code"; Rec."Dif. Advice Reason Code")
                    {
                    }
                    field("Advice Qty.Diff.Type"; Rec."Advice Qty.Diff.Type")
                    {
                    }
                }
                group("Deficiency Management")
                {
                    Caption = 'Deficiency Management';
                    field("Deficiency Nos."; Rec."Deficiency Nos.")
                    {
                    }
                    field("Deficiency Templ. Nos."; Rec."Deficiency Tmplt Nos.")
                    {
                    }
                    field("Default Deficiency Account"; Rec."Default Deficiency Account")
                    {
                    }
                }
                #region [shadow-stock]
                group("Shadow Stock")
                {
                    Caption = 'Shadow Stock';
                    field("Pos.Adj.Shadow Posting Group"; Rec."Pos.Adj.Shadow Posting Group")
                    {
                    }
                    field("Neg.Adj.Shadow Posting Group"; Rec."Neg.Adj.Shadow Posting Group")
                    {
                    }
                    field("Transfer Shadow Posting Group"; Rec."Transfer Shadow Posting Group")
                    {
                    }
                    field("Pos.Adj.Shadow Inv.PostingGrp"; Rec."Pos.Adj.Shadow Inv.PostingGrp")
                    {
                    }
                    field("Neg.Adj.Shadow Inv.PostingGrp"; Rec."Neg.Adj.Shadow Inv.PostingGrp")
                    {
                    }
                    field("Transfer Shadow Inv.PostingGrp"; Rec."Transfer Shadow Inv.PostingGrp")
                    {
                    }
                }
                #endregion [shadow-stock]
                group("Price Management")
                {
                    Caption = 'Price Management';
                    field("Price Mgt Sales Price List"; Rec."Price Mgt Sales Price List")
                    {
                    }
                    field("Default Reduction Level"; Rec."Default Reduction Level")
                    {
                    }
                }
                group("BE-Code")
                {
                    Caption = 'BE-Code';
                    field("Create Barcodes with BE-Code"; Rec."Create Barcodes with BE-Code")
                    {
                    }
                }
                group(Consignment)
                {
                    Caption = 'Consignment';
                    field("Consignment Calculation"; Rec."Consignment Calculation")
                    {
                    }
                    field("Consignment Invoicing"; Rec."Consignment Invoicing")
                    {
                    }

                    group("Consignment Cleanup")
                    {
                        Caption = 'Consignment Cleanup';

                        field("Consignment Cleanup Type"; Rec."Consignment Cleanup Type")
                        {
                        }
                        field("Cons. Cleanup G/L Account No."; Rec."Cons. Cleanup G/L Account No.")
                        {
                            Enabled = Rec."Consignment Cleanup Type" = Rec."Consignment Cleanup Type"::"G/L Account Application";
                        }
                        field("Cons. Cleanup Paym. Meth. Code"; Rec."Cons. Cleanup Paym. Meth. Code")
                        {
                            Enabled = Rec."Consignment Cleanup Type" = Rec."Consignment Cleanup Type"::"Payment Method Application";
                        }
                        field("Post Cons. Cleanup Documents"; Rec."Post Cons. Cleanup Documents")
                        {
                        }
                    }
                }

                group("Currency planning")
                {
                    Caption = 'Currency planning';
                    field("Letter of Credits"; Rec."Letter of Credits")
                    {
                    }
                }
                group("Advanced Inventory Information")
                {
                    Caption = 'Advanced Inventory Information';
                    field("Advanced Invt Inf with Lots"; Rec."Advanced Invt Inf with Lots")
                    {
                    }
                }
                #region [Adjustment Adjustment for Transfer Shipment]
                group("Automatic Adjustment Transfer Shipment")
                {
                    Caption = 'Automatic Adjustment Transfer Shipment';
                    field("BET FN Aut. Adj. Reason Code"; Rec."BET FN Aut. Adj. Reason Code")
                    {
                    }
                }
                #endregion [Adjustment Adjustment for Transfer Shipment]
                group("Pull Back")
                {
                    Caption = 'Pull Back';

                    field("Skip Ret. Order for Vendor PB"; Rec."Skip Ret. Order for Vendor PB")
                    {
                    }
                }
            }
            group("Delete Old Data")
            {
                Caption = 'Delete Old Data';
                field("Delete Printjobs"; Rec."Delete Printjobs")
                {
                }
                field("Delete Picking Proposals"; Rec."Delete Picking Proposals")
                {
                }
                field("Delete Session Events"; Rec."Delete Session Events")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#35781 Pending removal - field unused (will be removed in version 30.0)';
                    ObsoleteTag = '28.0';
                    Visible = false;
                }
                field("Delete EDI Event Journals"; Rec."Delete EDI Event Journals")
                {
                }
                field("Allow Trans. Ship. Del. Before"; Rec."Allow Trans. Ship. Del. Before")
                {
                }
                field("Allow Trans. Rcpt. Del. Before"; Rec."Allow Trans. Rcpt. Del. Before")
                {
                }
                field("Allow Whse. Ship. Del. Before"; Rec."Allow Whse. Ship. Del. Before")
                {
                }
                field("Allow Whse. Rcpt. Del. Before"; Rec."Allow Whse. Rcpt. Del. Before")
                {
                }
                field("Allow Assembly Del. Before"; Rec."Allow Assembly Del. Before")
                {
                }
                field("Allow Phys. Invt. Mod. Before"; Rec."Allow Phys. Invt. Mod. Before")
                {
                }
                field("Allow Phys. Invt. Del. Before"; Rec."Allow Phys. Invt. Del. Before")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = false;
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
                action("Reorganize statistic tables")
                {
                    Caption = 'Reorganize statistic tables';
                    ToolTip = 'Reorganize statistic tables';
                    Image = StatisticsDocument;
                    RunObject = page "BET FN Reorganize Stats Tabs";
                }
                action("BE-Fashion Setup Guide")
                {
                    Caption = 'BE-terna Fashion Setup Guide';
                    ToolTip = 'BE-terna Fashion Setup Guide';
                    Image = Setup;
                    trigger OnAction()
                    var
                        BETFNFashionSetupWizard: Codeunit "BET FN Fashion Setup Wizard";
                    begin
                        BETFNFashionSetupWizard.OpenWizard(true);
                    end;
                }
                action("Edit Application Areas")
                {
                    Caption = 'Edit Application Areas';
                    ToolTip = 'Edit Application Areas';
                    Image = Worksheet;
                    RunObject = page "BET FN Edit Application Areas";
                }
            }
        }
        area(Navigation)
        {
            group(Documents)
            {
                Caption = 'Documents';
                action(FooterSetup)
                {
                    Caption = 'Footer Setup';
                    ToolTip = 'Footer Setup';
                    Image = EndingText;
                    RunObject = page "BET FN Document Foo Setup Lt";
                }
            }
            action("Contact Information")
            {
                Caption = 'Contact Information';
                ToolTip = 'Contact Information';
                Image = Addresses;
                RunObject = page "BET FN BE-Fashion Contact";
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("BE-Fashion Setup Guide_Promoted"; "BE-Fashion Setup Guide")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licence]
        BETFNLicenseCheckMgt.CheckLicense();

        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}

