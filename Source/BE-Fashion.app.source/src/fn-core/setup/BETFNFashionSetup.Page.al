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
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Test Database"; Rec."Test Database")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Test Database.';
                }
                field("Test E-Mail Address"; Rec."Test E-Mail Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the E-Mail Address that is used for testing.';
                }
                field("Default Distribution Option"; Rec."Default Distribution Option")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Default Distribution Option.';
                }
                field("Printjob One Piece One Line"; Rec."Printjob One Piece One Line")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Printjob One Piece One Line.';
                }
                field("Default Reduction Level"; Rec."Default Reduction Level")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Default Reduction Level.';
                }
                field("Assembly Order with Produc.Bom"; Rec."Assembly Order with Produc.Bom")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Assembly Order is used with Production Bom.';
                }
                field("Noti.LinkAddress Legal Details"; Rec."Noti.LinkAddress Legal Details")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Notification Link-Address for Legal Details.';
                }
                field("Calculation Type Shop Class"; Rec."Calculation Type Shop Class")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Type Shop Class.';
                }
                field("Shop Class Sales Period"; Rec."Shop Class Sales Period")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shop Class Sales Period.';
                }
            }
            group("Phys. Inventory")
            {
                Caption = 'Phys. Inventory';
                field("Gen. Bus. Posting Gr. P. Inv."; Rec."Gen. Bus. Posting Gr. P. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the General Business Posting Group for Physical Inventory Documents.';
                }
                field("Use Phys. Inventory Query"; Rec."Use Phys. Inventory Query")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the calculation in Physical Inventory Documents uses the BE-terna Fashion-query.';
                }
            }
            #region [inventory-valuation]
            group(InventoryValuation)
            {
                Caption = 'Inventory Valuation';
                field(InventoryValuationNos; Rec."Inventory Valuation Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Inventory Valuation Nos.';
                }
                field(RevaluationJournalTemplate; Rec."Revaluation Journal Template")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Revaluation Journal Template.';
                }
                field(GenBusPostingGroupReval; Rec."Gen. Bus. Posting Group Reval.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Gen. Bus. Posting Group Reval.';
                }
            }
            #endregion [inventory-valuation]
            group(Posting)
            {
                Caption = 'Posting';
                field("PostWithemptGen.Bus.PosGr.allo"; Rec."PostWithemptGen.Bus.PosGr.allo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if posting with an empty General Business Posting Group is allowed.';
                }
                field(PostWithEmptVATBusPosGrAllowed; Rec.PostWithEmptVATBusPosGrAllowed)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if posting with an empty VAT Business Posting Group is allowed.';
                }
                field("Non Gross Sales Price necess."; Rec."Non Gross Sales Price necess.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a Gross Sales Price is not necessary.';
                }
            }
            group(View)
            {
                Caption = 'View';
                field("Symb. Invalid Variants Matrix"; Rec."Symb. Invalid Variants Matrix")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the symbols used for invalid item variants in the matrix.';
                }
                field("Matrix View for non editable"; Rec."Matrix View for non editable")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Matrix View is not editable.';
                }
            }
            group(Availability)
            {
                Caption = 'Availability';
                field("Cumulative Availability"; Rec."Cumulative Availability")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the availability calculation is cumulative.';
                }
                field("Availability with Assembly Ord"; Rec."Availability with Assembly Ord")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies whether the availability calculation takes Assembly Orders into account';
                }
                field("Availability with Prod.Orders"; Rec."Availability with Prod.Orders")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies whether the availability calculation takes Production Orders into account.';
                }
                field("Availability with Trans.Order"; Rec."Availability with Trans.Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies whether the availability calculation takes Transfer Orders into account';
                }
            }
            group(Logistics)
            {
                Caption = 'Logistics';
                field("Use FN Whse. Posting CODs"; Rec."Use FN Whse. Posting CODs")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the BE-terna Fashion posting codeunits will be used for warehouse receipt and shipment posting.';
                }
                field("Check Warehouse Employee"; Rec."Check Warehouse Employee")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Warehouse Employee will be checked.';
                }
                field("Central Warehouse Retail"; Rec."Central Warehouse Retail")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code for the Central Warehouse (Retail).';
                }
                field("Central Warehouse Whole Sale"; Rec."Central Warehouse Whole Sale")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code for the Central Warehouse (Whole Sale).';
                }
                field("Default Return Location"; Rec."Default Return Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Default Return Location Code.';
                }
                field("Complete Whse. Receipts"; Rec."Complete Whse. Receipts")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if partly delivered Warehouse Receipts are deleted.';
                }
                field("Complete Whse. Shipment"; Rec."Complete Whse. Shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if partly delivered Warehouse Shipments are deleted.';
                }
                field("Init. Whse. Qty. to Ship"; Rec."Init. Whse. Qty. to Ship")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if "Qty. to Ship." is initialised in warehouse shipments.';
                }
                field("Logistic Corr. PostingGroup"; Rec."Logistic Corr. PostingGroup")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Group for Logistic Corrections.';
                }
                field("Logistic Corr. Reason Code"; Rec."Logistic Corr. Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reason Code for Logistic Corrections.';
                }
                field("Negativ Inventory allowed"; Rec."Negativ Inventory allowed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies whether negative inventory is allowed for an item with item tracking (e.g. serial no. / lot no.).';
                }
                group(Transfer)
                {
                    Caption = 'Transfer';
                    field("Post direct Transfer with FN"; Rec."Post direct Transfer with FN")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if direct transfers are posted using BE-terna Fashion posting methods.';
                    }
                    field("Gen. Bus. Posting Group Tr."; Rec."Gen. Bus. Posting Group Tr.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the General Business Posting Group for Transfers.';
                    }
                    field("Complete Transfer Order"; Rec."Complete Transfer Order")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if complete Transfer Orders are used.';
                    }
                    field("Reduction realized by transfer"; Rec."Reduction realized by transfer")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if reductions are realized by posted transfer orders.';
                    }
                }
            }
            group(Sales)
            {
                Caption = 'Sales';
                field("Retail Price Group"; Rec."Retail Price Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Retail Customer Price Group.';
                }
                field("Sales Preorder Order Type"; Rec."Sales Preorder Order Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Preorder Order Type.';
                }
                field("Sales Reorder Order Type"; Rec."Sales Reorder Order Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Reorder Order Type.';
                }
                field("Current Sales Season"; Rec."Current Sales Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Current Sales Season.';
                }
                field("Current Season Of Evaluation"; Rec."Current Season Of Evaluation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Current Season Of Evaluation.';
                }
                field("Filter empty lines (Sales)"; Rec."Filter empty lines (Sales)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if empty lines are filtered (Sales).';
                }
                field("Sales Price per Shipment Date"; Rec."Sales Price per Shipment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the Sales Price in Sales Orders is calculated by using the Shipment Date of the current Sales Line.';
                }
                field("Use Calendar for Sale"; Rec."Use Calendar for Sale")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Calendar is used for Sale.';
                }
                field("Centr. Whse. Def. Loc. In SO"; Rec."Centr. Whse. Def. Loc. In SO")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Location Code for Sales Orders.';
                }
                field("Default Rounded Price Code"; Rec."Default Rounded Price Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Default Rounded Price Code.';
                }
                field("Img Attachment Type (Sales)"; Rec."Img Attachment Type (Sales)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the attachment type for external documents that is beeing used when taking a picture based on a sales document.';
                }
                field("Consider Returns in Sales Entries to Replenish"; Rec."CsdrRets in SalesEntrsToRplnsh")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if returns will be considered in "Sales Entries to Replenish".';
                }
                group("Mandatory Fields")
                {
                    Caption = 'Mandatory Fields';
                    field("Use Order Type (Variable) Sal."; Rec."Use Order Type (Variable) Sal.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if Order Type (Variable) is mandatory.';
                    }
                    field("Check Sales Doc. Ret. Reason"; Rec."Check Sales Doc. Ret. Reason")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the Return Reason Codes in Sales Documents will be checked.';
                    }
                    field("Check Sales Doc. Unit Price"; Rec."Check Sales Doc. Unit Price")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if Unit Prices in Sales Documents will be checked.';
                    }
                    field("Check Whse. Ship. Status"; Rec."Check Whse. Ship. Status")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies if Warehouse Shipments will be automatically released before posting.';
                    }
                    field("Check Whse. Ship Ship. Agent"; Rec."Check Whse. Ship Ship. Agent")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies if a shipping agent code will be mandatory in a warehouse shipment.';
                    }
                }
            }
            group(Purchase)
            {
                Caption = 'Purchase';
                field("Purch. Preorder Order Type"; Rec."Purch. Preorder Order Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Preorder Order Type.';
                }
                field("Purch. Reorder Order Type"; Rec."Purch. Reorder Order Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Reorder Order Type.';
                }
                field("Current Purchase Season"; Rec."Current Purchase Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Current Purchase Season.';
                }
                field("Filter empty lines (Purchase)"; Rec."Filter empty lines (Purchase)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if empty lines are filtered (Purchase).';
                }
                field("Use Calendar for Purchase"; Rec."Use Calendar for Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Calendar is used for Purchase.';
                    Visible = false; // currently deprec. in purchase line
                }
                field("Img Attachment Type (Purchase)"; Rec."Img Attachment Type (Purchase)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the attachment type for external documents that is beeing used when taking a picture based on a purchase document.';
                }
                group(Control5079318)
                {
                    Caption = 'Mandatory Fields';
                    field("Use Order Type (Variable) Pur."; Rec."Use Order Type (Variable) Pur.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if Order Type (Variable) is used.';
                    }
                    field("Check PO Exp. Rec. Date"; Rec."Check PO Exp. Rec. Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if Expected Receipt Date is mandatory in Purchase Orders.';
                    }
                    field("Check PO Order Date"; Rec."Check PO Order Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if Order Date is mandatory in Purchase Orders.';
                    }
                    field("Check Purch Doc. Ret. Reason"; Rec."Check Purch Doc. Ret. Reason")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if Return Reason Code is mandatory in Purchase Documents.';
                    }
                }
            }
            group(Retail)
            {
                Caption = 'Retail';
                field(PullBackNos; Rec."Pull Back Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Pullback Nos.';
                }
                field(RestackingNos; Rec."Restacking Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Restacking Nos.';
                }
                field(RestackingScanNos; Rec."Restacking Scan Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Restacking Scan Nos.';
                }
                field(RestDefaultMaxQtyToLoc; Rec."Rest. default Max. Qty. To-Loc")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Restacking Default Max. Qty. To-Loc.';
                }
            }
            group(Masterdata)
            {
                Caption = 'Masterdata';
                field("Use FN Item Variant"; Rec."Use FN Item Variant")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the BE-terna Fashion Item Variant is used. Each item variant represents a unique combination of a size run, size and colour';
                }
                field("Division used"; Rec."Division used")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if divisions are used in the master data.';
                }
                field("Main Waregroups used"; Rec."Main Waregroups used")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Main Waregroups are used in the master data.';
                }
                field("Use Item Category"; Rec."Use Item Category")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Item Categories are used in the master data.';
                }
                field("Brands used"; Rec."Brands used")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if brands are used in the master data.';
                }
                field("Default Colour"; Rec."Default Colour")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Colour Code.';
                }
                field("Use Colour Seasons"; Rec."Use Colour Seasons")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Colour Seasons are used in the master data.';
                }
                field("Use Vendor Colour as Internal"; Rec."Use Vendor Colour as Internal")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Vendor Colours are used as internal colours.';
                }
                field("Source for Colour Description"; Rec."Source for Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source for the Colour Description.';
                }
                field("Item Numbering"; Rec."Item Numbering")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Numbering.';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#18466 Pending removal - field is no longer used.';
                    ObsoleteTag = '21.1';
                    Visible = false;
                    Enabled = false;
                }
                field("Save Serial-No.-Info-Record"; Rec."Save Serial-No.-Info-Record")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "Save Serial-No.-Info-Record".';
                }
                field("Save Lot-No.-Info-Record"; Rec."Save Lot-No.-Info-Record")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "Save Lot-No.-Info-Record".';
                }
                field("Create EAN card automaticly"; Rec."Create EAN card automaticly")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if EAN-codes will be automatically created.';
                }
                field("Single Ident Allowed"; Rec."Single Ident Allowed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Single Idents are allowed.';
                }
                field("Disable Reservation"; Rec."Disable Reservation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Reservation is disabled.';
                }
                field("Use Item No. 2 in Reports"; Rec."Use Item No. 2 in Reports")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Item No. 2 is used instead of Item No. in Reports.';
                }
                field("Item Picture Level"; Rec."Item Picture Level")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies to which table the Item images are assigned. The corresponding factbox is displayed on the documents.';
                }
                group("Item Creation from Purchase Order")
                {
                    Caption = 'Item Creation from Purchase Order';
                    field("Item Creation Purchase Prices"; Rec."Item Creation Purchase Price")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies which price list is used when an item is created from a purchase order.';
                    }
                    field("Item Creation Sales Prices"; Rec."Item Creation Sales Price")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies which price list is used when an item is created from a purchase order.';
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking Code Group Ident.';
                }
                field("Group Ident Nos."; Rec."Group Ident Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Group Ident number-series.';
                }
                field("Tracking Code Single Ident"; Rec."Tracking Code Single Ident")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking Code Single Ident.';
                }
                field("Single Ident Nos."; Rec."Single Ident Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Single Ident number-series.';
                }
                field("EAN Codes"; Rec."EAN Codes")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN-Codes.';
                }
                field(Productplanning; Rec.Productplanning)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Productplanning.';
                }
                field("Consignment Invoices"; Rec."Consignment Invoices")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for consignment Invoices.';
                }
                field("Whole Sale Price List"; Rec."Whole Sale Price List")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Whole Sale Price Lists.';
                }
                field(Replenishments; Rec.Replenishments)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Replenishments.';
                }
                field(Packages; Rec.Packages)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Packages.';
                }
                field("Package Scans"; Rec."Package Scan Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Package Scans.';
                }
                field("NOS Proposal"; Rec."NOS Proposal")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for NOS Proposals.';
                }
                field(Bundle; Rec.Bundle)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Bundles.';
                }
                field(Advices; Rec.Advices)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Advices.';
                }
                field("Posted Advice Nos."; Rec."Posted Advice Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Posted Advices.';
                }
                field("Receipt Book"; Rec."Receipt Book")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Receipt Books.';
                }
                field(Distributions; Rec.Distributions)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Distributions.';
                }
                field("Retail Price Reductions"; Rec."Retail Price Reductions")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Retail Price Reductions.';
                }
                field("Posted Retail Price Reductions"; Rec."Posted Retail Price Reductions")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Posted Retail Price Reductions.';
                }
                field(Gratifications; Rec.Gratifications)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Gratifications.';
                }
                field("Posted Gratifications"; Rec."Posted Gratifications")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Posted Gratifications.';
                }
                field(Stocktakings; Rec.Stocktakings)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Stocktakings.';
                }
                field("Stocktaking Bin Check"; Rec."Stocktaking Bin Check")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Stocktaking Bin Check.';
                }
                field("Label Print Job Nos."; Rec."Label Print Job Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Printjobs.';
                }
                field(Allocations; Rec.Allocations)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Picking Proposals.';
                }
                field("Sales Order Corrections"; Rec."Sales Order Corrections")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Sales Order Corrections.';
                }
                field("Posted Sales Order Corrections"; Rec."Posted Sales Order Corrections")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Posted Sales Order Corrections.';
                }
                field("Sales Distribution"; Rec."Sales Distribution")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Sales Distributions.';
                }
                field(Redistribution; Rec.Redistribution)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Redistributions.';
                }
                field("Reg. Inv. Restacking Nos."; Rec."Reg. Inv. Restacking Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Reg. Inv. Restackings.';
                }
                field("Process Chain Nos."; Rec."Process Chain Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Process Chains.';
                }
                field("Order Proposal Nos."; Rec."Order Proposal Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Order Proposals.';
                }
                field("Delivery Distribution Nos."; Rec."Delivery Distribution Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Delivery Distributions.';
                }
                field("Logistic Corr. Nos."; Rec."Logistic Corr. Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Logistic Corrections.';
                }
                field("Posted Logistic Corr. Nos."; Rec."Posted Logistic Corr. Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Posted Logistic Corrections.';
                }
                field("Freight List Nos."; Rec."Freight List Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Freight Lists.';
                }
                field("Registered Freight List Nos."; Rec."Registered Freight List Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Registered Freight Lists.';
                }
                field("Collective Invoice Nos."; Rec."Collective Invoice Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Collective Invoices.';
                }
                #region [scancheck]
                field("Scan Check Nos."; Rec."Scan Check Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number-series for Scan Check.';
                }
                #endregion [scancheck]
                #region [restacking]
                field("Restacking Nos."; Rec."Restacking Nos.")
                {
                    ToolTip = 'Specifies the number-series for Restacking.';
                    ApplicationArea = All;
                }
                field("Restacking Scan Nos."; Rec."Restacking Scan Nos.")
                {
                    ToolTip = 'Specifies the number-series for Restacking Scan.';
                    ApplicationArea = All;
                }
                #endregion [restacking]
            }
            group(Dimensions)
            {
                Caption = 'Dimensions';
                field(FDim1; Rec.FDim1)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 1.';
                }
                field(FDim2; Rec.FDim2)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 2.';
                }
                field(FDim3; Rec.FDim3)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 3.';
                }
                field(FDim4; Rec.FDim4)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 4.';
                }
                field(FDim5; Rec.FDim5)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 5.';
                }
                field(FDim6; Rec.FDim6)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 6.';
                }
                field(FDim7; Rec.FDim7)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 7.';
                }
                field(FDim8; Rec.FDim8)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 8.';
                }
                field(FDim9; Rec.FDim9)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 9.';
                }
                field(FDim10; Rec.FDim10)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 10.';
                }
            }
            group("Additional Modules")
            {
                Caption = 'Additional Modules';
                group(EDI)
                {
                    Caption = 'EDI';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#18559 Pending removal - group will be removed in future updates';
                    ObsoleteTag = '20.2';
                    Visible = false;
                    field("EDI EAN Items allowed"; Rec."EDI EAN Items allowed")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if EDI EAN Items are allowed.';
                        Visible = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#18559 Pending removal - field will be removed in future updates';
                        ObsoleteTag = '20.2';
                    }
                }
                group("Advice / Ship Difference")
                {
                    Caption = 'Advice / Ship Difference';
                    field("Finish Advice automatically"; Rec."Finish Advice automatically")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if advices will be finished automatically.';
                    }
                    field("Dif. AdviceGenB. Posting Group"; Rec."Dif. AdviceGenB. Posting Group")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the General Business Posting Group that is used for posting differences from advices.';
                    }
                    field("Dif. Advice Reason Code"; Rec."Dif. Advice Reason Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Reason Code that is used for posting differences from advices.';
                    }
                    field("Advice Qty.Diff.Type"; Rec."Advice Qty.Diff.Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies how differences from advices should be posted.';
                    }
                }
                group("Sanction Management")
                {
                    Caption = 'Sanction Management';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#18560 Pending removal - group will be replaced by new group Deficiency Management';
                    ObsoleteTag = '20.2';
                    field("Sanction Nos."; Rec."Sanction Nos.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the number-series for Sanctions .';
                        Visible = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#18560 Pending removal - field will be replaced by new field Deficiency Nos.';
                        ObsoleteTag = '20.2';
                    }
                    field("Sanction Templ. Nos."; Rec."Sanction Templ. Nos.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the number-series for Sanction Templates.';
                        Visible = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#18560 Pending removal - field will be replaced by new field Deficiency Tmplt Nos.';
                        ObsoleteTag = '20.2';
                    }
                    field("Default Sanction Account"; Rec."Default Sanction Account")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the default Sanction Account.';
                        Visible = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#18560 Pending removal - field will be replaced by new field Default Deficiency Account';
                        ObsoleteTag = '20.2';
                    }
                }
                group("Deficiency Management")
                {
                    Caption = 'Deficiency Management';
                    field("Deficiency Nos."; Rec."Deficiency Nos.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the number-series for Deficiencies .';
                    }
                    field("Deficiency Templ. Nos."; Rec."Deficiency Tmplt Nos.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the number-series for Deficiency Templates.';
                    }
                    field("Default Deficiency Account"; Rec."Default Deficiency Account")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Default Deficiency Account.';
                    }
                }
                group("Price Management")
                {
                    Caption = 'Price Management';
                    field("Price Mgt Sales Price List"; Rec."Price Mgt Sales Price List")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies which price list is used for new sales prices by the price management.';
                    }
                    field("Use Price Notif. Entry"; Rec."Use Price Notif. Entry")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Use new Price Notification Entry table and pages instead of Price Mgt. Location';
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
                    field("Company Start ID No. Series"; Rec."Company Start ID No. Series")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Company Start ID No. Series.';
                        Visible = false;
                        Editable = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = 'Pending removal - table field unused';
                        ObsoleteTag = '20.2';
                    }
                }
                group("BE-Code")
                {
                    Caption = 'BE-Code';
                    field("Create Barcodes with BE-Code"; Rec."Create Barcodes with BE-Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies whether Barcodes are generated with the BE-Code App.';
                    }
                }
                group("Consignment")
                {
                    Caption = 'Consignment';
                    field("Consignment Calculation"; Rec."Consignment Calculation")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies consignment calculation.';
                    }
                    field("Advanced Consignment Handling "; Rec."Advanced Consignment Handling")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if advanced consignment handling should be used.';
                    }
                    field("Consignment Invoicing"; Rec."Consignment Invoicing")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies consignment invoicing.';
                    }
                }
            }
            group("Delete Old Data")
            {
                Caption = 'Delete Old Data';
                field("Delete Printjobs"; Rec."Delete Printjobs")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if old printjobs should be deleted.';
                }
                field("Delete Picking Proposals"; Rec."Delete Picking Proposals")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if old Picking Proposals should be deleted.';
                }
                field("Delete Session Events"; Rec."Delete Session Events")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if old Session Events should be deleted.';
                }
                field("Delete EDI Event Journals"; Rec."Delete EDI Event Journals")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if old EDI Event Journals should be deleted.';
                }
                field("Allow Trans. Ship. Del. Before"; Rec."Allow Trans. Ship. Del. Before")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a document with a posting date before the defined date can be deleted.';
                }
                field("Allow Trans. Rcpt. Del. Before"; Rec."Allow Trans. Rcpt. Del. Before")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a document with a posting date before the defined date can be deleted.';
                }
                field("Allow Whse. Ship. Del. Before"; Rec."Allow Whse. Ship. Del. Before")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a document with a posting date before the defined date can be deleted.';
                }
                field("Allow Whse. Rcpt. Del. Before"; Rec."Allow Whse. Rcpt. Del. Before")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a document with a posting date before the defined date can be deleted.';
                }
                field("Allow Assembly Del. Before"; Rec."Allow Assembly Del. Before")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a document with a posting date before the defined date can be deleted.';
                }
                field("Allow Phys. Invt. Mod. Before"; Rec."Allow Phys. Invt. Mod. Before")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a document with a posting date before the defined date can be deleted.';
                }
                field("Allow Phys. Invt. Del. Before"; Rec."Allow Phys. Invt. Del. Before")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a document with a posting date before the defined date can be deleted.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = false;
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
                action("Reorganize statistic tables")
                {
                    ApplicationArea = All;
                    Caption = 'Reorganize statistic tables';
                    Tooltip = 'Reorganize statistic tables';
                    Image = StatisticsDocument;
                    RunObject = Page "BET FN Reorganize Stats Tabs";
                }
                action("BE-Fashion Setup Guide")
                {
                    ApplicationArea = All;
                    Caption = 'BE-terna Fashion Setup Guide';
                    Tooltip = 'BE-terna Fashion Setup Guide';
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
                    ApplicationArea = All;
                    Caption = 'Edit Application Areas';
                    Tooltip = 'Edit Application Areas';
                    Image = Worksheet;
                    RunObject = Page "BET FN Edit Application Areas";
                }
            }
        }
        area(navigation)
        {
            group(Documents)
            {
                Caption = 'Documents';
                action(FooterSetup)
                {
                    ApplicationArea = All;
                    Caption = 'Footer Setup';
                    Tooltip = 'Footer Setup';
                    Image = EndingText;
                    RunObject = Page "BET FN Document Foo Setup Lt";
                }
            }
            action("Contact Information")
            {
                ApplicationArea = All;
                Caption = 'Contact Information';
                Tooltip = 'Contact Information';
                Image = Addresses;
                RunObject = Page "BET FN BE-Fashion Contact";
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

        // [price-management]
        UsePriceNotifEntryEnabled := not Rec."Use Price Notif. Entry";
    end;

    var
        UsePriceNotifEntryEnabled: Boolean;
}

