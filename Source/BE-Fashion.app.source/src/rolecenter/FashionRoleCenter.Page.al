page 5232620 "Fashion Role Center"
{
    // BEDAV BSF 11.03.2014 - neue Action für Ordervorschläge
    // BEDAV MIG-OA FL 04.04.14 Gruppe Migration
    // 
    // FN WHS Lagerplatz Logistik, Lagerplatzlogistik Einrichtung
    // Fashion Scan Kommissionierung Scan-Page
    // BEDAV MDM 3.7.0 Stammdatenmandant Einträge
    // BEDAV CLI 09.10.15 PageActions OLAP-Reports hinzugefügt
    // BEDAV CLI 29.10.15 PageAction BI Test Tool hinzugefügt
    // BEDAV CLI 09.11.15 PageAction OLAP Setup hinzugefügt
    // BEDAV SF 14.03.16 Aufruf Debitorenstruktur
    // BEDAV BL 27.05.2016 EDI mit Kunden eingefügt
    // 
    // BEDAV HW 08.09.16 Aufruf Aufgabenwarteschlangen entfernt, da Page 670 nicht mehr existiert, in Gruppe NAS...
    //                   ExpandedType    SubTypeName      CaptionML
    //                   0        Action        <Page 670>DEU=Aufgabenwarteschlangen;ENU=Job Queues
    // #347 BEDAV FL 01.12.16 - Kontrollzeilen + Setup
    // 
    // BEDAV   YB  22.02.2017 Ticket 874 - Menügruppe "Kontrollzeilen" erweitern um "Kontrollzeilen Mandanteneinrichtung"
    // BEDAV   YB  22.02.2017 Ticket 875 - MEnügruppe "NAS" erweitert auf "Kontrollzeilen NAS" und "Statistik"
    // beterna ROP 27.06.2018 Ticket 1139- Menüeinträge "Ländergrößen"
    // beterna KWE 10.04.19 - Code-Isolierung: Migration File Import Actions entfernt
    // beterna CLI 24.05.19 Upgrade BC140RTM: - Variablen auf neue Objekt-IDs gesetzt
    // beterna KWE 10.07.19 - Action TextManagementSetup & MDE entfernt

    Caption = 'Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            group(Control1900724808)
            {
                ShowCaption = false;
                part(Control1117300009; "Purchaser Activities")
                {
                }
                part(Control1117300010; "Sales Agent Activities")
                {
                }
                part(Control5079274; "Report Inbox Part")
                {
                }
                systempart(Control1901377608; MyNotes)
                {
                }
            }
            group(Control1900724708)
            {
                ShowCaption = false;
                part(Control5079241; "Generic Chart")
                {
                    AccessByPermission = TableData "Acc. Schedule Name" = R;
                }
                part(Control1907692008; "My Customers")
                {
                }
                part(Control1902476008; "My Vendors")
                {
                }
                part(Control1905989608; "My Items")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(New)
            {
                Caption = 'New';
            }
            group(Tasks)
            {
                Caption = 'Tasks';
            }
            group(Administration)
            {
                Caption = 'Administration';
                action("Company Information")
                {
                    Caption = 'Company Information';
                    Image = CompanyInformation;
                    RunObject = Page "Company Information";
                }
                action("General Ledger Setup")
                {
                    Caption = 'General Ledger Setup';
                    Image = GeneralPostingSetup;
                    RunObject = Page "General Ledger Setup";
                }
                action("Purchases & Payables Setup")
                {
                    Caption = 'Purchases & Payables Setup';
                    Image = ReceivablesPayablesSetup;
                    RunObject = Page "Purchases & Payables Setup";
                }
                action("Sales & Receivables Setup")
                {
                    Caption = 'Sales & Receivables Setup';
                    Image = ReceivablesPayablesSetup;
                    RunObject = Page "Sales & Receivables Setup";
                }
                action("Customer Structure List")
                {
                    Caption = 'Customer Structure List';
                    Image = Hierarchy;
                    RunObject = Page "Customer Structure List";
                }
                action("IC Setup")
                {
                    Caption = 'IC Setup';
                    Image = Setup;
                    RunObject = Page "IC Setup FN";
                }
                action("Marketing Setup")
                {
                    Caption = 'Marketing Setup';
                    Image = MarketingSetup;
                    RunObject = Page "Marketing Setup";
                }
                action("Fashion Setup")
                {
                    Caption = 'Fashion Setup';
                    Image = Setup;
                    RunObject = Page "Fashion Setup";
                }
                action("Fashion Dimensions")
                {
                    Caption = 'Fashion Dimensions';
                    Image = Dimensions;
                    RunObject = Page "Fashion Dimensions";
                }
                action("PDM Setup")
                {
                    Caption = 'PDM Setup';
                    Image = SetupList;
                    RunObject = Page "PDM Setup";
                }
                action("Inventory Setup")
                {
                    Caption = 'Inventory Setup';
                    Image = InventorySetup;
                    RunObject = Page "Inventory Setup";
                }
                action("Page BE.Warehouse Setup")
                {
                    Caption = 'Page BE.Warehouse Setup';
                    Image = InventorySetup;
                    RunObject = Page "BE.Warehouse Setup";
                }
                action("Providing Setup")
                {
                    Caption = 'Providing Setup';
                    Image = ProductionSetup;
                    RunObject = Page "Providing Setup";
                }
                action("Quality Check Setup")
                {
                    Caption = 'Quality Check Setup';
                    Image = Setup;
                    RunObject = Page "Quality Check Setup";
                }
                action("Print Container Setup")
                {
                    Caption = 'Print Container Setup';
                    Image = PrintForm;
                    RunObject = Page "Print Container Setup";
                }
                action("Change Log Setup")
                {
                    Caption = 'Change Log Setup';
                    Image = LogSetup;
                    RunObject = Page "Change Log Setup";
                }
                action("Document Search")
                {
                    Caption = 'Document Search';
                    Image = Find;
                    RunObject = Page "Document Search FN";
                }
                action("Advanced Inventory Information")
                {
                    Caption = 'Advanced Inventory Information';
                    Image = ItemTracing;
                    RunObject = Page "Advanced InventoryInformation";
                }
                action("Controll Line Company Setup")
                {
                    Caption = 'Controll Line Company Setup';
                    Image = SetupList;
                    RunObject = Page "Control Line Company Setup";
                }
            }
            group(History)
            {
                Caption = 'History';
                action(Navigate)
                {
                    Caption = 'Navigate';
                    Image = Navigate;
                    RunObject = Page Navigate;
                }
            }
            group(Warehouse)
            {
                Caption = 'Warehouse';
                action("Picking Scanpages")
                {
                    Caption = 'Picking Scanpages';
                    Image = PickWorksheet;
                    RunObject = Page Scanpage;
                }
            }
        }
        area(reporting)
        {
            group(Reports)
            {
                Caption = 'Reports';
                action("OLAP - Tops Flops List")
                {
                    Caption = 'Tops Flops List';
                    Image = Statistics;
                    RunObject = Report "Sales Analysis Dynamic";
                }
                action("OLAP - Tops Flops List Item")
                {
                    Caption = 'Tops Flops List Item';
                    Image = Statistics;
                    RunObject = Report "Sales Analysis Item";
                }
                action("OLAP - Tops Flops List Item Picture")
                {
                    Caption = 'Tops Flops List Item Picture';
                    Image = Statistics;
                    RunObject = Report "Sales Analysis Item Picture";
                }
                action("OLAP - Short Analysis")
                {
                    Caption = 'Short Analysis';
                    Image = Statistics;
                    RunObject = Report "Brief Info Dynamic";
                }
                action("OLAP - Analysis Month")
                {
                    Caption = 'Analysis Month';
                    Image = Statistics;
                    RunObject = Report "Brief Info by Month";
                }
                action("OLAP - KER")
                {
                    Caption = 'KER';
                    Image = Statistics;
                    RunObject = Report "Short Term Profit";
                }
                action("BI Test Tool")
                {
                    Caption = 'BI Test Tool';
                    Image = CompareCOA;
                    RunObject = Page "BI Test Tool List";
                }
                action("OLAP Setup")
                {
                    Caption = 'OLAP Setup';
                    Image = Setup;
                    RunObject = Page "OLAP - Setup Card";
                }
            }
        }
        area(embedding)
        {
            action("Sales Quotes")
            {
                Caption = 'Sales Quotes';
                Image = Quote;
                RunObject = Page "Sales Quotes";
            }
            action("Sales Orders")
            {
                Caption = 'Sales Orders';
                RunObject = Page "Sales Order List";
            }
            action(Customers)
            {
                Caption = 'Customers';
                RunObject = Page "Customer List";
            }
            action(Balance)
            {
                Caption = 'Balance';
                Image = Balance;
                RunObject = Page "Customer List";
                RunPageView = WHERE("Balance (LCY)" = FILTER(<> 0));
            }
            action("Purchase Orders")
            {
                Caption = 'Purchase Orders';
                RunObject = Page "Purchase Order List";
            }
            action("Purchase Invoices")
            {
                Caption = 'Purchase Invoices';
                RunObject = Page "Purchase Invoices";
            }
            action("Warehouse Receipts")
            {
                Caption = 'Warehouse Receipts';
                RunObject = Page "Warehouse Receipts";
            }
            action(Vendors)
            {
                Caption = 'Vendors';
                RunObject = Page "Vendor List";
            }
            action(Action1117300081)
            {
                Caption = 'Balance';
                Image = Balance;
                RunObject = Page "Vendor List";
                RunPageView = WHERE("Balance (LCY)" = FILTER(<> 0));
            }
            action(Items)
            {
                Caption = 'Items';
                RunObject = Page "Item List";
            }
        }
        area(sections)
        {
            group("Master Datas Items")
            {
                Caption = 'Master Datas Items';
                Image = SNInfo;
                action(Models)
                {
                    Caption = 'Models';
                    RunObject = Page "Model List";
                }
                action(Action1117300106)
                {
                    Caption = 'Items';
                    RunObject = Page "Item List";
                }
                action(Ingredients)
                {
                    Caption = 'Ingredients';
                    RunObject = Page "Ingredient List";
                }
                action("EAN List")
                {
                    Caption = 'EAN List';
                    RunObject = Page "EAN List";
                }
                action("Ident Numbers")
                {
                    Caption = 'Ident Numbers';
                    RunObject = Page "Ident Numbers List";
                }
                action(Bundles)
                {
                    Caption = 'Bundles';
                    RunObject = Page "Bundle List";
                }
                action("Sales Bonus Item")
                {
                    Caption = 'Sales Bonus Item';
                    RunObject = Page "Sales Bonus Item";
                }
                action("Stockkeeping Unit List")
                {
                    Caption = 'Stockkeeping Unit List';
                    RunObject = Page "Stockkeeping Unit List";
                }
            }
            group("Master Datas Goods")
            {
                Caption = 'Master Datas Goods';
                Image = SNInfo;
                action(Division)
                {
                    Caption = 'Division';
                    RunObject = Page Division;
                }
                action("Main Waregroup")
                {
                    Caption = 'Main Waregroup';
                    RunObject = Page "Main Waregroup";
                }
                action("Item Categories")
                {
                    Caption = 'Item Categories';
                    RunObject = Page "Item Categories";
                }
                action("Brands List")
                {
                    Caption = 'Brands List';
                    RunObject = Page "Brands List";
                }
                action("Size Runs List")
                {
                    Caption = 'Size Runs List';
                    RunObject = Page "Size Run List";
                }
                action("Country Size Translation")
                {
                    Caption = 'Country Size Translation';
                    RunObject = Page "Country Size Translation";
                }
                action(Colours)
                {
                    Caption = 'Colours';
                    RunObject = Page Colours;
                }
                action("Statistic Colours")
                {
                    Caption = 'Statistic Colours';
                    RunObject = Page "Statistic Colours";
                }
                action("Price Class")
                {
                    Caption = 'Price Class';
                    RunObject = Page "Price Class";
                }
                action("Rounded Prices List")
                {
                    Caption = 'Rounded Prices List';
                    RunObject = Page "Rounded Prices List";
                }
                action("Sales Bonus Codes")
                {
                    Caption = 'Sales Bonus Codes';
                    RunObject = Page "Sales Bonus";
                }
                action("Label Types")
                {
                    Caption = 'Label Types';
                    RunObject = Page "Label Type";
                }
                action("Units of Measure")
                {
                    Caption = 'Units of Measure';
                    RunObject = Page "Units of Measure";
                }
                action(Action1117300050)
                {
                    Caption = 'Fashion Dimensions';
                    RunObject = Page "Fashion Dimensions";
                }
            }
            group("Master Datas Other")
            {
                Caption = 'Master Datas Other';
                Image = SNInfo;
                action(Seasons)
                {
                    Caption = 'Seasons';
                    RunObject = Page Season;
                }
                action("Location List")
                {
                    Caption = 'Location List';
                    RunObject = Page "Location List";
                }
                action("Sales Zone")
                {
                    Caption = 'Sales Zone';
                    RunObject = Page "Sales Zone";
                }
                action("Location Ranking")
                {
                    Caption = 'Location Ranking';
                    RunObject = Page "Branch Ranking";
                }
                action("Standard Text Codes")
                {
                    Caption = 'Standard Text Codes';
                    RunObject = Page "Standard Text Codes";
                }
                action("Order Types")
                {
                    Caption = 'Order Types';
                    RunObject = Page "Order Types";
                }
                action("Base Calendar")
                {
                    Caption = 'Base Calendar';
                    RunObject = Page "Base Calendar List";
                }
                action(Currencies)
                {
                    Caption = 'Currencies';
                    RunObject = Page Currencies;
                }
                action("Fashion Document Source Tables")
                {
                    Caption = 'Fashion Document Source Tables';
                    RunObject = Page "Fashion Document Source Tables";
                }
                action("Fashion Document Attachment Types")
                {
                    Caption = 'Fashion Document Attachment Types';
                    RunObject = Page "Attachment Type";
                }
            }
            group("PDM Product Development")
            {
                Caption = 'PDM Product Development';
                Image = ProductDesign;
                Visible = false;
                action(Collection)
                {
                    Caption = 'Collection';
                    RunObject = Page "Collections List";
                }
                action("Models List")
                {
                    Caption = 'Models List';
                    RunObject = Page "Model List";
                }
                action("Calculations List")
                {
                    Caption = 'Calculations List';
                    RunObject = Page "Calculation List";
                }
                action(Action1117300035)
                {
                    Caption = 'Ingredients';
                    RunObject = Page "Ingredient List";
                }
                action("Production BOM List (Base)")
                {
                    Caption = 'Production BOM List (Base)';
                    RunObject = Page "Production BOM List";
                }
                action("Routing List")
                {
                    Caption = 'Routing List';
                    RunObject = Page "Routing List";
                }
                action(Employees)
                {
                    Caption = 'Employees';
                    RunObject = Page "Salespersons/Purchasers";
                }
            }
            group(Action1117300030)
            {
                Caption = 'PDM Setup';
                Image = Setup;
                Visible = false;
                action("Washing Labels")
                {
                    Caption = 'Washing Labels';
                    RunObject = Page "Washing Labels";
                }
                action("Sample Types")
                {
                    Caption = 'Sample Types';
                    RunObject = Page "Sample Type";
                }
                action("Model Procedur Taks")
                {
                    Caption = 'Model Procedur Taks';
                    RunObject = Page "Model Procedure Tasks";
                }
                action("Model Procedur Template")
                {
                    Caption = 'Model Procedur Template';
                    RunObject = Page "Model Procedure Template";
                }
                action("Admeasurement Scale Templates")
                {
                    Caption = 'Admeasurement Scale Templates';
                    RunObject = Page "Admeasurement Template List";
                }
                action("Admeas. Column Template")
                {
                    Caption = 'Admeas. Column Template';
                    RunObject = Page "Admeas. Column Template";
                }
                action("Property Groups")
                {
                    Caption = 'Property Groups';
                    RunObject = Page "Property Groups";
                }
                action(Properties)
                {
                    Caption = 'Properties';
                    RunObject = Page "Property Definitions";
                }
                action("Property Template")
                {
                    Caption = 'Property Template';
                    RunObject = Page "Property Template";
                }
                action("Material Class")
                {
                    Caption = 'Material Class';
                    RunObject = Page "Material Class";
                }
                action("Ingredient Content")
                {
                    Caption = 'Ingredient Content';
                    RunObject = Page "Ingredient Content";
                }
                action(Material)
                {
                    Caption = 'Material';
                    RunObject = Page "Material List";
                }
                action("Accessory Classes")
                {
                    Caption = 'Accessory Classes';
                    RunObject = Page "Accessory Classes";
                }
                action(Accessories)
                {
                    Caption = 'Accessories';
                    RunObject = Page Accessories;
                }
                action("Property Text Classes")
                {
                    Caption = 'Property Text Classes';
                    RunObject = Page "Property Text Class";
                }
                action("Property Text")
                {
                    Caption = 'Property Text';
                    RunObject = Page "Property Text Header";
                }
                action("Collection Themes")
                {
                    Caption = 'Collection Themes';
                    RunObject = Page "Collection Themes";
                }
                action("Program")
                {
                    Caption = 'Program';
                    RunObject = Page Program;
                }
                action("Target Groups")
                {
                    Caption = 'Target Groups';
                    RunObject = Page "Target Group";
                }
                action("Price Level")
                {
                    Caption = 'Price Level';
                    RunObject = Page "Price Level";
                }
                action("Calculation Templates")
                {
                    Caption = 'Calculation Templates';
                    RunObject = Page "Calculation Templates";
                }
                action("Label Type")
                {
                    Caption = 'Label Type';
                    RunObject = Page "Label Type";
                }
                action("Status Colours")
                {
                    Caption = 'Status Colours';
                    RunObject = Page "Status Colours";
                }
            }
            group(Purchase)
            {
                Caption = 'Purchase';
                Image = Purchasing;
                action(Action1119402061)
                {
                    Caption = 'Vendors';
                    RunObject = Page "Vendor List";
                }
                action(Contacts)
                {
                    Caption = 'Contacts';
                    RunObject = Page "Contact List";
                }
                action("Collections List")
                {
                    Caption = 'Collections List';
                    RunObject = Page "Collections List";
                }
                action("Retail Campaign")
                {
                    Caption = 'Retail Campaign';
                    RunObject = Page "Retail Action List";
                }
                action("Order Proposals")
                {
                    Caption = 'Order Proposals';
                    RunObject = Page "Order Proposal List";
                }
                action(Action1119402068)
                {
                    Caption = 'Purchase Orders';
                    RunObject = Page "Purchase Order List";
                }
                action("Purchase Return Orders")
                {
                    Caption = 'Purchase Return Orders';
                    RunObject = Page "Purchase Return Order List";
                }
                action("Purchase Cr. Memos")
                {
                    Caption = 'Purchase Cr. Memos';
                    RunObject = Page "Purchase Credit Memos";
                }
                action(Action1119402069)
                {
                    Caption = 'Purchase Invoices';
                    RunObject = Page "Purchase Invoices";
                }
                action("Print Jobs")
                {
                    Caption = 'Print Jobs';
                    RunObject = Page "Printjob List";
                }
                action("Component Providings")
                {
                    Caption = 'Component Providings';
                    RunObject = Page "Component Providing List";
                }
            }
            group("Purchase Setup")
            {
                Caption = 'Purchase Setup';
                Image = AdministrationSalesPurchases;
                action("Entry/Exit Points")
                {
                    Caption = 'Entry/Exit Points';
                    RunObject = Page "Entry/Exit Points";
                }
                action("Countries/Regions")
                {
                    Caption = 'Countries/Regions';
                    RunObject = Page "Countries/Regions";
                }
                action("Shipment Method")
                {
                    Caption = 'Shipment Method';
                    RunObject = Page "Shipment Methods";
                }
                action("Transport Method")
                {
                    Caption = 'Transport Method';
                    RunObject = Page "Transport Methods";
                }
                action("Shipping Agents")
                {
                    Caption = 'Shipping Agents';
                    RunObject = Page "Shipping Agents";
                }
                action("User Setup")
                {
                    Caption = 'User Setup';
                    RunObject = Page "User Setup";
                }
                action("Sanction Template List")
                {
                    Caption = 'Sanction Template List';
                    RunObject = Page "Sanction Template List";
                }
                action("Sanction Tasks")
                {
                    Caption = 'Sanction Tasks';
                    RunObject = Page "Sanction Task";
                }
            }
            group(Action1117300040)
            {
                Caption = 'Warehouse Receipts';
                Image = Intrastat;
                action(Action1117300041)
                {
                    Caption = 'Vendors';
                    RunObject = Page "Vendor List";
                }
                action(Action1117300062)
                {
                    Caption = 'Purchase Orders';
                    RunObject = Page "Purchase Order List";
                }
                action(Action1117300064)
                {
                    Caption = 'Purchase Invoices';
                    RunObject = Page "Purchase Invoices";
                }
                action("<Page Advice List>")
                {
                    Caption = 'Advice List';
                    RunObject = Page "Advice List";
                }
                action(Action1117300065)
                {
                    Caption = 'Warehouse Receipts';
                    RunObject = Page "Warehouse Receipts";
                }
                action("Receipt Book List")
                {
                    Caption = 'Receipt Book List';
                    RunObject = Page "Receipt Book List";
                }
                action("Sanction List")
                {
                    Caption = 'Sanction List';
                    RunObject = Page "Sanction List";
                }
            }
            group("Posted Purchase Documents")
            {
                Caption = 'Posted Purchase Documents';
                Image = FiledPosted;
                action("<Page Posted Advice List>")
                {
                    Caption = 'Posted Advice List';
                    RunObject = Page "Posted Advice List";
                }
                action("Posted Purchase Receipts")
                {
                    Caption = 'Posted Purchase Receipts';
                    RunObject = Page "Posted Purchase Receipts";
                }
                action("Posted Warehouse Receipts")
                {
                    Caption = 'Posted Warehouse Receipts';
                    RunObject = Page "Posted Whse. Receipt List";
                }
                action("Posted Purchase Invoices")
                {
                    Caption = 'Posted Purchase Invoices';
                    RunObject = Page "Posted Purchase Invoices";
                }
                action("Posted Return Shipments")
                {
                    Caption = 'Posted Return Shipments';
                    RunObject = Page "Posted Return Shipments";
                }
                action("Purchase Credit Memos")
                {
                    Caption = 'Purchase Credit Memos';
                    RunObject = Page "Posted Purchase Credit Memos";
                }
            }
            group(Sales)
            {
                Caption = 'Sales';
                Image = Sales;
                action(Action1117300024)
                {
                    Caption = 'Customers';
                    RunObject = Page "Customer List";
                }
                action(Action1119402072)
                {
                    Caption = 'Sales Quotes';
                    Image = Quote;
                    RunObject = Page "Sales Quotes";
                }
                action(Action1119402011)
                {
                    Caption = 'Sales Orders';
                    RunObject = Page "Sales Order List";
                }
                action("Sales Return Orders")
                {
                    Caption = 'Sales Return Orders';
                    RunObject = Page "Sales Return Order List";
                }
                action("Sales Credit Memos")
                {
                    Caption = 'Sales Credit Memos';
                    RunObject = Page "Sales Credit Memos";
                }
                action("Sales Invoices")
                {
                    Caption = 'Sales Invoices';
                    RunObject = Page "Sales Invoice List";
                }
                action("Commission Calculation")
                {
                    Caption = 'Commission Calculation';
                    RunObject = Page "Commission Calculation List";
                }
                action("Bill of Materials")
                {
                    Caption = 'Bill of Materials';
                    RunObject = Page "Assembly BOM";
                    Visible = false;
                }
                action("Customer Invoice Discount")
                {
                    Caption = 'Customer Invoice Discount';
                    RunObject = Page "Cust. Invoice Discounts";
                    Visible = false;
                }
                action("Correction Document List")
                {
                    Caption = 'Correction Document List';
                    RunObject = Page "Order Correction List";
                }
                action("Warehouse Shipment List")
                {
                    Caption = 'Warehouse Shipment List';
                    RunObject = Page "Warehouse Shipment List";
                }
                action("Collective Invoice Lists")
                {
                    Caption = 'Collective Invoice Lists';
                    RunObject = Page "Collective Invoice List List";
                }
            }
            group("Sales Setup")
            {
                Caption = 'Sales Setup';
                Image = AdministrationSalesPurchases;
                action("Standard Sales Codes")
                {
                    Caption = 'Standard Sales Codes';
                    RunObject = Page "Standard Sales Codes";
                    Visible = false;
                }
                action("Salespeople/Purchasers")
                {
                    Caption = 'Salespeople/Purchasers';
                    RunObject = Page "Salespersons/Purchasers";
                    Visible = false;
                }
                action(Agents)
                {
                    Caption = 'Agents';
                    RunObject = Page "Agent List";
                }
                action(Commission)
                {
                    Caption = 'Commission';
                    RunObject = Page "Commission List";
                }
                action("Customer Groups")
                {
                    Caption = 'Customer Groups';
                    RunObject = Page "Customer Group List";
                }
                action("Cancel Reasons")
                {
                    Caption = 'Cancel Reasons';
                    RunObject = Page "Cancel Reason";
                }
                action(Action50062)
                {
                    Caption = 'Order Types';
                    RunObject = Page "Order Types";
                }
                action("Payment Terms")
                {
                    Caption = 'Payment Terms';
                    RunObject = Page "Payment Terms";
                }
                action("Payment Methods")
                {
                    Caption = 'Payment Methods';
                    RunObject = Page "Payment Methods";
                }
                action("Shipping Agent")
                {
                    Caption = 'Shipping Agent';
                    RunObject = Page "Shipping Agents";
                }
                action("Shipment Methods")
                {
                    Caption = 'Shipment Methods';
                    RunObject = Page "Shipment Methods";
                }
                action(Versandeinheiten)
                {
                    Caption = 'Versandeinheiten';
                    RunObject = Page "Shipping Units";
                }
                action("Shipping Costs")
                {
                    Caption = 'Shipping Costs';
                    RunObject = Page "Shipping Costs";
                }
                action("Type of Send Invoices")
                {
                    Caption = 'Type of Send Invoices';
                    RunObject = Page "Type of Send Doucments";
                }
                action("Picking Proposal Batch Setup List")
                {
                    Caption = 'Picking Proposal Batch Setup List';
                    RunObject = Page "Pick. Prop. Batch Setup List";
                }
            }
            group("Posted Sales Documents")
            {
                Caption = 'Posted Sales Documents';
                Image = FiledPosted;
                action("Page Sales List Archive")
                {
                    Caption = 'Page Sales List Archive';
                    RunObject = Page "Sales List Archive";
                }
                action("Posted Sales Invoices")
                {
                    Caption = 'Posted Sales Invoices';
                    RunObject = Page "Posted Sales Invoices";
                }
                action("Posted Sales Shipments")
                {
                    Caption = 'Posted Sales Shipments';
                    RunObject = Page "Posted Sales Shipments";
                }
                action("Posted Sales Credit Memos")
                {
                    Caption = 'Posted Sales Credit Memos';
                    RunObject = Page "Posted Sales Credit Memos";
                }
                action("Posted Return Receipts")
                {
                    Caption = 'Posted Return Receipts';
                    RunObject = Page "Posted Return Receipts";
                }
                action("Posted Order Correction List")
                {
                    Caption = 'Posted Order Correction List';
                    RunObject = Page "Posted Order Correction List";
                }
                action("Posted Warehouse Shipments")
                {
                    Caption = 'Posted Warehouse Shipments';
                    RunObject = Page "Posted Whse. Shipment List";
                }
                action("Issued Reminders")
                {
                    Caption = 'Issued Reminders';
                    RunObject = Page "Issued Reminder List";
                }
                action("Commission Entries")
                {
                    Caption = 'Commission Entries';
                    RunObject = Page "Commission Entries";
                }
            }
            group(CRM)
            {
                Caption = 'CRM';
                Image = Marketing;
                action(Action50036)
                {
                    Caption = 'Contacts';
                    RunObject = Page "Contact List";
                }
                action(Action50037)
                {
                    Caption = 'Customers';
                    RunObject = Page "Customer List";
                }
                action(Campaign)
                {
                    Caption = 'Campaign';
                    RunObject = Page "Campaign List";
                }
                action("Retail Actions")
                {
                    Caption = 'Retail Actions';
                    RunObject = Page "Retail Action List";
                }
                action("Opportunity List")
                {
                    Caption = 'Opportunity List';
                    RunObject = Page "Opportunity List";
                }
                action(Segments)
                {
                    Caption = 'Segments';
                    RunObject = Page "Segment List";
                }
                action(Salespeople)
                {
                    Caption = 'Salespeople';
                    RunObject = Page "Salespersons/Purchasers";
                    RunPageView = WHERE("Purchaser Y/N" = CONST(false));
                }
                action(Teams)
                {
                    Caption = 'Teams';
                    RunObject = Page Teams;
                }
                action("Interaction Templates")
                {
                    Caption = 'Interaction Templates';
                    RunObject = Page "Interaction Templates";
                }
                action("Interaction Groups")
                {
                    Caption = 'Interaction Groups';
                    RunObject = Page "Interaction Groups";
                }
                action("Profile Questionnaires")
                {
                    Caption = 'Profile Questionnaires';
                    RunObject = Page "Profile Questionnaires";
                }
            }
            group("Retail Management")
            {
                Caption = 'Retail Management';
                Image = ResourcePlanning;
                action("Printjob List")
                {
                    Caption = 'Printjob List';
                    RunObject = Page "Printjob List";
                }
                action("Item Distribution List")
                {
                    Caption = 'Item Distribution List';
                    RunObject = Page "Item Distribution List";
                }
                action("Redistribution List")
                {
                    Caption = 'Redistribution List';
                    RunObject = Page "Redistribution List";
                }
                action("NOS Proposal List")
                {
                    Caption = 'NOS Proposal List';
                    RunObject = Page "NOS Proposal List";
                }
                action("Keep on Stock Quantity")
                {
                    Caption = 'Keep on Stock Quantity';
                    RunObject = Page "Keep in Stock Quantities";
                }
                action("NOS Correction Factor")
                {
                    Caption = 'NOS Correction Factor';
                    RunObject = Page "NOS Correction Factor";
                }
                action("NOS Sales Entry to Replenish")
                {
                    Caption = 'NOS Sales Entry to Replenish';
                    RunObject = Page "NOS Sales Entry to Replenish";
                }
                action("NOS Replenishment")
                {
                    Caption = 'NOS Replenishment';
                    RunObject = Page "Replenishment List";
                }
                action("Item Journals")
                {
                    Caption = 'Item Journals';
                    RunObject = Page "Item Journal Batches";
                }
                action("Price Management")
                {
                    Caption = 'Price Management';
                    RunObject = Page "Price Management List";
                }
                action("Posted Price Management")
                {
                    Caption = 'Posted Price Management';
                    RunObject = Page "Posted Price Management List";
                }
            }
            group(Action138)
            {
                Caption = 'Warehouse';
                Image = Intrastat;
                action(Action1119402019)
                {
                    Caption = 'Warehouse Receipts';
                    RunObject = Page "Warehouse Receipts";
                }
                action(Advice)
                {
                    Caption = 'Advice';
                    RunObject = Page "Advice List";
                }
                action("Picking Proposals")
                {
                    Caption = 'Picking Proposals';
                    RunObject = Page "Picking Proposal List";
                }
                action(Action1119402021)
                {
                    Caption = 'Warehouse Shipment List';
                    RunObject = Page "Warehouse Shipment List";
                }
                action("Package List")
                {
                    Caption = 'Package List';
                    RunObject = Page "Package List";
                }
                action("Transfer Orders")
                {
                    Caption = 'Transfer Orders';
                    Image = Document;
                    RunObject = Page "Transfer Orders";
                }
                action("Posted Transfer Shipments")
                {
                    Caption = 'Posted Transfer Shipments';
                    RunObject = Page "Posted Transfer Shipments";
                }
                action("Posted Transfer Receipts")
                {
                    Caption = 'Posted Transfer Receipts';
                    RunObject = Page "Posted Transfer Receipts";
                }
                action("Quality Checks")
                {
                    Caption = 'Quality Checks';
                    RunObject = Page "Quality Checks";
                }
            }
            group("Whse. Setup")
            {
                Caption = 'Whse. Setup';
            }
            group("Phys. Inventory")
            {
                Caption = 'Phys. Inventory';
                Image = Confirm;
                action("Phys. Inventory Management")
                {
                    Caption = 'Phys. Inventory Management';
                    RunObject = Page "Phys. Inventory Management";
                }
                action("Phys. Inventory Order List")
                {
                    Caption = 'Phys. Inventory Order List';
                    RunObject = Page "Physical Inventory Orders";
                }
                action("Phys. Inventory Recording List")
                {
                    Caption = 'Phys. Inventory Recording List';
                    RunObject = Page "Phys. Inventory Recording List";
                }
                action("Posted Phys. Inventory Management")
                {
                    Caption = 'Posted Phys. Inventory Management';
                    RunObject = Page "Phys. Inventory Date Archive";
                }
                action("Posted Phys. Invt. Order List")
                {
                    Caption = 'Posted Phys. Invt. Order List';
                    RunObject = Page "Posted Phys. Invt. Order List";
                }
                action("Posted Phys. Inventory Recording List")
                {
                    Caption = 'Posted Phys. Inventory Recording List';
                    RunObject = Page "Posted Phys. Invt. Rec. List";
                }
            }
            group("EDI with Vendors")
            {
                Caption = 'EDI with Vendors';
                Image = AdministrationSalesPurchases;
                Visible = false;
                action("EDI File Browser")
                {
                    Caption = 'EDI File Browser';
                    RunObject = Page "EDI File Browser";
                }
                action("IN PRICAT List")
                {
                    Caption = 'IN PRICAT List';
                    RunObject = Page "IN PRICAT List";
                }
                action("IN ORDRSP List")
                {
                    Caption = 'IN ORDRSP List';
                    RunObject = Page "IN ORDRSP List";
                }
                action("IN DESADV List")
                {
                    Caption = 'IN DESADV List';
                    RunObject = Page "IN DESADV List";
                }
                action("IN INVOIC List")
                {
                    Caption = 'IN INVOIC List';
                    RunObject = Page "IN INVOIC List";
                }
                action("OUT ORDERS List")
                {
                    Caption = 'OUT ORDERS List';
                    RunObject = Page "OUT ORDERS List";
                }
                action("OUT INVRPT List")
                {
                    Caption = 'OUT INVRPT List';
                    RunObject = Page "OUT INVRPT List";
                }
                action("OUT SLSRPT List")
                {
                    Caption = 'OUT SLSRPT List';
                    RunObject = Page "OUT SLSRPT List";
                }
            }
            group("EDI with Customers")
            {
                Caption = 'EDI with Customers';
                Image = AdministrationSalesPurchases;
                Visible = false;
                action(Action5079275)
                {
                    Caption = 'EDI File Browser';
                    RunObject = Page "EDI File Browser";
                }
                action("IN ORDERS")
                {
                    Caption = 'IN ORDERS';
                    RunObject = Page "IN ORDERS List";
                }
                action("IN INVRPT")
                {
                    Caption = 'IN INVRPT';
                    RunObject = Page "IN INVRPT List";
                }
                action("IN SLSRPT")
                {
                    Caption = 'IN SLSRPT';
                    RunObject = Page "IN SLSRPT List";
                }
                action("OUT PRICAT")
                {
                    Caption = 'OUT PRICAT';
                    RunObject = Page "OUT PRICAT List";
                }
                action("OUT ORDRSP")
                {
                    Caption = 'OUT ORDRSP';
                    RunObject = Page "OUT ORDRSP List";
                }
                action("OUT DESADV")
                {
                    Caption = 'OUT DESADV';
                    RunObject = Page "OUT DESADV List";
                }
                action("OUT INVOIC")
                {
                    Caption = 'OUT INVOIC';
                    RunObject = Page "OUT INVOIC List";
                }
            }
            group(Finance)
            {
                Caption = 'Finance';
                Image = Journals;
                action("Chart of Accounts")
                {
                    Caption = 'Chart of Accounts';
                    RunObject = Page "Chart of Accounts";
                }
                action("Bank Accounts")
                {
                    Caption = 'Bank Accounts';
                    RunObject = Page "Bank Account List";
                }
                action(Action144)
                {
                    Caption = 'Currencies';
                    RunObject = Page Currencies;
                }
                action("Accounting Periods")
                {
                    Caption = 'Accounting Periods';
                    Image = AccountingPeriods;
                    RunObject = Page "Accounting Periods";
                }
                action(Dimensions)
                {
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    RunObject = Page Dimensions;
                }
                action("Bank Account Posting Groups")
                {
                    Caption = 'Bank Account Posting Groups';
                    RunObject = Page "Bank Account Posting Groups";
                }
                action("VAT Statements")
                {
                    Caption = 'VAT Statements';
                    RunObject = Page "VAT Statement Names";
                }
                action(Customer)
                {
                    Caption = 'Customer';
                    RunObject = Page "Customer List";
                }
                action(Vendor)
                {
                    Caption = 'Vendor';
                    RunObject = Page "Vendor List";
                }
            }
            group(Planning)
            {
                Caption = 'Planning';
                Image = ResourcePlanning;
                action("Planning Documents")
                {
                    Caption = 'Planning Documents';
                    RunObject = Page "Planning Documents";
                }
                action("Einrichtung Layout")
                {
                    Caption = 'Einrichtung Layout';
                    RunObject = Page "Planning Layout Templates";
                }
                action("Einrichtung Planungsebenen")
                {
                    Caption = 'Einrichtung Planungsebenen';
                    RunObject = Page "Planning Levels";
                }
                action("Einrichtung Geschäftsjahr")
                {
                    Caption = 'Einrichtung Geschäftsjahr';
                    RunObject = Page "Financial Year";
                }
                action("Einrichtung Planungstypen")
                {
                    Caption = 'Einrichtung Planungstypen';
                    RunObject = Page "Planning Type";
                }
                action("Einrichtung Export Feldreferenzen")
                {
                    Caption = 'Einrichtung Export Feldreferenzen';
                    RunObject = Page "Planning Export Fieldreference";
                }
                action(Planungsposten)
                {
                    Caption = 'Planungsposten';
                    RunObject = Page "Planning Entries (DWH)";
                }
            }
            group(Journals)
            {
                Caption = 'Journals';
                Image = Journals;
                action(Action5079200)
                {
                    Caption = 'Item Journals';
                    RunObject = Page "Item Journal Batches";
                }
                action("Purchase Journals")
                {
                    Caption = 'Purchase Journals';
                    RunObject = Page "General Journal Batches";
                    RunPageView = WHERE("Template Type" = CONST(Purchases),
                                        Recurring = CONST(false));
                }
                action("Sales Journals")
                {
                    Caption = 'Sales Journals';
                    RunObject = Page "General Journal Batches";
                    RunPageView = WHERE("Template Type" = CONST(Sales),
                                        Recurring = CONST(false));
                }
                action("Cash Receipt Journals")
                {
                    Caption = 'Cash Receipt Journals';
                    Image = Journals;
                    RunObject = Page "General Journal Batches";
                    RunPageView = WHERE("Template Type" = CONST("Cash Receipts"),
                                        Recurring = CONST(false));
                }
                action("Payment Journals")
                {
                    Caption = 'Payment Journals';
                    Image = Journals;
                    RunObject = Page "General Journal Batches";
                    RunPageView = WHERE("Template Type" = CONST(Payments),
                                        Recurring = CONST(false));
                }
                action("IC General Journals")
                {
                    Caption = 'IC General Journals';
                    RunObject = Page "General Journal Batches";
                    RunPageView = WHERE("Template Type" = CONST(Intercompany),
                                        Recurring = CONST(false));
                }
                action("General Journals")
                {
                    Caption = 'General Journals';
                    RunObject = Page "General Journal Batches";
                    RunPageView = WHERE("Template Type" = CONST(General),
                                        Recurring = CONST(false));
                }
                action("Intrastat Journals")
                {
                    Caption = 'Intrastat Journals';
                    RunObject = Page "Intrastat Jnl. Batches";
                }
            }
            group(Intercompany)
            {
                Caption = 'Intercompany';
                Visible = false;
                action("IC Partner")
                {
                    Caption = 'IC Partner';
                    RunObject = Page "IC Partner List";
                }
                action("IC Chart of Accounts")
                {
                    Caption = 'IC Chart of Accounts';
                    RunObject = Page "IC Chart of Accounts";
                }
                action("IC Dimensions")
                {
                    Caption = 'IC Dimensions';
                    RunObject = Page "IC Dimensions";
                }
                action(Action1117300216)
                {
                    Caption = 'IC General Journals';
                    RunObject = Page "General Journal Batches";
                    RunPageView = WHERE("Template Type" = CONST(Intercompany),
                                        Recurring = CONST(false));
                }
                action(Action1117300046)
                {
                    Caption = 'Vendors';
                    RunObject = Page "Vendor List";
                }
                action("Purchase Invoice List")
                {
                    Caption = 'Purchase Invoice List';
                    RunObject = Page "Purchase Invoices";
                }
                action("Purchase Return Order List")
                {
                    Caption = 'Purchase Return Order List';
                    RunObject = Page "Purchase Return Orders";
                }
                action(Action1117300210)
                {
                    Caption = 'Customers';
                    RunObject = Page "Customer List";
                }
                action("Sales Invoice List")
                {
                    Caption = 'Sales Invoice List';
                    RunObject = Page "Sales Invoice List";
                }
                action("Sales Return Order List")
                {
                    Caption = 'Sales Return Order List';
                    RunObject = Page "Sales Return Orders";
                }
                action("Handled IC Inbox Transactions")
                {
                    Caption = 'Handled IC Inbox Transactions';
                    RunObject = Page "Handled IC Inbox Transactions";
                }
                action("Handled IC Outbox Transactions")
                {
                    Caption = 'Handled IC Outbox Transactions';
                    RunObject = Page "Handled IC Outbox Transactions";
                }
            }
            group("NAS Job Queues")
            {
                Caption = 'NAS Job Queues';
                action("Control Lines NAS")
                {
                    Caption = 'Control Lines NAS';
                    RunObject = Page "Control Lines Job Queue";
                }
                action("Job Queue Categories")
                {
                    Caption = 'Job Queue Categories';
                    RunObject = Page "Job Queue Category List";
                }
                action("Job Queue Entries")
                {
                    Caption = 'Job Queue Entries';
                    RunObject = Page "Job Queue Entries";
                }
                action("Job Queue Statistic")
                {
                    Caption = 'Job Queue Statistic';
                    Image = Statistics;
                    RunObject = Page "Job Queue Statistic";
                }
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';
                action("Control Lines WWS")
                {
                    Caption = 'Control Lines WWS';
                    RunObject = Page "Control Lines WWS";
                }
                action("Control Lines EDI")
                {
                    Caption = 'Control Lines EDI';
                    RunObject = Page "Control Lines EDI";
                }
                action("Control Lines IC")
                {
                    Caption = 'Control Lines IC';
                    RunObject = Page "Control Lines IC";
                }
                action(Action5079279)
                {
                    Caption = 'Control Lines NAS';
                    RunObject = Page "Control Lines Job Queue";
                }
                action("Control Lines FICO")
                {
                    Caption = 'Control Lines FICO';
                    RunObject = Page "Control Lines FICO";
                }
                action("<Page Control Line Company Setup>")
                {
                    Caption = 'Controll Line Company Setup';
                    Image = SetupList;
                    RunObject = Page "Control Line Company Setup";
                }
            }
            group("Printer Selection")
            {
                Caption = 'Printer Selection';
            }
            group("User Management")
            {
                Caption = 'User Management';
                Image = Setup;
                action(User)
                {
                    Caption = 'User';
                    RunObject = Page Users;
                }
                action(Action1119402053)
                {
                    Caption = 'User Setup';
                    RunObject = Page "User Setup";
                }
                action("User Personalization")
                {
                    Caption = 'User Personalization';
                    RunObject = Page "User Personalization List";
                }
                action(Profiles)
                {
                    Caption = 'Profiles';
                    RunObject = Page "Profile List";
                }
                action("ermission Sets")
                {
                    Caption = 'ermission Sets';
                    RunObject = Page "Permission Sets";
                }
            }
        }
    }
}

