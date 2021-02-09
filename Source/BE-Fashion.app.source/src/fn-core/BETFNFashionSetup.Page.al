/// <summary>
/// [fn-core]
/// Modules: [scancheck]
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
    Caption = 'Fashion Setup';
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
                field("Test Database"; "Test Database")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Test Database.';
                }
                field("Default Distribution Option"; "Default Distribution Option")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Default Distribution Option.';
                }
                field("Printjob One Piece One Line"; "Printjob One Piece One Line")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Printjob One Piece One Line.';
                }
                field("Default Reduction Level"; "Default Reduction Level")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Default Reduction Level.';
                }
                field("Assembly Order with Produc.Bom"; "Assembly Order with Produc.Bom")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Assembly Order is used with Production Bom.';
                }
                field("Noti.LinkAddress Legal Details"; "Noti.LinkAddress Legal Details")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Notification Link-Address for Legal Details.';
                }
                field("Calculation Type Shop Class"; "Calculation Type Shop Class")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Type Shop Class.';
                }
                field("Shop Class Sales Period"; "Shop Class Sales Period")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shop Class Sales Period.';
                }
            }
            group("Phys. Inventory")
            {
                Caption = 'Phys. Inventory';
                field("Gen. Bus. Posting Gr. P. Inv."; "Gen. Bus. Posting Gr. P. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the General Business Posting Group for Physical Inventory Documents.';
                }
                field("Use Phys. Inventory Query"; "Use Phys. Inventory Query")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the calculation in Physical Inventory Documents uses the Be-Fashion-query.';
                }
            }
            group(Posting)
            {
                Caption = 'Posting';
                field("PostWithemptGen.Bus.PosGr.allo"; "PostWithemptGen.Bus.PosGr.allo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if posting with an empty General Business Posting Group is allowed.';
                }
                field(PostWithEmptVATBusPosGrAllowed; PostWithEmptVATBusPosGrAllowed)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if posting with an empty VAT Business Posting Group is allowed.';
                }
                field("Non Gross Sales Price necess."; "Non Gross Sales Price necess.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a Gross Sales Price is not necessary.';
                }
            }
            group(View)
            {
                Caption = 'View';
                field("Symb. Invalid Variants Matrix"; "Symb. Invalid Variants Matrix")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the symbols used for invalid item variants in the matrix.';
                }
                field("Matrix View for non editable"; "Matrix View for non editable")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Matrix View is not editable.';
                }
                field("Disable Item Analysis View"; "Disable Item Analysis View")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Item Analysis View is disabled.';
                }
            }
            group(Availability)
            {
                Caption = 'Availability';
                field("Cumulative Availability"; "Cumulative Availability")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the availability calculation is cumulative.';
                }
                field("Availability with Assembly Ord"; "Availability with Assembly Ord")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies whether the availability calculation takes Assembly Orders into account';
                }
                field("Availability with Prod.Orders"; "Availability with Prod.Orders")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies whether the availability calculation takes Production Orders into account.';
                }
                field("Availability with Trans.Order"; "Availability with Trans.Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies whether the availability calculation takes Transfer Orders into account';
                }
            }
            group(Logistics)
            {
                Caption = 'Logistics';
                field("Check Warehouse Employee"; "Check Warehouse Employee")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Warehouse Employee will be checked.';
                }
                field("Central Warehouse Retail"; "Central Warehouse Retail")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code for the Central Warehouse (Retail).';
                }
                field("Central Warehouse Whole Sale"; "Central Warehouse Whole Sale")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code for the Central Warehouse (Whole Sale).';
                }
                field("Default Return Location"; "Default Return Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Default Return Location Code.';
                }
                field("Complete Whse. Receipts"; "Complete Whse. Receipts")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if partly delivered Warehouse Receipts are deleted.';
                }
                field("Complete Whse. Shipment"; "Complete Whse. Shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if partly delivered Warehouse Shipments are deleted.';
                }
                field("Init. Whse. Qty. to Ship"; "Init. Whse. Qty. to Ship")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if "Qty. to Ship." is initialised in warehouse shipments.';
                }
                field("Logistic Corr. PostingGroup"; "Logistic Corr. PostingGroup")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Group for Logistic Corrections.';
                }
                field("Logistic Corr. Reason Code"; "Logistic Corr. Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reason Code for Logistic Corrections.';
                }
                field("Negativ Inventory allowed"; "Negativ Inventory allowed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if negative inventory is allowed.';
                }
                group(Transfer)
                {
                    Caption = 'Transfer';
                    field("Post direct Transfer with FN"; "Post direct Transfer with FN")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if direct transfers are posted using BE-Fashion posting methods.';
                    }
                    field("Gen. Bus. Posting Group Tr."; "Gen. Bus. Posting Group Tr.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the General Business Posting Group for Transfers.';
                    }
                    field("Complete Transfer Order"; "Complete Transfer Order")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if complete Transfer Orders are used.';
                    }
                    field("Reduction realized by transfer"; "Reduction realized by transfer")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if reductions are realized by posted transfer orders.';
                    }
                }
            }
            group(Sales)
            {
                Caption = 'Sales';
                field("Retail Price Group"; "Retail Price Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Retail Customer Price Group.';
                }
                field("Sales Preorder Order Type"; "Sales Preorder Order Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Preorder Order Type.';
                }
                field("Sales Reorder Order Type"; "Sales Reorder Order Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Reorder Order Type.';
                }
                field("Current Sales Season"; "Current Sales Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Current Sales Season.';
                }
                field("Current Season Of Evaluation"; "Current Season Of Evaluation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Current Season Of Evaluation.';
                }
                field("Filter empty lines (Sales)"; "Filter empty lines (Sales)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if empty lines are filtered (Sales).';
                }
                field("Sales Price per Shipment Date"; "Sales Price per Shipment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the Sales Price in Sales Orders is calculated by using the Shipment Date of the current Sales Line.';
                }
                field("Use Calendar for Sale"; "Use Calendar for Sale")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Calendar is used for Sale.';
                }
                field("Centr. Whse. Def. Loc. In SO"; "Centr. Whse. Def. Loc. In SO")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Location Code for Sales Orders.';
                }
                field("Default Rounded Price Code"; "Default Rounded Price Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Default Rounded Price Code.';
                }
                group("Mandatory Fields")
                {
                    Caption = 'Mandatory Fields';
                    field("Use Order Type (Variable) Sal."; "Use Order Type (Variable) Sal.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if Order Type (Variable) is mandatory.';
                    }
                    field("Check Sales Doc. Ret. Reason"; "Check Sales Doc. Ret. Reason")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the Return Reason Codes in Sales Documents will be checked.';
                    }
                    field("Check Sales Doc. Unit Price"; "Check Sales Doc. Unit Price")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if Unit Prices in Sales Documents will be checked.';
                    }
                    field("Check Whse. Ship. Status"; "Check Whse. Ship. Status")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies if Warehouse Shipments will be automatically released before posting.';
                    }
                    field("Check Whse. Ship Ship. Agent"; "Check Whse. Ship Ship. Agent")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies if a shipping agent code will be mandatory in a warehouse shipment.';
                    }
                }
            }
            group(Purchase)
            {
                Caption = 'Purchase';
                field("Purch. Preorder Order Type"; "Purch. Preorder Order Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Preorder Order Type.';
                }
                field("Purch. Reorder Order Type"; "Purch. Reorder Order Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Reorder Order Type.';
                }
                field("Current Purchase Season"; "Current Purchase Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Current Purchase Season.';
                }
                field("Filter empty lines (Purchase)"; "Filter empty lines (Purchase)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if empty lines are filtered (Purchase).';
                }
                field("Use Calendar for Purchase"; "Use Calendar for Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Calendar is used for Purchase.';
                    Visible = false; // currently deprec. in purchase line
                }
                group(Control5079318)
                {
                    Caption = 'Mandatory Fields';
                    field("Use Order Type (Variable) Pur."; "Use Order Type (Variable) Pur.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if Order Type (Variable) is used.';
                    }
                    field("Check PO Exp. Rec. Date"; "Check PO Exp. Rec. Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if Expected Receipt Date is mandatory in Purchase Orders.';
                    }
                    field("Check PO Order Date"; "Check PO Order Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if Order Date is mandatory in Purchase Orders.';
                    }
                    field("Check Purch Doc. Ret. Reason"; "Check Purch Doc. Ret. Reason")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if Return Reason Code is mandatory in Purchase Documents.';
                    }
                }
            }
            group(Masterdata)
            {
                Caption = 'Masterdata';
                field("Use FN Item Variant"; "Use FN Item Variant")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Be-Fashion Item Variant is used. Each item variant represents a unique combination of a size run, size and colour';
                }
                field("Division used"; "Division used")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if divisions are used in the master data.';
                }
                field("Main Waregroups used"; "Main Waregroups used")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Main Waregroups are used in the master data.';
                }
                field("Use Item Category"; "Use Item Category")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Item Categories are used in the master data.';
                }
                field("Brands used"; "Brands used")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if brands are used in the master data.';
                }
                field("Default Colour"; "Default Colour")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Colour Code.';
                }
                field("Use Colour Seasons"; "Use Colour Seasons")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Colour Seasons are used in the master data.';
                }
                field("Use Vendor Colour as Internal"; "Use Vendor Colour as Internal")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Vendor Colours are used as internal colours.';
                }
                field("Source for Colour Description"; "Source for Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source for the Colour Description.';
                }
                field("Item Numbering"; "Item Numbering")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Numbering.';
                }
                field("Save Serial-No.-Info-Record"; "Save Serial-No.-Info-Record")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "Save Serial-No.-Info-Record".';
                }
                field("Save Lot-No.-Info-Record"; "Save Lot-No.-Info-Record")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "Save Lot-No.-Info-Record".';
                }
                field("Create EAN card automaticly"; "Create EAN card automaticly")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if EAN-codes will be automatically created.';
                }
                field("Single Ident Allowed"; "Single Ident Allowed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Single Idents are allowed.';
                }
                field("Disable Reservation"; "Disable Reservation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Reservation is disabled.';
                }
                field("Use Item No. 2 in Reports"; "Use Item No. 2 in Reports")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Item No. 2 is used instead of Item No. in Reports.';
                }
            }
            group("Sales Order")
            {
                Caption = 'Sales Order';
            }
            group(Numbering)
            {
                Caption = 'Numbering';
                field("Tracking Code Group Ident"; "Tracking Code Group Ident")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking Code Group Ident.';
                }
                field("Group Ident Nos."; "Group Ident Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Group Ident number-series.';
                }
                field("Tracking Code Single Ident"; "Tracking Code Single Ident")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking Code Single Ident.';
                }
                field("Single Ident Nos."; "Single Ident Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Single Ident number-series.';
                }
                field("EAN Codes"; "EAN Codes")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN-Codes.';
                }
                field(Productplanning; Productplanning)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Productplanning.';
                }
                field("Consignment Invoices"; "Consignment Invoices")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for consignment Invoices.';
                }
                field("Whole Sale Price List"; "Whole Sale Price List")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Whole Sale Price Lists.';
                }
                field(Replenishments; Replenishments)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Replenishments.';
                }
                field(Packages; Packages)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Packages.';
                }
                field("NOS Proposal"; "NOS Proposal")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for NOS Proposals.';
                }
                field(Bundle; Bundle)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Bundles.';
                }
                field(Advices; Advices)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Advices.';
                }
                field("Posted Advice Nos."; "Posted Advice Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Posted Advices.';
                }
                field("Receipt Book"; "Receipt Book")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Receipt Books.';
                }
                field(Distributions; Distributions)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Distributions.';
                }
                field("Retail Price Reductions"; "Retail Price Reductions")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Retail Price Reductions.';
                }
                field("Posted Retail Price Reductions"; "Posted Retail Price Reductions")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Posted Retail Price Reductions.';
                }
                field(Gratifications; Gratifications)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Gratifications.';
                }
                field("Posted Gratifications"; "Posted Gratifications")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Posted Gratifications.';
                }
                field(Stocktakings; Stocktakings)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Stocktakings.';
                }
                field("Stocktaking Bin Check"; "Stocktaking Bin Check")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Stocktaking Bin Check.';
                }
                field("Label Print Job Nos."; "Label Print Job Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Printjobs.';
                }
                field(Allocations; Allocations)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Picking Proposals.';
                }
                field("Sales Order Corrections"; "Sales Order Corrections")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Sales Order Corrections.';
                }
                field("Posted Sales Order Corrections"; "Posted Sales Order Corrections")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Posted Sales Order Corrections.';
                }
                field("Sales Distribution"; "Sales Distribution")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Sales Distributions.';
                }
                field(Redistribution; Redistribution)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Redistributions.';
                }
                field("Reg. Inv. Restacking Nos."; "Reg. Inv. Restacking Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Reg. Inv. Restackings.';
                }
                field("Process Chain Nos."; "Process Chain Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Process Chains.';
                }
                field("Order Proposal Nos."; "Order Proposal Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Order Proposals.';
                }
                field("Delivery Distribution Nos."; "Delivery Distribution Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Delivery Distributions.';
                }
                field("Logistic Corr. Nos."; "Logistic Corr. Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Logistic Corrections.';
                }
                field("Posted Logistic Corr. Nos."; "Posted Logistic Corr. Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Posted Logistic Corrections.';
                }
                field("Freight List Nos."; "Freight List Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Freight Lists.';
                }
                field("Registered Freight List Nos."; "Registered Freight List Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Registered Freight Lists.';
                }
                field("Collective Invoice Nos."; "Collective Invoice Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number-series for Collective Invoices.';
                }
                #region [scancheck]
                field("Scan Check Nos."; "Scan Check Nos.")
                {
                }
                #endregion [scancheck]
            }
            group(Dimensions)
            {
                Caption = 'Dimensions';
                field(FDim1; FDim1)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 1.';
                }
                field(FDim2; FDim2)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 2.';
                }
                field(FDim3; FDim3)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 3.';
                }
                field(FDim4; FDim4)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 4.';
                }
                field(FDim5; FDim5)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 5.';
                }
                field(FDim6; FDim6)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 6.';
                }
                field(FDim7; FDim7)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 7.';
                }
                field(FDim8; FDim8)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 8.';
                }
                field(FDim9; FDim9)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 9.';
                }
                field(FDim10; FDim10)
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
                    field("EDI EAN Items allowed"; "EDI EAN Items allowed")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if EDI EAN Items are allowed.';
                    }
                }
                group("Advice / Ship Difference")
                {
                    Caption = 'Advice / Ship Difference';
                    field("Finish Advice automatically"; "Finish Advice automatically")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if advices will be finished automatically.';
                    }
                    field("Dif. AdviceGenB. Posting Group"; "Dif. AdviceGenB. Posting Group")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the General Business Posting Group that is used for posting differences from advices.';
                    }
                    field("Dif. Advice Reason Code"; "Dif. Advice Reason Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Reason Code that is used for posting differences from advices.';
                    }
                    field("Advice Qty.Diff.Type"; "Advice Qty.Diff.Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies how differences from advices should be posted.';
                    }
                }
                group("Sanction Management")
                {
                    Caption = 'Sanction Management';
                    field("Sanction Nos."; "Sanction Nos.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the number-series for Sanctions .';
                    }
                    field("Sanction Templ. Nos."; "Sanction Templ. Nos.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the number-series for Sanction Templates.';
                    }
                    field("Default Sanction Account"; "Default Sanction Account")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the default Sanction Account.';
                    }
                }
            }
            group(Migration)
            {
                Caption = 'Migration';
                field("Company Start ID No. Series"; "Company Start ID No. Series")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Company Start ID No. Series.';
                }
            }
            group("Delete Old Data")
            {
                Caption = 'Delete Old Data';
                field("Delete Formular WebshopJournal"; "Delete Formular WebshopJournal")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the old data in the webshop journal should be deleted.';
                }
                field("Delete Formular WebshopChange"; "Delete Formular WebshopChange")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the old data in the Webshop Change Queue should be deleted.';
                }
                field("Delete Printjobs"; "Delete Printjobs")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if old printjobs should be deleted.';
                }
                field("Delete Picking Proposals"; "Delete Picking Proposals")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if old Picking Proposals should be deleted.';
                }
                field("Delete Session Events"; "Delete Session Events")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if old Session Events should be deleted.';
                }
                field("Allow Trans. Ship. Del. Before"; "Allow Trans. Ship. Del. Before")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a document with a posting date before the defined date can be deleted.';
                }
                field("Allow Trans. Rcpt. Del. Before"; "Allow Trans. Rcpt. Del. Before")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a document with a posting date before the defined date can be deleted.';
                }
                field("Allow Whse. Ship. Del. Before"; "Allow Whse. Ship. Del. Before")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a document with a posting date before the defined date can be deleted.';
                }
                field("Allow Whse. Rcpt. Del. Before"; "Allow Whse. Rcpt. Del. Before")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a document with a posting date before the defined date can be deleted.';
                }
                field("Allow Assembly Del. Before"; "Allow Assembly Del. Before")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a document with a posting date before the defined date can be deleted.';
                }
                field("Allow Phys. Invt. Mod. Before"; "Allow Phys. Invt. Mod. Before")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a document with a posting date before the defined date can be deleted.';
                }
                field("Allow Phys. Invt. Del. Before"; "Allow Phys. Invt. Del. Before")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a document with a posting date before the defined date can be deleted.';
                }
            }
            group("Send E-Mail")
            {
                Caption = 'Send E-Mail';
                field("Test E-Mail Address"; "Test E-Mail Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the E-Mail Address that is used for testing.';
                }
                field("Standard Text E-Mail SalesInv."; "Standard Text E-Mail SalesInv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the standard text that is used for sales invoices sent by e-mail.';
                }
                field("Standard Text E-Mail SalesCrMe"; "Standard Text E-Mail SalesCrMe")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the standard text that is used for sales credit memos sent by e-mail.';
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
                Caption = 'F&unctions';
                action("Reorganize statistic tables")
                {
                    ApplicationArea = All;
                    Caption = 'Reorganize statistic tables';
                    Tooltip = 'Reorganize statistic tables';
                    Image = StatisticsDocument;
                    RunObject = Page "BET FN Reorganize Stats Tabs";
                }
            }
            group("Upgrade")
            {
                Caption = 'Upgrade';
                action("Move Brand Pictures")
                {
                    ApplicationArea = All;
                    Caption = 'Move Brand Pictures';
                    Tooltip = 'Move Brand Pictures';
                    Image = Process;

                    trigger OnAction()
                    var
                        BETFNUpgradeMgt: Codeunit "BET FN Upgrade Mgt";
                    begin
                        BETFNUpgradeMgt.MoveBrandPictures();
                    end;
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
        }
    }

    trigger OnOpenPage()
    begin
        if not Get() then begin
            Init();
            Insert();
        end;
    end;
}

