page 5079200 "Fashion Setup"
{
    // BEDAV USC 25.10.12 Control "Non Def. Doc. Dim from System" entfernt
    // BEDAV USC 07.06.13 Felder "Use G/L Analysis View" und "Use Item Analysis View" eingebaut
    // Fashion PROV Provisionsnummernserie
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

    Caption = 'Fashion Setup';
    DataCaptionFields = "Key";
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "Fashion Setup";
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
                }
                field("Default Distribution Option"; "Default Distribution Option")
                {
                }
                field("Printjob One Piece One Line"; "Printjob One Piece One Line")
                {
                }
                field("Default Reduction Level"; "Default Reduction Level")
                {
                }
                field("Assembly Order with Produc.Bom"; "Assembly Order with Produc.Bom")
                {
                }
                field("Noti.LinkAddress Legal Details"; "Noti.LinkAddress Legal Details")
                {
                }
                field("Calculation Type Shop Class"; "Calculation Type Shop Class")
                {
                }
                field("Shop Class Sales Period"; "Shop Class Sales Period")
                {
                }
            }
            group("Phys. Inventory")
            {
                Caption = 'Phys. Inventory';
                field("Gen. Bus. Posting Gr. P. Inv."; "Gen. Bus. Posting Gr. P. Inv.")
                {
                }
                field("Use Phys. Inventory Query"; "Use Phys. Inventory Query")
                {
                }
            }
            group(Posting)
            {
                Caption = 'Posting';
                field("PostWithemptGen.Bus.PosGr.allo"; "PostWithemptGen.Bus.PosGr.allo")
                {
                }
                field(PostWithEmptVATBusPosGrAllowed; PostWithEmptVATBusPosGrAllowed)
                {
                }
                field("Non Gross Sales Price necess."; "Non Gross Sales Price necess.")
                {
                }
            }
            group(View)
            {
                Caption = 'View';
                field("Symb. Invalid Variants Matrix"; "Symb. Invalid Variants Matrix")
                {
                }
                field("Disable G/L Analysis View"; "Disable G/L Analysis View")
                {
                }
                field("Matrix View for non editable"; "Matrix View for non editable")
                {
                }
                field("Disable Item Analysis View"; "Disable Item Analysis View")
                {
                }
            }
            group(Availability)
            {
                Caption = 'Availability';
                field("Cumulative Availability"; "Cumulative Availability")
                {
                }
                field("Availability with Assembly Ord"; "Availability with Assembly Ord")
                {
                }
                field("Availability with Prod.Orders"; "Availability with Prod.Orders")
                {
                }
                field("Availability with Trans.Order"; "Availability with Trans.Order")
                {
                }
            }
            group(Logistics)
            {
                Caption = 'Logistics';
                field("Check Warehouse Employee"; "Check Warehouse Employee")
                {
                }
                field("Central Warehouse Retail"; "Central Warehouse Retail")
                {
                }
                field("Central Warehouse Whole Sale"; "Central Warehouse Whole Sale")
                {
                }
                field("Default Return Location"; "Default Return Location")
                {
                }
                field("Complete Whse. Receipts"; "Complete Whse. Receipts")
                {
                }
                field("Complete Whse. Shipment"; "Complete Whse. Shipment")
                {
                }
                field("Init. Whse. Qty. to Ship"; "Init. Whse. Qty. to Ship")
                {
                }
                field("Logistic Corr. PostingGroup"; "Logistic Corr. PostingGroup")
                {
                }
                field("Logistic Corr. Reason Code"; "Logistic Corr. Reason Code")
                {
                }
                field("Negativ Inventory allowed"; "Negativ Inventory allowed")
                {
                }
                group(Transfer)
                {
                    Caption = 'Transfer';
                    field("Post direct Transfer with FN"; "Post direct Transfer with FN")
                    {
                    }
                    field("Gen. Bus. Posting Group Tr."; "Gen. Bus. Posting Group Tr.")
                    {
                    }
                    field("Complete Transfer Order"; "Complete Transfer Order")
                    {
                    }
                    field("Reduction realized by transfer"; "Reduction realized by transfer")
                    {
                    }
                }
            }
            group(Sales)
            {
                Caption = 'Sales';
                field("Retail Price Group"; "Retail Price Group")
                {
                }
                field("Sales Preorder Order Type"; "Sales Preorder Order Type")
                {
                }
                field("Sales Reorder Order Type"; "Sales Reorder Order Type")
                {
                }
                field("Current Sales Season"; "Current Sales Season")
                {
                }
                field("Current Season Of Evaluation"; "Current Season Of Evaluation")
                {
                }
                field("Filter empty lines (Sales)"; "Filter empty lines (Sales)")
                {
                }
                field("Sales Price per Shipment Date"; "Sales Price per Shipment Date")
                {
                    ToolTip = 'Sales Price in Sales Orders is calculated by using the Shipment Date of the current Sales Line.';
                }
                field("Use Calendar for Sale"; "Use Calendar for Sale")
                {
                }
                field("Centr. Whse. Def. Loc. In SO"; "Centr. Whse. Def. Loc. In SO")
                {
                }
                group("Mandatory Fields")
                {
                    Caption = 'Mandatory Fields';
                    field("Use Order Type (Variable) Sal."; "Use Order Type (Variable) Sal.")
                    {
                    }
                    field("Check Sales Doc. Ret. Reason"; "Check Sales Doc. Ret. Reason")
                    {
                    }
                    field("Check Sales Doc. Unit Price"; "Check Sales Doc. Unit Price")
                    {
                    }
                    field("Check Whse. Ship. Status"; "Check Whse. Ship. Status")
                    {
                        ToolTip = 'Check if Warehouse SHipment is released before posting.';
                    }
                    field("Check Whse. Ship Ship. Agent"; "Check Whse. Ship Ship. Agent")
                    {
                        ToolTip = 'Shipping Agent is mandatory in warehouse shipment.';
                    }
                }
            }
            group(Purchase)
            {
                Caption = 'Purchase';
                field("Purch. Preorder Order Type"; "Purch. Preorder Order Type")
                {
                }
                field("Purch. Reorder Order Type"; "Purch. Reorder Order Type")
                {
                }
                field("Current Purchase Season"; "Current Purchase Season")
                {
                }
                field("Filter empty lines (Purchase)"; "Filter empty lines (Purchase)")
                {
                }
                field("Use Calendar for Purchase"; "Use Calendar for Purchase")
                {
                    Visible = false; // currently deprec. in purchase line
                }
                group(Control5079318)
                {
                    Caption = 'Mandatory Fields';
                    field("Use Order Type (Variable) Pur."; "Use Order Type (Variable) Pur.")
                    {
                    }
                    field("Check PO Exp. Rec. Date"; "Check PO Exp. Rec. Date")
                    {
                    }
                    field("Check PO Order Date"; "Check PO Order Date")
                    {
                    }
                    field("Check Purch Doc. Ret. Reason"; "Check Purch Doc. Ret. Reason")
                    {
                    }
                }
            }
            group(Masterdata)
            {
                Caption = 'Masterdata';
                field("Use FN Item Variant"; "Use FN Item Variant")
                {
                }
                field("Division used"; "Division used")
                {
                }
                field("Main Waregroups used"; "Main Waregroups used")
                {
                }
                field("Use Item Category"; "Use Item Category")
                {
                }
                field("Brands used"; "Brands used")
                {
                }
                field("Default Colour"; "Default Colour")
                {
                }
                field("Use Colour Seasons"; "Use Colour Seasons")
                {
                }
                field("Use Vendor Colour as Internal"; "Use Vendor Colour as Internal")
                {
                }
                field("Source for Colour Description"; "Source for Colour Description")
                {
                }
                field("Item Numbering"; "Item Numbering")
                {
                }
                field("Save Serial-No.-Info-Record"; "Save Serial-No.-Info-Record")
                {
                }
                field("Save Lot-No.-Info-Record"; "Save Lot-No.-Info-Record")
                {
                }
                field("Create EAN card automaticly"; "Create EAN card automaticly")
                {
                }
                field("Single Ident Allowed"; "Single Ident Allowed")
                {
                }
                field("Disable Reservation"; "Disable Reservation")
                {
                }
                field("Use Item No. 2 in Reports"; "Use Item No. 2 in Reports")
                {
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
                }
                field("Group Ident Nos."; "Group Ident Nos.")
                {
                }
                field("Tracking Code Single Ident"; "Tracking Code Single Ident")
                {
                }
                field("Single Ident Nos."; "Single Ident Nos.")
                {
                }
                field("EAN Codes"; "EAN Codes")
                {
                }
                field(Productplanning; Productplanning)
                {
                }
                field("Consignment Invoices"; "Consignment Invoices")
                {
                }
                field("Whole Sale Price List"; "Whole Sale Price List")
                {
                }
                field(Replenishments; Replenishments)
                {
                }
                field(Packages; Packages)
                {
                }
                field("NOS Proposal"; "NOS Proposal")
                {
                }
                field(Bundle; Bundle)
                {
                }
                field(Advices; Advices)
                {
                }
                field("Posted Advice Nos."; "Posted Advice Nos.")
                {
                }
                field("Receipt Book"; "Receipt Book")
                {
                }
                field(Distributions; Distributions)
                {
                }
                field("Retail Price Reductions"; "Retail Price Reductions")
                {
                }
                field("Posted Retail Price Reductions"; "Posted Retail Price Reductions")
                {
                }
                field(Gratifications; Gratifications)
                {
                }
                field("Posted Gratifications"; "Posted Gratifications")
                {
                }
                field(Stocktakings; Stocktakings)
                {
                }
                field("Stocktaking Bin Check"; "Stocktaking Bin Check")
                {
                }
                field(Printjobs; Printjobs)
                {
                }
                field(Allocations; Allocations)
                {
                }
                field("Sales Order Corrections"; "Sales Order Corrections")
                {
                }
                field("Posted Sales Order Corrections"; "Posted Sales Order Corrections")
                {
                }
                field("Sales Distribution"; "Sales Distribution")
                {
                }
                field(Redistribution; Redistribution)
                {
                }
                field("Reg. Inv. Restacking Nos."; "Reg. Inv. Restacking Nos.")
                {
                }
                field("Process Chain Nos."; "Process Chain Nos.")
                {
                }
                field("Order Proposal Nos."; "Order Proposal Nos.")
                {
                }
                field("Delivery Distribution Nos."; "Delivery Distribution Nos.")
                {
                }
                field("Logistic Corr. Nos."; "Logistic Corr. Nos.")
                {
                }
                field("Posted Logistic Corr. Nos."; "Posted Logistic Corr. Nos.")
                {
                }
                field("Freight List Nos."; "Freight List Nos.")
                {
                }
                field("Registered Freight List Nos."; "Registered Freight List Nos.")
                {
                }
                field("Collective Invoice Nos."; "Collective Invoice Nos.")
                {
                }
            }
            group(Dimensions)
            {
                Caption = 'Dimensions';
                field(FDim1; FDim1)
                {
                }
                field(FDim2; FDim2)
                {
                }
                field(FDim3; FDim3)
                {
                }
                field(FDim4; FDim4)
                {
                }
                field(FDim5; FDim5)
                {
                }
                field(FDim6; FDim6)
                {
                }
                field(FDim7; FDim7)
                {
                }
                field(FDim8; FDim8)
                {
                }
                field(FDim9; FDim9)
                {
                }
                field(FDim10; FDim10)
                {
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
                    }
                }
                group("Advice / Ship Difference")
                {
                    Caption = 'Advice / Ship Difference';
                    field("Finish Advice automatically"; "Finish Advice automatically")
                    {
                    }
                    field("Dif. AdviceGenB. Posting Group"; "Dif. AdviceGenB. Posting Group")
                    {
                    }
                    field("Dif. Advice Reason Code"; "Dif. Advice Reason Code")
                    {
                    }
                    field("Advice Qty.Diff.Type"; "Advice Qty.Diff.Type")
                    {
                    }
                }
                group("Sanction Management")
                {
                    Caption = 'Sanction Management';
                    field("Sanction Nos."; "Sanction Nos.")
                    {
                    }
                    field("Sanction Templ. Nos."; "Sanction Templ. Nos.")
                    {
                    }
                    field("Default Sanction Account"; "Default Sanction Account")
                    {
                    }
                }
            }
            group(Migration)
            {
                Caption = 'Migration';
                field("Company Start ID No. Series"; "Company Start ID No. Series")
                {
                }
            }
            group("Delete Old Data")
            {
                Caption = 'Delete Old Data';
                field("Delete Formular WebshopJournal"; "Delete Formular WebshopJournal")
                {
                }
                field("Delete Formular WebshopChange"; "Delete Formular WebshopChange")
                {
                }
                field("Delete Printjobs"; "Delete Printjobs")
                {
                }
                field("Delete Picking Proposals"; "Delete Picking Proposals")
                {
                }
                field("Delete Session Events"; "Delete Session Events")
                {
                }
                field("Allow Trans. Ship. Del. Before"; "Allow Trans. Ship. Del. Before")
                {
                }
                field("Allow Trans. Rcpt. Del. Before"; "Allow Trans. Rcpt. Del. Before")
                {
                }
                field("Allow Whse. Ship. Del. Before"; "Allow Whse. Ship. Del. Before")
                {
                }
                field("Allow Whse. Rcpt. Del. Before"; "Allow Whse. Rcpt. Del. Before")
                {
                }
                field("Allow Assembly Del. Before"; "Allow Assembly Del. Before")
                {
                }
                field("Allow Phys. Invt. Mod. Before"; "Allow Phys. Invt. Mod. Before")
                {
                }
                field("Allow Phys. Invt. Del. Before"; "Allow Phys. Invt. Del. Before")
                {
                }
            }
            group("Send E-Mail")
            {
                Caption = 'Send E-Mail';
                field("Test E-Mail Address"; "Test E-Mail Address")
                {
                }
                field("Standard Text E-Mail SalesInv."; "Standard Text E-Mail SalesInv.")
                {
                }
                field("Standard Text E-Mail SalesCrMe"; "Standard Text E-Mail SalesCrMe")
                {
                }
            }
        }
        area(factboxes)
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
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Reorganize statistic tables")
                {
                    Caption = 'Reorganize statistic tables';
                    Image = StatisticsDocument;
                    RunObject = Page "Reorganize statistic tables";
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
                    Caption = 'Footer Setup';
                    Image = EndingText;
                    RunObject = Page "Document Footer Setup List";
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

