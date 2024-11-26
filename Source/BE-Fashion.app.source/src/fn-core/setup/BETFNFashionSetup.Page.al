/// <summary>
/// [fn-core]
/// Modules: [scancheck] [restacking] [price-management] [core-data-creation] [inventory-valuation] [licence]
/// </summary>
page 5079200 "BET FN Fashion Setup"
{
    // BEDAV USC 25.10.12 Control "Non Def. Doc. Dim from System" entfernt
    // BEDAV USC 07.06.13 Felder "Use G/L Analysis View" und "Use Item Analysis View" eingebaut
    // [commission] Provisionsnummernserie
    // BEDAV BSF 11.03.2014 - OV neues Control "Order Proposal Nos."
    // 
    // FN WHS "Purch. Location Group" entfernt, da auf die Lagerorte verschoben
    // BEDAV THK 23.04.14 - "Posted Gratifications" eingeblendet
    // BEDAV FL 12.05.14 - Field "Company Start ID No. Series" --> Ausschließliche Verwendung in der Tabele 86000 (Automatische Anlage der Nr. Serien je Mandant)
    // BEDAV FL 26.09.14 Feld 99 "Non Gross Sales Price necess." --> wenn dieser Haken gesetzt ist, dann ist kein zwingender Lagerwert VK in Zugangsposten notwendig
    // BEDAV CLI 06.08.15 Feld 5079219 "Symb. Invalid Variants Matrix" hinzugefügt
    // BEDAV USC 14.10.15 Feld "Use Vendor Colours" entfernt
    // BEDAV USC 06.11.15 Feld "Purchase only allowed variants" entfernt
    // BEDAV FD 17.12.15 Felder 102..104 für Sanktionsverwaltung
    // BEDAV FD 18.12.15 Feld 105 eingeblendet "Default Reduction Level"
    // BEDAV ASH 160314 : Felder für Lagerkorrekturbeleg
    // BEDAV SF 15.03.16 Delete OLD Datas
    // BEDAV USC 05.04.16 nicht mehr benötigte Felder entfernt
    // Fashion CLI 07.04.16 neues Feld Prüfung Lagermitarbeiter
    // beterna DAN 27.10.17 Felder Nummernserie Umschichtung, Retourenlager
    // beterna DAN 09.11.17 Felder 800, 801 für Handling Kreditorenfarbe
    // beterna LS 05.06.2018 : Aktion Footer Setup
    // beterna CLI 02.11.18 #1117: Field 51 "Create Item from Description" added
    // beterna SKe 27.05.2019 - Felder strukturiert Einkauf/Verkauf/...
    // beterna CLI 09.07.2019 #1307 Initialisierung im OnOpenPage-Trigger ergänzt
    // beterna KWE 06.12.2019 - Fields "Allow Whse. Ship. Del. Before", "Allow Whse. Rcpt. Del. Before" added
    // beterna KWE 09.12.2019 - Fields "Allow Trans. Ship. Del. Before", "Allow Trans. Rcpt. Del. Before", "Allow Assembly Del. Before", "Allow Phys. Invt. Mod. Before", "Allow Phys. Invt. Del. Before" added

    ApplicationArea = All;
    Caption = 'BE-terna Fashion Setup';
    DataCaptionFields = "Key";
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "BET FN Fashion Setup";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Test Database"; Rec."Test Database")
                {
                    ToolTip = 'Specifies the Test Database.';
                }
                field("Test E-Mail Address"; Rec."Test E-Mail Address")
                {
                    ToolTip = 'Specifies the E-Mail Address that is used for testing.';
                }
                field("Default Distribution Option"; Rec."Default Distribution Option")
                {
                    ToolTip = 'Specifies the Default Distribution Option.';
                }
                field("Printjob One Piece One Line"; Rec."Printjob One Piece One Line")
                {
                    ToolTip = 'Specifies the Printjob One Piece One Line.';
                }
                field("Default Reduction Level"; Rec."Default Reduction Level")
                {
                    ToolTip = 'Specifies the Default Reduction Level.';
                }
                field("Assembly Order with Produc.Bom"; Rec."Assembly Order with Produc.Bom")
                {
                    ToolTip = 'Specifies if Assembly Order is used with Production Bom.';
                }
                field("Use FN Production Handling"; Rec."Use FN Production Handling")
                {
                    ToolTip = 'Specifies whether the Fashion Production Handling is used.';
                }
                field("Noti.LinkAddress Legal Details"; Rec."Noti.LinkAddress Legal Details")
                {
                    ToolTip = 'Specifies the Notification Link-Address for Legal Details.';
                }
                field("Calculation Type Shop Class"; Rec."Calculation Type Shop Class")
                {
                    ToolTip = 'Specifies the Calculation Type Shop Class.';
                }
                field("Shop Class Sales Period"; Rec."Shop Class Sales Period")
                {
                    ToolTip = 'Specifies the Shop Class Sales Period.';
                }
                field("Suppress Commit"; Rec."Suppress Commit")
                {
                    ToolTip = 'Specifies whether suppress commit should be checked.';
                }
            }
            group("Phys. Inventory")
            {
                Caption = 'Phys. Inventory';
                field("Gen. Bus. Posting Gr. P. Inv."; Rec."Gen. Bus. Posting Gr. P. Inv.")
                {
                    ToolTip = 'Specifies the General Business Posting Group for Physical Inventory Documents.';
                }
                field("Use Phys. Inventory Query"; Rec."Use Phys. Inventory Query")
                {
                    ToolTip = 'Specifies if the calculation in Physical Inventory Documents uses the BE-terna Fashion-query.';
                }
            }
            #region [inventory-valuation]
            group(InventoryValuation)
            {
                Caption = 'Inventory Valuation';
                field(InventoryValuationNos; Rec."Inventory Valuation Nos.")
                {
                    ToolTip = 'Specifies the Inventory Valuation Nos.';
                }
                field(RevaluationJournalTemplate; Rec."Revaluation Journal Template")
                {
                    ToolTip = 'Specifies the Revaluation Journal Template.';
                }
                field(GenBusPostingGroupReval; Rec."Gen. Bus. Posting Group Reval.")
                {
                    ToolTip = 'Specifies the Gen. Bus. Posting Group Reval.';
                }
            }
            #endregion [inventory-valuation]
            group(Posting)
            {
                Caption = 'Posting';
                field("PostWithemptGen.Bus.PosGr.allo"; Rec."PostWithemptGen.Bus.PosGr.allo")
                {
                    ToolTip = 'Specifies if posting with an empty General Business Posting Group is allowed.';
                }
                field(PostWithEmptVATBusPosGrAllowed; Rec.PostWithEmptVATBusPosGrAllowed)
                {
                    ToolTip = 'Specifies if posting with an empty VAT Business Posting Group is allowed.';
                }
                field("Non Gross Sales Price necess."; Rec."Non Gross Sales Price necess.")
                {
                    ToolTip = 'Specifies if a Gross Sales Price is not necessary.';
                }
            }
            group(View)
            {
                Caption = 'View';
                field("Symb. Invalid Variants Matrix"; Rec."Symb. Invalid Variants Matrix")
                {
                    ToolTip = 'Specifies the symbols used for invalid item variants in the matrix.';
                }
                field("Matrix View for non editable"; Rec."Matrix View for non editable")
                {
                    ToolTip = 'Specifies if the Matrix View is not editable.';
                }
            }
            group(Availability)
            {
                Caption = 'Availability';
                field("Cumulative Availability"; Rec."Cumulative Availability")
                {
                    ToolTip = 'Specifies if the availability calculation is cumulative.';
                }
                field("Availability with Assembly Ord"; Rec."Availability with Assembly Ord")
                {
                    ToolTip = 'Specifies whether the availability calculation takes Assembly Orders into account';
                }
                field("Availability with Prod.Orders"; Rec."Availability with Prod.Orders")
                {
                    ToolTip = 'Specifies whether the availability calculation takes Production Orders into account.';
                }
                field("Availability with Trans.Order"; Rec."Availability with Trans.Order")
                {
                    ToolTip = 'Specifies whether the availability calculation takes Transfer Orders into account';
                }
            }
            group(Logistics)
            {
                Caption = 'Logistics';
                field("Use FN Whse. Posting CODs"; Rec."Use FN Whse. Posting CODs")
                {
                    ToolTip = 'Specifies if the BE-terna Fashion posting codeunits will be used for warehouse receipt and shipment posting.';
                }
                field("Check Warehouse Employee"; Rec."Check Warehouse Employee")
                {
                    ToolTip = 'Specifies if Warehouse Employee will be checked.';
                }
                field("Central Warehouse Retail"; Rec."Central Warehouse Retail")
                {
                    ToolTip = 'Specifies the Location Code for the Central Warehouse (Retail).';
                }
                field("Central Warehouse Whole Sale"; Rec."Central Warehouse Whole Sale")
                {
                    ToolTip = 'Specifies the Location Code for the Central Warehouse (Whole Sale).';
                }
                field("Default Return Location"; Rec."Default Return Location")
                {
                    ToolTip = 'Specifies the Default Return Location Code.';
                }
                field("Complete Whse. Receipts"; Rec."Complete Whse. Receipts")
                {
                    ToolTip = 'Specifies if partly delivered Warehouse Receipts are deleted.';
                }
                field("Complete Whse. Shipment"; Rec."Complete Whse. Shipment")
                {
                    ToolTip = 'Specifies if partly delivered Warehouse Shipments are deleted.';
                }
                field("Init. Whse. Qty. to Ship"; Rec."Init. Whse. Qty. to Ship")
                {
                    ToolTip = 'Specifies if "Qty. to Ship." is initialised in warehouse shipments.';
                }
                field("Logistic Corr. PostingGroup"; Rec."Logistic Corr. PostingGroup")
                {
                    ToolTip = 'Specifies the Posting Group for Logistic Corrections.';
                }
                field("Logistic Corr. Reason Code"; Rec."Logistic Corr. Reason Code")
                {
                    ToolTip = 'Specifies the Reason Code for Logistic Corrections.';
                }
                field("Negativ Inventory allowed"; Rec."Negativ Inventory allowed")
                {
                    ToolTip = 'Specifies whether negative inventory is allowed for an item with item tracking (e.g. serial no. / lot no.).';
                }
                field("Skip manual whse event test"; Rec."Skip manual whse event test")
                {
                    ToolTip = 'Specifies whether it should be checked whether posting should be made with the be-terna fashion codeunit.';
                }
                group(Transfer)
                {
                    Caption = 'Transfer';
                    field("Post direct Transfer with FN"; Rec."Post direct Transfer with FN")
                    {
                        ToolTip = 'Specifies if direct transfers are posted using BE-terna Fashion posting methods.';
                    }
                    field("Gen. Bus. Posting Group Tr."; Rec."Gen. Bus. Posting Group Tr.")
                    {
                        ToolTip = 'Specifies the General Business Posting Group for Transfers.';
                    }
                    field("Complete Transfer Order"; Rec."Complete Transfer Order")
                    {
                        ToolTip = 'Specifies if complete Transfer Orders are used.';
                    }
                    field("Reduction realized by transfer"; Rec."Reduction realized by transfer")
                    {
                        ToolTip = 'Specifies if reductions are realized by posted transfer orders.';
                    }
                }
                group("Over-Receipt")
                {
                    Caption = 'Over-Receipt';
                    Visible = ShowOverReceiptFields;
                    Enabled = ShowOverReceiptFields;

                    field("Over-Receipt Percent Handling"; Rec."Over-Receipt Percent Handling")
                    {
                        ToolTip = 'Specifies the value of the Over-Receipt Percent Handling field.';
                    }
                    field("Max. Over-Receipt %"; Rec."Max. Over-Receipt %")
                    {
                        ToolTip = 'Specifies the value of the Maximum Over-Receipt % field.';
                        //Visible = Rec."Over-Receipt Percent Handling" = Rec."Over-Receipt Percent Handling"::Limited;
                        Enabled = Rec."Over-Receipt Percent Handling" = Rec."Over-Receipt Percent Handling"::Limited;
                    }
                    field("Allow O.-Rec. without Wh. Rec."; Rec."Allow O.-Rec. without Wh. Rec.")
                    {
                        ToolTip = 'Specifies the value of the Allow Over-Receipt without Whse. Rec. field.';
                    }
                    field("Under-Rec. Cancel Reason Code"; Rec."Under-Rec. Cancel Reason Code")
                    {
                        ToolTip = 'Specifies the value of the Under-Receipt Cancel Reason Code field.';
                    }
                }
            }
            group(Sales)
            {
                Caption = 'Sales';
                field("Retail Price Group"; Rec."Retail Price Group")
                {
                    ToolTip = 'Specifies the Retail Customer Price Group.';
                }
                field("Sales Preorder Order Type"; Rec."Sales Preorder Order Type")
                {
                    ToolTip = 'Specifies the Sales Preorder Order Type.';
                }
                field("Sales Reorder Order Type"; Rec."Sales Reorder Order Type")
                {
                    ToolTip = 'Specifies the Sales Reorder Order Type.';
                }
                field("Check Current Sales Season"; Rec."Check Current Sales Season")
                {
                    ToolTip = 'Specifies the Check Current Sales Season.';
                }
                #region [intercompany]
                field("IC Order Type (Sale)"; Rec."IC Order Type (Sale)")
                {
                    ToolTip = 'Specifies the Sales Order Type for Intercompany.';
                }
                #endregion
                field("Current Sales Season"; Rec."Current Sales Season")
                {
                    ToolTip = 'Specifies the Current Sales Season.';
                }
                field("Current Season Of Evaluation"; Rec."Current Season Of Evaluation")
                {
                    ToolTip = 'Specifies the Current Season Of Evaluation.';
                }
                field("Filter empty lines (Sales)"; Rec."Filter empty lines (Sales)")
                {
                    ToolTip = 'Specifies if empty lines are filtered (Sales).';
                }
                field("Sales Price per Shipment Date"; Rec."Sales Price per Shipment Date")
                {
                    ToolTip = 'Specifies if the Sales Price in Sales Orders is calculated by using the Shipment Date of the current Sales Line.';
                }
                field("Use Calendar for Sale"; Rec."Use Calendar for Sale")
                {
                    ToolTip = 'Specifies if the Calendar is used for Sale.';
                }
                field("Centr. Whse. Def. Loc. In SO"; Rec."Centr. Whse. Def. Loc. In SO")
                {
                    ToolTip = 'Specifies the default Location Code for Sales Orders.';
                }
                field("Default Rounded Price Code"; Rec."Default Rounded Price Code")
                {
                    ToolTip = 'Specifies the default Default Rounded Price Code.';
                }
                field("Img Attachment Type (Sales)"; Rec."Img Attachment Type (Sales)")
                {
                    ToolTip = 'Specifies the attachment type for external documents that is beeing used when taking a picture based on a sales document.';
                }
                field("Consider Returns in Sales Entries to Replenish"; Rec."CsdrRets in SalesEntrsToRplnsh")
                {
                    ToolTip = 'Specifies if returns will be considered in "Sales Entries to Replenish".';
                }
                field("Overwrite ExtDocNo on SlsHdr"; Rec."Overwrite ExtDocNo on SlsHdr")
                {
                    ToolTip = 'Specifies if Warehouse Shipment posting will overwrite External Document No. on Sales Order.';
                }
                group("Mandatory Fields")
                {
                    Caption = 'Mandatory Fields';
                    field("Use Order Type (Variable) Sal."; Rec."Use Order Type (Variable) Sal.")
                    {
                        ToolTip = 'Specifies if Order Type (Variable) is mandatory.';
                    }
                    field("Check Sales Doc. Ret. Reason"; Rec."Check Sales Doc. Ret. Reason")
                    {
                        ToolTip = 'Specifies if the Return Reason Codes in Sales Documents will be checked.';
                    }
                    field("Check Sales Doc. Unit Price"; Rec."Check Sales Doc. Unit Price")
                    {
                        ToolTip = 'Specifies if Unit Prices in Sales Documents will be checked.';
                    }
                    field("Check Whse. Ship. Status"; Rec."Check Whse. Ship. Status")
                    {
                        ToolTip = 'Specifies if Warehouse Shipments will be automatically released before posting.';
                    }
                    field("Check Whse. Ship Ship. Agent"; Rec."Check Whse. Ship Ship. Agent")
                    {
                        ToolTip = 'Specifies if a shipping agent code will be mandatory in a warehouse shipment.';
                    }
                }
            }
            group(Purchase)
            {
                Caption = 'Purchase';
                field("Purch. Preorder Order Type"; Rec."Purch. Preorder Order Type")
                {
                    ToolTip = 'Specifies the Purch. Preorder Order Type.';
                }
                field("Purch. Reorder Order Type"; Rec."Purch. Reorder Order Type")
                {
                    ToolTip = 'Specifies the Purch. Reorder Order Type.';
                }
                #region [intercompany]
                field("IC Order Type (Purchase)"; Rec."IC Order Type (Purchase)")
                {
                    ToolTip = 'Specifies the Purchase Order Type for Intercompany.';
                }
                #endregion
                field("Current Purchase Season"; Rec."Current Purchase Season")
                {
                    ToolTip = 'Specifies the Current Purchase Season.';
                }
                field("Filter empty lines (Purchase)"; Rec."Filter empty lines (Purchase)")
                {
                    ToolTip = 'Specifies if empty lines are filtered (Purchase).';
                }
                field("Use Calendar for Purchase"; Rec."Use Calendar for Purchase")
                {
                    ToolTip = 'Specifies if Calendar is used for Purchase.';
                    Visible = false; // currently deprec. in purchase line
                }
                field("Img Attachment Type (Purchase)"; Rec."Img Attachment Type (Purchase)")
                {
                    ToolTip = 'Specifies the attachment type for external documents that is beeing used when taking a picture based on a purchase document.';
                }
                group(Control5079318)
                {
                    Caption = 'Mandatory Fields';
                    field("Use Order Type (Variable) Pur."; Rec."Use Order Type (Variable) Pur.")
                    {
                        ToolTip = 'Specifies if Order Type (Variable) is used.';
                        Visible = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#34316 Pending removal - field will be removed in the future.';
                        ObsoleteTag = '25.1';
                    }
                    field("Check PO Exp. Rec. Date"; Rec."Check PO Exp. Rec. Date")
                    {
                        ToolTip = 'Specifies if Expected Receipt Date is mandatory in Purchase Orders.';
                    }
                    field("Check PO Order Date"; Rec."Check PO Order Date")
                    {
                        ToolTip = 'Specifies if Order Date is mandatory in Purchase Orders.';
                    }
                    field("Check Purch Doc. Ret. Reason"; Rec."Check Purch Doc. Ret. Reason")
                    {
                        ToolTip = 'Specifies if Return Reason Code is mandatory in Purchase Documents.';
                    }
                }
            }
            group(Retail)
            {
                Caption = 'Retail';
                field(PullBackNos; Rec."Pull Back Nos.")
                {
                    ToolTip = 'Specifies the Pullback Nos.';
                }
                field(RestackingNos; Rec."Restacking Nos.")
                {
                    ToolTip = 'Specifies the Restacking Nos.';
                }
                field(RestackingScanNos; Rec."Restacking Scan Nos.")
                {
                    ToolTip = 'Specifies the Restacking Scan Nos.';
                }
                field(RestDefaultMaxQtyToLoc; Rec."Rest. default Max. Qty. To-Loc")
                {
                    ToolTip = 'Specifies the Restacking Default Max. Qty. To-Loc.';
                }
            }
            group(Masterdata)
            {
                Caption = 'Masterdata';
                field("Use FN Item Variant"; Rec."Use FN Item Variant")
                {
                    ToolTip = 'Specifies if the BE-terna Fashion Item Variant is used. Each item variant represents a unique combination of a size run, size and colour';
                }
                field("Division used"; Rec."Division used")
                {
                    ToolTip = 'Specifies if divisions are used in the master data.';
                }
                field("Main Waregroups used"; Rec."Main Waregroups used")
                {
                    ToolTip = 'Specifies if Main Waregroups are used in the master data.';
                }
                field("Use Item Category"; Rec."Use Item Category")
                {
                    ToolTip = 'Specifies if Item Categories are used in the master data.';
                }
                field("Brands used"; Rec."Brands used")
                {
                    ToolTip = 'Specifies if brands are used in the master data.';
                }
                field("Default Colour"; Rec."Default Colour")
                {
                    ToolTip = 'Specifies the default Colour Code.';
                }
                field("Use Colour Seasons"; Rec."Use Colour Seasons")
                {
                    ToolTip = 'Specifies if Colour Seasons are used in the master data.';
                }
                field("Use Vendor Colour as Internal"; Rec."Use Vendor Colour as Internal")
                {
                    ToolTip = 'Specifies if Vendor Colours are used as internal colours.';
                }
                field("Source for Colour Description"; Rec."Source for Colour Description")
                {
                    ToolTip = 'Specifies the Source for the Colour Description.';
                }
                field("Save Serial-No.-Info-Record"; Rec."Save Serial-No.-Info-Record")
                {
                    ToolTip = 'Specifies "Save Serial-No.-Info-Record".';
                }
                field("Save Lot-No.-Info-Record"; Rec."Save Lot-No.-Info-Record")
                {
                    ToolTip = 'Specifies "Save Lot-No.-Info-Record".';
                }
                field("Create EAN card automaticly"; Rec."Create EAN card automaticly")
                {
                    ToolTip = 'Specifies if EAN-codes will be automatically created.';
                }
                field("Single Ident Allowed"; Rec."Single Ident Allowed")
                {
                    ToolTip = 'Specifies if Single Idents are allowed.';
                }
                field("Check Identcard existing"; Rec."Check Identcard existing")
                {
                    ToolTip = 'Specifies whether it should be checked whether an Identcard exists.';
                }
                field("Disable Reservation"; Rec."Disable Reservation")
                {
                    ToolTip = 'Specifies if Reservation is disabled.';
                }
                field("Use Item No. 2 in Reports"; Rec."Use Item No. 2 in Reports")
                {
                    ToolTip = 'Specifies if Item No. 2 is used instead of Item No. in Reports.';
                }
                field("Item Picture Level"; Rec."Item Picture Level")
                {
                    ToolTip = 'Specifies to which table the Item images are assigned. The corresponding factbox is displayed on the documents.';
                }
                group("Item Creation from Purchase Order")
                {
                    Caption = 'Item Creation from Purchase Order';
                    field("Item Creation Purchase Prices"; Rec."Item Creation Purchase Price")
                    {
                        ToolTip = 'Specifies which price list is used when an item is created from a purchase order.';
                    }
                    field("Item Creation Sales Prices"; Rec."Item Creation Sales Price")
                    {
                        ToolTip = 'Specifies which price list is used when an item is created from a purchase order.';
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
                    ToolTip = 'Specifies the Tracking Code Group Ident.';
                }
                field("Group Ident Nos."; Rec."Group Ident Nos.")
                {
                    ToolTip = 'Specifies the Group Ident number-series.';
                }
                field("Tracking Code Single Ident"; Rec."Tracking Code Single Ident")
                {
                    ToolTip = 'Specifies the Tracking Code Single Ident.';
                }
                field("Single Ident Nos."; Rec."Single Ident Nos.")
                {
                    ToolTip = 'Specifies the Single Ident number-series.';
                }
                field("EAN Codes"; Rec."EAN Codes")
                {
                    ToolTip = 'Specifies the EAN-Codes.';
                }
                field(Productplanning; Rec.Productplanning)
                {
                    ToolTip = 'Specifies the number-series for Productplanning.';
                }
                field("Consignment Invoices"; Rec."Consignment Invoices")
                {
                    ToolTip = 'Specifies the number-series for consignment Invoices.';
                }
                field("Whole Sale Price List"; Rec."Whole Sale Price List")
                {
                    ToolTip = 'Specifies the number-series for Whole Sale Price Lists.';
                }
                field(Replenishments; Rec.Replenishments)
                {
                    ToolTip = 'Specifies the number-series for Replenishments.';
                }
                field(Packages; Rec.Packages)
                {
                    ToolTip = 'Specifies the number-series for Packages.';
                }
                field("Package Scans"; Rec."Package Scan Nos.")
                {
                    ToolTip = 'Specifies the number-series for Package Scans.';
                }
                field("NOS Proposal"; Rec."NOS Proposal")
                {
                    ToolTip = 'Specifies the number-series for NOS Proposals.';
                }
                field(Bundle; Rec.Bundle)
                {
                    ToolTip = 'Specifies the number-series for Bundles.';
                }
                field(Advices; Rec.Advices)
                {
                    ToolTip = 'Specifies the number-series for Advices.';
                }
                field("Posted Advice Nos."; Rec."Posted Advice Nos.")
                {
                    ToolTip = 'Specifies the number-series for Posted Advices.';
                }
                field("Receipt Book"; Rec."Receipt Book")
                {
                    ToolTip = 'Specifies the number-series for Receipt Books.';
                }
                field(Distributions; Rec.Distributions)
                {
                    ToolTip = 'Specifies the number-series for Distributions.';
                }
                field("Retail Price Reductions"; Rec."Retail Price Reductions")
                {
                    ToolTip = 'Specifies the number-series for Retail Price Reductions.';
                }
                field("Posted Retail Price Reductions"; Rec."Posted Retail Price Reductions")
                {
                    ToolTip = 'Specifies the number-series for Posted Retail Price Reductions.';
                }
                field(Gratifications; Rec.Gratifications)
                {
                    ToolTip = 'Specifies the number-series for Gratifications.';
                }
                field("Posted Gratifications"; Rec."Posted Gratifications")
                {
                    ToolTip = 'Specifies the number-series for Posted Gratifications.';
                }
                field(Stocktakings; Rec.Stocktakings)
                {
                    ToolTip = 'Specifies the number-series for Stocktakings.';
                }
                field("Stocktaking Bin Check"; Rec."Stocktaking Bin Check")
                {
                    ToolTip = 'Specifies the number-series for Stocktaking Bin Check.';
                }
                field("Label Print Job Nos."; Rec."Label Print Job Nos.")
                {
                    ToolTip = 'Specifies the number-series for Printjobs.';
                }
                field(Allocations; Rec.Allocations)
                {
                    ToolTip = 'Specifies the number-series for Picking Proposals.';
                }
                field("Sales Order Corrections"; Rec."Sales Order Corrections")
                {
                    ToolTip = 'Specifies the number-series for Sales Order Corrections.';
                }
                field("Posted Sales Order Corrections"; Rec."Posted Sales Order Corrections")
                {
                    ToolTip = 'Specifies the number-series for Posted Sales Order Corrections.';
                }
                field("Sales Distribution"; Rec."Sales Distribution")
                {
                    ToolTip = 'Specifies the number-series for Sales Distributions.';
                }
                field(Redistribution; Rec.Redistribution)
                {
                    ToolTip = 'Specifies the number-series for Redistributions.';
                    ObsoleteState = Pending;
                    ObsoleteTag = '25.0';
                    ObsoleteReason = '#33434 Field will be removed, because of usage.';
                    Visible = false;
                }
                field("Reg. Inv. Restacking Nos."; Rec."Reg. Inv. Restacking Nos.")
                {
                    ToolTip = 'Specifies the number-series for Reg. Inv. Restackings.';
                }
                field("Process Chain Nos."; Rec."Process Chain Nos.")
                {
                    ToolTip = 'Specifies the number-series for Process Chains.';
                }
                field("Order Proposal Nos."; Rec."Order Proposal Nos.")
                {
                    ToolTip = 'Specifies the number-series for Order Proposals.';
                }
                field("Delivery Distribution Nos."; Rec."Delivery Distribution Nos.")
                {
                    ToolTip = 'Specifies the number-series for Delivery Distributions.';
                }
                field("Logistic Corr. Nos."; Rec."Logistic Corr. Nos.")
                {
                    ToolTip = 'Specifies the number-series for Logistic Corrections.';
                }
                field("Posted Logistic Corr. Nos."; Rec."Posted Logistic Corr. Nos.")
                {
                    ToolTip = 'Specifies the number-series for Posted Logistic Corrections.';
                }
                field("Freight List Nos."; Rec."Freight List Nos.")
                {
                    ToolTip = 'Specifies the number-series for Freight Lists.';
                }
                field("Registered Freight List Nos."; Rec."Registered Freight List Nos.")
                {
                    ToolTip = 'Specifies the number-series for Registered Freight Lists.';
                }
                field("Collective Invoice Nos."; Rec."Collective Invoice Nos.")
                {
                    ToolTip = 'Specifies the number-series for Collective Invoices.';
                }
                #region [scancheck]
                field("Scan Check Nos."; Rec."Scan Check Nos.")
                {
                    ToolTip = 'Specifies the number-series for Scan Check.';
                }
                #endregion [scancheck]
                #region [restacking]
                field("Restacking Nos."; Rec."Restacking Nos.")
                {
                    ToolTip = 'Specifies the number-series for Restacking.';
                }
                field("Restacking Scan Nos."; Rec."Restacking Scan Nos.")
                {
                    ToolTip = 'Specifies the number-series for Restacking Scan.';
                }
                #endregion [restacking]
                #region [purch-order-split]
                field("Split Order Nos."; Rec."Split Order Nos.")
                {
                    ToolTip = 'Specifies a separate number-series for purchase split orders. Leave this field empty to use standard numbering of split orders (PurchaseOrderNo+1, PurchaseOrderNo+2 etc.)';
                }
                #endregion [purch-order-split]
                #region [intercompany]
                field("IC Order Nos."; Rec."IC Order Nos.")
                {
                    ToolTip = 'Specifies the IC Order Numberseries.';
                }
                #endregion
            }
            group(Dimensions)
            {
                Caption = 'Dimensions';
                field(FDim1; Rec.FDim1)
                {
                    ToolTip = 'Specifies the Fashion Dimension 1.';
                }
                field(FDim2; Rec.FDim2)
                {
                    ToolTip = 'Specifies the Fashion Dimension 2.';
                }
                field(FDim3; Rec.FDim3)
                {
                    ToolTip = 'Specifies the Fashion Dimension 3.';
                }
                field(FDim4; Rec.FDim4)
                {
                    ToolTip = 'Specifies the Fashion Dimension 4.';
                }
                field(FDim5; Rec.FDim5)
                {
                    ToolTip = 'Specifies the Fashion Dimension 5.';
                }
                field(FDim6; Rec.FDim6)
                {
                    ToolTip = 'Specifies the Fashion Dimension 6.';
                }
                field(FDim7; Rec.FDim7)
                {
                    ToolTip = 'Specifies the Fashion Dimension 7.';
                }
                field(FDim8; Rec.FDim8)
                {
                    ToolTip = 'Specifies the Fashion Dimension 8.';
                }
                field(FDim9; Rec.FDim9)
                {
                    ToolTip = 'Specifies the Fashion Dimension 9.';
                }
                field(FDim10; Rec.FDim10)
                {
                    ToolTip = 'Specifies the Fashion Dimension 10.';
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
                        ToolTip = 'Specifies if advices will be finished automatically.';
                    }
                    field("Dif. AdviceGenB. Posting Group"; Rec."Dif. AdviceGenB. Posting Group")
                    {
                        ToolTip = 'Specifies the General Business Posting Group that is used for posting differences from advices.';
                    }
                    field("Dif. Advice Reason Code"; Rec."Dif. Advice Reason Code")
                    {
                        ToolTip = 'Specifies the Reason Code that is used for posting differences from advices.';
                    }
                    field("Advice Qty.Diff.Type"; Rec."Advice Qty.Diff.Type")
                    {
                        ToolTip = 'Specifies how differences from advices should be posted.';
                    }
                }
                group("Deficiency Management")
                {
                    Caption = 'Deficiency Management';
                    field("Deficiency Nos."; Rec."Deficiency Nos.")
                    {
                        ToolTip = 'Specifies the number-series for Deficiencies .';
                    }
                    field("Deficiency Templ. Nos."; Rec."Deficiency Tmplt Nos.")
                    {
                        ToolTip = 'Specifies the number-series for Deficiency Templates.';
                    }
                    field("Default Deficiency Account"; Rec."Default Deficiency Account")
                    {
                        ToolTip = 'Specifies the Default Deficiency Account.';
                    }
                }
                #region [shadow-stock]
                group("Shadow Stock")
                {
                    Caption = 'Shadow Stock';
                    field("Pos.Adj.Shadow Posting Group"; Rec."Pos.Adj.Shadow Posting Group")
                    {
                        ToolTip = 'Specifies the Pos.Adj.Shadow Posting Group.';
                    }
                    field("Neg.Adj.Shadow Posting Group"; Rec."Neg.Adj.Shadow Posting Group")
                    {
                        ToolTip = 'Specifies the Neg.Adj.Shadow Posting Group.';
                    }
                    field("Transfer Shadow Posting Group"; Rec."Transfer Shadow Posting Group")
                    {
                        ToolTip = 'Specifies the Transfer Shadow Posting Group.';
                    }
                    field("Pos.Adj.Shadow Inv.PostingGrp"; Rec."Pos.Adj.Shadow Inv.PostingGrp")
                    {
                        ToolTip = 'Specifies the Pos.Adj.Shadow Inv.PostingGrp.';
                    }
                    field("Neg.Adj.Shadow Inv.PostingGrp"; Rec."Neg.Adj.Shadow Inv.PostingGrp")
                    {
                        ToolTip = 'Specifies the Neg.Adj.Shadow Inv.PostingGrp.';
                    }
                    field("Transfer Shadow Inv.PostingGrp"; Rec."Transfer Shadow Inv.PostingGrp")
                    {
                        ToolTip = 'Specifies the Transfer Shadow Inv.PostingGrp.';
                    }
                }
                #endregion [shadow-stock]
                group("Price Management")
                {
                    Caption = 'Price Management';
                    field("Price Mgt Sales Price List"; Rec."Price Mgt Sales Price List")
                    {
                        ToolTip = 'Specifies which price list is used for new sales prices by the price management.';
                    }
                    field("Use Price Notif. Entry"; Rec."Use Price Notif. Entry")
                    {
                        ToolTip = 'Use new Price Notification Entry table and pages instead of Price Mgt. Location';
                        ObsoleteState = Pending;
                        ObsoleteReason = '#31289 - Will be removed in the future';
                        ObsoleteTag = '24.0';
                        Enabled = UsePriceNotifEntryEnabled;

                        trigger OnValidate()
                        begin
                            if Rec."Use Price Notif. Entry" then
                                UsePriceNotifEntryEnabled := false;
                        end;
                    }
                }
                group(Migration)
                {
                    Caption = 'Migration';
                    Visible = false;
                    Editable = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Pending removal - group unused';
                    ObsoleteTag = '23.0';
                }
                group("BE-Code")
                {
                    Caption = 'BE-Code';
                    field("Create Barcodes with BE-Code"; Rec."Create Barcodes with BE-Code")
                    {
                        ToolTip = 'Specifies whether Barcodes are generated with the BE-Code App.';
                    }
                }
                group(Consignment)
                {
                    Caption = 'Consignment';
                    field("Consignment Calculation"; Rec."Consignment Calculation")
                    {
                        ToolTip = 'Specifies consignment calculation.';
                    }
                    field("Advanced Consignment Handling"; Rec."Advanced Consignment Handling")
                    {
                        ToolTip = 'Specifies if advanced consignment handling should be used.';
                        ObsoleteState = Pending;
                        ObsoleteReason = '#31289 - Will be removed in the future.';
                        ObsoleteTag = '24.0';
                    }
                    field("Consignment Invoicing"; Rec."Consignment Invoicing")
                    {
                        ToolTip = 'Specifies consignment invoicing.';
                    }
                }
                group("Advanced Inventory Information")
                {
                    Caption = 'Advanced Inventory Information';
                    field("Advanced Invt Inf with Lots"; Rec."Advanced Invt Inf with Lots")
                    {
                        ToolTip = 'Specifies if Lot Nos. will be shown in the Advanced Inventory Information.';
                    }
                }
            }
            group("Delete Old Data")
            {
                Caption = 'Delete Old Data';
                field("Delete Printjobs"; Rec."Delete Printjobs")
                {
                    ToolTip = 'Specifies if old printjobs should be deleted.';
                }
                field("Delete Picking Proposals"; Rec."Delete Picking Proposals")
                {
                    ToolTip = 'Specifies if old Picking Proposals should be deleted.';
                }
                field("Delete Session Events"; Rec."Delete Session Events")
                {
                    ToolTip = 'Specifies if old Session Events should be deleted.';
                }
                field("Delete EDI Event Journals"; Rec."Delete EDI Event Journals")
                {
                    ToolTip = 'Specifies if old EDI Event Journals should be deleted.';
                }
                field("Allow Trans. Ship. Del. Before"; Rec."Allow Trans. Ship. Del. Before")
                {
                    ToolTip = 'Specifies if a document with a posting date before the defined date can be deleted.';
                }
                field("Allow Trans. Rcpt. Del. Before"; Rec."Allow Trans. Rcpt. Del. Before")
                {
                    ToolTip = 'Specifies if a document with a posting date before the defined date can be deleted.';
                }
                field("Allow Whse. Ship. Del. Before"; Rec."Allow Whse. Ship. Del. Before")
                {
                    ToolTip = 'Specifies if a document with a posting date before the defined date can be deleted.';
                }
                field("Allow Whse. Rcpt. Del. Before"; Rec."Allow Whse. Rcpt. Del. Before")
                {
                    ToolTip = 'Specifies if a document with a posting date before the defined date can be deleted.';
                }
                field("Allow Assembly Del. Before"; Rec."Allow Assembly Del. Before")
                {
                    ToolTip = 'Specifies if a document with a posting date before the defined date can be deleted.';
                }
                field("Allow Phys. Invt. Mod. Before"; Rec."Allow Phys. Invt. Mod. Before")
                {
                    ToolTip = 'Specifies if a document with a posting date before the defined date can be deleted.';
                }
                field("Allow Phys. Invt. Del. Before"; Rec."Allow Phys. Invt. Del. Before")
                {
                    ToolTip = 'Specifies if a document with a posting date before the defined date can be deleted.';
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
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        // [licence]
        BETFNLicenseCheckMgt.CheckLicense();

        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;

        // [price-management]
#pragma warning disable AL0432
        UsePriceNotifEntryEnabled := not Rec."Use Price Notif. Entry";
#pragma warning restore AL0432
        ShowOverReceiptFields := BETFNFeatureKeyMgt.IsCronusOverReceiptHandlingEnabled();
    end;

    var
        UsePriceNotifEntryEnabled: Boolean;
        ShowOverReceiptFields: Boolean;
}

