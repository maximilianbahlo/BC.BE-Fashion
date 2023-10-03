/// <summary>
/// [rolecenter]
/// Modules: 
/// </summary>
page 5232620 "BET FN Fashion Role Center"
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
                part(Control1117300009; "BET FN Purchaser Activities")
                {
                    ApplicationArea = All;
                }
                part(Control1117300010; "BET FN Sales Agent Activities")
                {
                    ApplicationArea = All;
                }
                part(Control5079274; "Report Inbox Part")
                {
                    ApplicationArea = All;
                }
                systempart(Control1901377608; MyNotes)
                {
                    ApplicationArea = All;
                }
            }
            group(Control1900724708)
            {
                ShowCaption = false;
                part(Control5079241; "Generic Chart")
                {
                    ApplicationArea = All;
                    AccessByPermission = TableData "Acc. Schedule Name" = R;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by BusinessPerformance';
                    Visible = false;
                    ObsoleteTag = '22.5';
                }
                part(BusinessPerformance; "Help And Chart Wrapper")
                {
                    ApplicationArea = All;
                }
                part(PowerBIEmbeddedReportPart; "Power BI Embedded Report Part")
                {
                    ApplicationArea = Basic, Suite;
                }
                part(Control98; "Power BI Report Spinner Part")
                {
                    ApplicationArea = Basic, Suite;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by PowerBIEmbeddedReportPart';
                    Visible = false;
                    ObsoleteTag = '21.0';
                }
                part(Control1907692008; "My Customers")
                {
                    ApplicationArea = All;
                }
                part(Control1902476008; "My Vendors")
                {
                    ApplicationArea = All;
                }
                part(Control1905989608; "My Items")
                {
                    ApplicationArea = All;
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
                    ApplicationArea = All;
                    Caption = 'Company Information';
                    Tooltip = 'Company Information';
                    Image = CompanyInformation;
                    RunObject = Page "Company Information";
                }
                action("General Ledger Setup")
                {
                    ApplicationArea = All;
                    Caption = 'General Ledger Setup';
                    Tooltip = 'General Ledger Setup';
                    Image = GeneralPostingSetup;
                    RunObject = Page "General Ledger Setup";
                }
                action("Purchases & Payables Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Purchases & Payables Setup';
                    ToolTip = 'Purchases & Payables Setup';
                    Image = ReceivablesPayablesSetup;
                    RunObject = Page "Purchases & Payables Setup";
                }
                action("Sales & Receivables Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Sales & Receivables Setup';
                    ToolTip = 'Sales & Receivables Setup';
                    Image = ReceivablesPayablesSetup;
                    RunObject = Page "Sales & Receivables Setup";
                }
                action("Customer Structure List")
                {
                    ApplicationArea = All;
                    Caption = 'Customer Structure List';
                    Tooltip = 'Customer Structure List';
                    Image = Hierarchy;
                    RunObject = Page "BET FN Customer Structure List";
                }
                action("IC Setup")
                {
                    ApplicationArea = All;
                    Caption = 'IC Setup';
                    Tooltip = 'IC Setup';
                    Image = Setup;
                    RunObject = Page "BET FN Intercompany Setup FN";
                }
                action("Marketing Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Marketing Setup';
                    Tooltip = 'Marketing Setup';
                    Image = MarketingSetup;
                    RunObject = Page "Marketing Setup";
                }
                action("Fashion Setup")
                {
                    ApplicationArea = All;
                    Caption = 'BE-Fashion Setup';
                    Tooltip = 'BE-Fashion Setup';
                    Image = Setup;
                    RunObject = Page "BET FN Fashion Setup";
                }
                action("Fashion Dimensions")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimensions';
                    Tooltip = 'Fashion Dimensions';
                    Image = Dimensions;
                    RunObject = Page "BET FN Fashion Dimensions";
                }
                action("PDM Setup")
                {
                    ApplicationArea = All;
                    Caption = 'PDM Setup';
                    Tooltip = 'PDM Setup';
                    Image = SetupList;
                    RunObject = Page "BET FN PDM Setup";
                }
                action("Inventory Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Inventory Setup';
                    Tooltip = 'Inventory Setup';
                    Image = InventorySetup;
                    RunObject = Page "Inventory Setup";
                }
                action("Page BE.Warehouse Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Page BE.Warehouse Setup';
                    Tooltip = 'Page BE.Warehouse Setup';
                    Image = InventorySetup;
                    RunObject = Page "BET FN BE Warehouse Setup";
                }
                action("Providing Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Providing Setup';
                    Tooltip = 'Providing Setup';
                    Image = ProductionSetup;
                    RunObject = Page "BET FN Providing Setup";
                }
                action("Quality Check Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Quality Check Setup';
                    Tooltip = 'Quality Check Setup';
                    Image = Setup;
                    RunObject = Page "BET FN Quality Check Setup";
                }
                action("Print Container Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Print Container Setup';
                    Tooltip = 'Print Container Setup';
                    Image = PrintForm;
                    RunObject = Page "BET FN Print Container Setup";
                }
                action("Change Log Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Change Log Setup';
                    Tooltip = 'Change Log Setup';
                    Image = LogSetup;
                    RunObject = Page "Change Log Setup";
                }
                action("Document Search")
                {
                    ApplicationArea = All;
                    Caption = 'Document Search';
                    Tooltip = 'Document Search';
                    Image = Find;
                    RunObject = Page "BET FN Document Search Fashion";
                }
                action("Advanced Inventory Information")
                {
                    ApplicationArea = All;
                    Caption = 'Advanced Inventory Information';
                    Tooltip = 'Advanced Inventory Information';
                    Image = ItemTracing;
                    RunObject = Page "BET FN Advanced Inventory Info";
                }
                action("Controll Line Company Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Controll Line Company Setup';
                    Tooltip = 'Controll Line Company Setup';
                    Image = SetupList;
                    RunObject = Page "BET FN Control Line Co Setup";
                }
            }
            group(History)
            {
                Caption = 'History';
                action(Navigate)
                {
                    ApplicationArea = All;
                    Caption = 'Navigate';
                    Tooltip = 'Navigate';
                    Image = Navigate;
                    RunObject = Page Navigate;
                }
            }
            group(Warehouse)
            {
                Caption = 'Warehouse';
                action("Picking Scanpages")
                {
                    ApplicationArea = All;
                    Caption = 'Picking Scanpages';
                    Tooltip = 'Picking Scanpages';
                    Image = PickWorksheet;
                    RunObject = Page "BET FN Scanpage";
                }
            }
        }
        area(embedding)
        {
            action("Sales Quotes")
            {
                ApplicationArea = All;
                Caption = 'Sales Quotes';
                Tooltip = 'Sales Quotes';
                Image = Quote;
                RunObject = Page "Sales Quotes";
            }
            action("Sales Orders")
            {
                ApplicationArea = All;
                Caption = 'Sales Orders';
                Tooltip = 'Sales Orders';
                RunObject = Page "Sales Order List";
            }
            action(Customers)
            {
                ApplicationArea = All;
                Caption = 'Customers';
                Tooltip = 'Customers';
                RunObject = Page "Customer List";
            }
            action(Balance)
            {
                ApplicationArea = All;
                Caption = 'Balance';
                Tooltip = 'Balance';
                Image = Balance;
                RunObject = Page "Customer List";
                RunPageView = WHERE("Balance (LCY)" = FILTER(<> 0));
            }
            action("Purchase Orders")
            {
                ApplicationArea = All;
                Caption = 'Purchase Orders';
                Tooltip = 'Purchase Orders';
                RunObject = Page "Purchase Order List";
            }
            action("Purchase Invoices")
            {
                ApplicationArea = All;
                Caption = 'Purchase Invoices';
                Tooltip = 'Purchase Invoices';
                RunObject = Page "Purchase Invoices";
            }
            action("Warehouse Receipts")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Receipts';
                Tooltip = 'Warehouse Receipts';
                RunObject = Page "Warehouse Receipts";
            }
            action(Vendors)
            {
                ApplicationArea = All;
                Caption = 'Vendors';
                Tooltip = 'Vendors';
                RunObject = Page "Vendor List";
            }
            action(Action1117300081)
            {
                ApplicationArea = All;
                Caption = 'Balance';
                Tooltip = 'Balance';
                Image = Balance;
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Balance2';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
                RunObject = Page "Vendor List";
                RunPageView = WHERE("Balance (LCY)" = FILTER(<> 0));
            }
            action(Balance2)
            {
                ApplicationArea = All;
                Caption = 'Balance';
                Tooltip = 'Balance.';
                Image = Balance;
                RunObject = Page "Vendor List";
                RunPageView = WHERE("Balance (LCY)" = FILTER(<> 0));
            }
            action(Items)
            {
                ApplicationArea = All;
                Caption = 'Items';
                Tooltip = 'Items';
                RunObject = Page "Item List";
            }
        }
        area(sections)
        {
            group("Master Data Items")
            {
                Caption = 'Master Data Items';
                Image = SNInfo;
                action(Models)
                {
                    ApplicationArea = All;
                    Caption = 'Models';
                    Tooltip = 'Models';
                    RunObject = Page "BET FN Model List";
                }
                action(Action1117300106)
                {
                    ApplicationArea = All;
                    Caption = 'Items';
                    Tooltip = 'Items';
                    RunObject = Page "Item List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Item List';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Item List")
                {
                    ApplicationArea = All;
                    Caption = 'Items';
                    Tooltip = 'Items.';
                    RunObject = Page "Item List";
                }
                action(Ingredients)
                {
                    ApplicationArea = All;
                    Caption = 'Ingredients';
                    Tooltip = 'Ingredients';
                    RunObject = Page "BET FN Ingredient List";
                }
                action("EAN List")
                {
                    ApplicationArea = All;
                    Caption = 'EAN Codes';
                    Tooltip = 'Open the list of EAN Codes.';
                    RunObject = Page "BET FN EAN List";
                }
                action("Ident Numbers")
                {
                    ApplicationArea = All;
                    Caption = 'Ident Numbers';
                    Tooltip = 'Ident Numbers';
                    RunObject = Page "BET FN Identification Nos Lt";
                }
                action(Bundles)
                {
                    ApplicationArea = All;
                    Caption = 'Bundles';
                    Tooltip = 'Bundles';
                    RunObject = Page "BET FN Bundle List";
                }
                action("Sales Bonus Item")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Bonus Item';
                    Tooltip = 'Sales Bonus Item';
                    RunObject = Page "BET FN Sales Bonus Item";
                }
                action("Stockkeeping Unit List")
                {
                    ApplicationArea = All;
                    Caption = 'Stockkeeping Units';
                    Tooltip = 'Stockkeeping Units';
                    RunObject = Page "Stockkeeping Unit List";
                }
            }
            group("Master Data Goods")
            {
                Caption = 'Master Data Goods';
                Image = SNInfo;
                action(Division)
                {
                    ApplicationArea = All;
                    Caption = 'Divisions';
                    Tooltip = 'Divisions';
                    RunObject = Page "BET FN Division";
                }
                action("Main Waregroup")
                {
                    ApplicationArea = All;
                    Caption = 'Main Waregroups';
                    Tooltip = 'Main Waregroups';
                    RunObject = Page "BET FN Main Waregroup";
                }
                action("Item Categories")
                {
                    ApplicationArea = All;
                    Caption = 'Item Categories';
                    Tooltip = 'Item Categories';
                    RunObject = Page "Item Categories";
                }
                action("Brands List")
                {
                    ApplicationArea = All;
                    Caption = 'Brands';
                    Tooltip = 'Brands';
                    RunObject = Page "BET FN Brands List";
                }
                action("Size Runs List")
                {
                    ApplicationArea = All;
                    Caption = 'Size Runs';
                    Tooltip = 'Size Runs';
                    RunObject = Page "BET FN Size Run List";
                }
                action("Country Size Translation")
                {
                    ApplicationArea = All;
                    Caption = 'Country Size Translation';
                    Tooltip = 'Country Size Translation';
                    RunObject = Page "BET FN Country Size Tranln";
                }
                action(Colours)
                {
                    ApplicationArea = All;
                    Caption = 'Colours';
                    Tooltip = 'Colours';
                    RunObject = Page "BET FN Colours";
                }
                action("Statistic Colours")
                {
                    ApplicationArea = All;
                    Caption = 'Statistic Colours';
                    Tooltip = 'Statistic Colours';
                    RunObject = Page "BET FN Statistic Colours";
                }
                action("Price Class")
                {
                    ApplicationArea = All;
                    Caption = 'Price Class';
                    Tooltip = 'Price Class';
                    RunObject = Page "BET FN Price Classification";
                }
                action("Rounded Prices List")
                {
                    ApplicationArea = All;
                    Caption = 'Rounded Prices List';
                    Tooltip = 'Rounded Prices List';
                    RunObject = Page "BET FN Rounded Prices List";
                }
                action("Sales Bonus Codes")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Bonus Codes';
                    Tooltip = 'Sales Bonus Codes';
                    RunObject = Page "BET FN Sales Bonus";
                }
                action("Label Types")
                {
                    ApplicationArea = All;
                    Caption = 'Label Types';
                    Tooltip = 'Label Types';
                    RunObject = Page "BET FN Label Type";
                }
                action("Units of Measure")
                {
                    ApplicationArea = All;
                    Caption = 'Units of Measure';
                    Tooltip = 'Units of Measure';
                    RunObject = Page "Units of Measure";
                }
                action(Action1117300050)
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimensions';
                    Tooltip = 'Fashion Dimensions';
                    RunObject = Page "BET FN Fashion Dimensions";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Fashion Dimensions2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Fashion Dimensions2")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimensions';
                    Tooltip = 'Fashion Dimensions.';
                    RunObject = Page "BET FN Fashion Dimensions";
                }
            }
            group("Master Data Other")
            {
                Caption = 'Master Data Other';
                Image = SNInfo;
                action(Seasons)
                {
                    ApplicationArea = All;
                    Caption = 'Seasons';
                    Tooltip = 'Seasons';
                    RunObject = Page "BET FN Season";
                }
                action("Location List")
                {
                    ApplicationArea = All;
                    Caption = 'Locations';
                    Tooltip = 'Locations';
                    RunObject = Page "Location List";
                }
                action("Sales Zone")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Zone';
                    Tooltip = 'Sales Zone';
                    RunObject = Page "BET FN Sales Zone";
                }
                action("Location Ranking")
                {
                    ApplicationArea = All;
                    Caption = 'Location Ranking';
                    Tooltip = 'Location Ranking';
                    RunObject = Page "BET FN Branch Ranking";
                }
                action("Standard Text Codes")
                {
                    ApplicationArea = All;
                    Caption = 'Standard Text Codes';
                    Tooltip = 'Standard Text Codes';
                    RunObject = Page "Standard Text Codes";
                }
                action("Order Types")
                {
                    ApplicationArea = All;
                    Caption = 'Order Types';
                    Tooltip = 'Order Types';
                    RunObject = Page "BET FN Order Types";
                }
                action("Base Calendar")
                {
                    ApplicationArea = All;
                    Caption = 'Base Calendar';
                    Tooltip = 'Base Calendar';
                    RunObject = Page "Base Calendar List";
                }
                action(Currencies)
                {
                    ApplicationArea = All;
                    Caption = 'Currencies';
                    Tooltip = 'Currencies';
                    RunObject = Page Currencies;
                }
                action("Fashion Document Source Tables")
                {
                    ApplicationArea = All;
                    Caption = 'External Document Source Tables';
                    Tooltip = 'External Document Source Tables';
                    RunObject = Page "BET FN Fashion Doc Src Tabs";
                }
                action("Fashion Document Attachment Types")
                {
                    ApplicationArea = All;
                    Caption = 'External Document Attachment Types';
                    Tooltip = 'External Document Attachment Types';
                    RunObject = Page "BET FN Attachment Type";
                }
            }
            group("PDM Product Development")
            {
                Caption = 'PDM Product Development';
                Image = ProductDesign;
                Visible = false;
                action(Collection)
                {
                    ApplicationArea = All;
                    Caption = 'Collections';
                    Tooltip = 'Collections';
                    RunObject = Page "BET FN Collections List";
                }
                action("Models List")
                {
                    ApplicationArea = All;
                    Caption = 'Models';
                    Tooltip = 'Models';
                    RunObject = Page "BET FN Model List";
                }
                action("Calculations List")
                {
                    ApplicationArea = All;
                    Caption = 'Calculations';
                    Tooltip = 'Calculations';
                    RunObject = Page "BET FN Calculation List";
                }
                action(Action1117300035)
                {
                    ApplicationArea = All;
                    Caption = 'Ingredients';
                    Tooltip = 'Ingredients';
                    RunObject = Page "BET FN Ingredient List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Ingredient List';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Ingredient List")
                {
                    ApplicationArea = All;
                    Caption = 'Ingredients';
                    Tooltip = 'Ingredients.';
                    RunObject = Page "BET FN Ingredient List";
                }
                action("Production BOM List (Base)")
                {
                    ApplicationArea = All;
                    Caption = 'Production BOM List (Base)';
                    Tooltip = 'Production BOM List (Base)';
                    RunObject = Page "Production BOM List";
                }
                action("Routing List")
                {
                    ApplicationArea = All;
                    Caption = 'Routings';
                    Tooltip = 'Routings';
                    RunObject = Page "Routing List";
                }
                action(Employees)
                {
                    ApplicationArea = All;
                    Caption = 'Employees';
                    Tooltip = 'Employees';
                    RunObject = Page "Salespersons/Purchasers";
                }
            }
            group(Action1117300030)
            {
                Caption = 'PDM Setup';
                Image = Setup;
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group PDM Setup Group';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
                action("Washing Labels")
                {
                    ApplicationArea = All;
                    Caption = 'Washing Labels';
                    Tooltip = 'Washing Labels';
                    RunObject = Page "BET FN Washing Labels";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Washing Labels2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Sample Types")
                {
                    ApplicationArea = All;
                    Caption = 'Sample Types';
                    Tooltip = 'Sample Types';
                    RunObject = Page "BET FN Sample Type";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Sample Types2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Model Procedur Taks")
                {
                    ApplicationArea = All;
                    Caption = 'Model Procedure Taks';
                    Tooltip = 'Model Procedure Taks';
                    RunObject = Page "BET FN Model Procedure Tasks";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Model Procedure Tasks';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Model Procedur Template")
                {
                    ApplicationArea = All;
                    Caption = 'Model Procedure Template';
                    Tooltip = 'Model Procedure Template';
                    RunObject = Page "BET FN Model Procedure Tmplt";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Model Procedure Template';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Admeasurement Scale Templates")
                {
                    ApplicationArea = All;
                    Caption = 'Admeasurement Scale Templates';
                    Tooltip = 'Admeasurement Scale Templates';
                    RunObject = Page "BET FN Admeasurement Tmplt Lt";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Admeasurement Scale Templates2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Admeas. Column Template")
                {
                    ApplicationArea = All;
                    Caption = 'Admeas. Column Template';
                    Tooltip = 'Admeas. Column Template';
                    RunObject = Page "BET FN Admeasurement Col Tmplt";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Admeas. Column Template2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Property Groups")
                {
                    ApplicationArea = All;
                    Caption = 'Property Groups';
                    Tooltip = 'Property Groups';
                    RunObject = Page "BET FN Property Groups";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Property Groups2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action(Properties)
                {
                    ApplicationArea = All;
                    Caption = 'Properties';
                    Tooltip = 'Properties';
                    RunObject = Page "BET FN Property Definition";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Model Properties2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Property Template")
                {
                    ApplicationArea = All;
                    Caption = 'Property Template';
                    Tooltip = 'Property Template';
                    RunObject = Page "BET FN Property Template";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Property Template2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Material Class")
                {
                    ApplicationArea = All;
                    Caption = 'Material Class';
                    Tooltip = 'Material Class';
                    RunObject = Page "BET FN Material Classification";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Material Class2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Ingredient Content")
                {
                    ApplicationArea = All;
                    Caption = 'Ingredient Content';
                    Tooltip = 'Ingredient Content';
                    RunObject = Page "BET FN Ingredient Content";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Ingredient Content2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action(Material)
                {
                    ApplicationArea = All;
                    Caption = 'Materials';
                    Tooltip = 'Materials';
                    RunObject = Page "BET FN Material List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Material2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Accessory Classes")
                {
                    ApplicationArea = All;
                    Caption = 'Accessory Classes';
                    Tooltip = 'Accessory Classes';
                    RunObject = Page "BET FN Accessory Class";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Accessory Classes2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action(Accessories)
                {
                    ApplicationArea = All;
                    Caption = 'Accessories';
                    Tooltip = 'Accessories';
                    RunObject = Page "BET FN Accessory";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Accessories2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Property Text Classes")
                {
                    ApplicationArea = All;
                    Caption = 'Property Text Classes';
                    Tooltip = 'Property Text Classes';
                    RunObject = Page "BET FN Property Text Class";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Property Text Classes2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Property Text")
                {
                    ApplicationArea = All;
                    Caption = 'Property Text';
                    Tooltip = 'Property Text';
                    RunObject = Page "BET FN Property Text Header";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Property Text2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Collection Themes")
                {
                    ApplicationArea = All;
                    Caption = 'Collection Themes';
                    Tooltip = 'Collection Themes';
                    RunObject = Page "BET FN Collection Themes";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Collection Themes2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Program")
                {
                    ApplicationArea = All;
                    Caption = 'Program';
                    Tooltip = 'Program';
                    RunObject = Page "BET FN Program";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Program2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Target Groups")
                {
                    ApplicationArea = All;
                    Caption = 'Target Groups';
                    Tooltip = 'Target Groups';
                    RunObject = Page "BET FN Target Group";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Target Groups2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Price Level")
                {
                    ApplicationArea = All;
                    Caption = 'Price Level';
                    Tooltip = 'Price Level';
                    RunObject = Page "BET FN Price Level";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Price Level2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Calculation Templates")
                {
                    ApplicationArea = All;
                    Caption = 'Calculation Templates';
                    Tooltip = 'Calculation Templates';
                    RunObject = Page "BET FN Calculation Templates";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Calculation Templates2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Label Type")
                {
                    ApplicationArea = All;
                    Caption = 'Label Type';
                    Tooltip = 'Label Type';
                    RunObject = Page "BET FN Label Type";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Label Type2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Status Colours")
                {
                    ApplicationArea = All;
                    Caption = 'Status Colours';
                    Tooltip = 'Status Colours';
                    RunObject = Page "BET FN Status Colours";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Status Colours2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
            }
            group("PDM Setup Group")
            {
                Caption = 'PDM Setup';
                Image = Setup;
                Visible = false;
                action("Washing Labels2")
                {
                    ApplicationArea = All;
                    Caption = 'Washing Labels';
                    Tooltip = 'Washing Labels.';
                    RunObject = Page "BET FN Washing Labels";
                }
                action("Sample Types2")
                {
                    ApplicationArea = All;
                    Caption = 'Sample Types';
                    Tooltip = 'Sample Types.';
                    RunObject = Page "BET FN Sample Type";
                }
                action("Model Procedure Tasks")
                {
                    ApplicationArea = All;
                    Caption = 'Model Procedure Tasks';
                    Tooltip = 'Model Procedure Tasks.';
                    RunObject = Page "BET FN Model Procedure Tasks";
                }
                action("Model Procedure Template")
                {
                    ApplicationArea = All;
                    Caption = 'Model Procedure Template';
                    Tooltip = 'Model Procedure Template.';
                    RunObject = Page "BET FN Model Procedure Tmplt";
                }
                action("Admeasurement Scale Templates2")
                {
                    ApplicationArea = All;
                    Caption = 'Admeasurement Scale Templates';
                    Tooltip = 'Admeasurement Scale Templates.';
                    RunObject = Page "BET FN Admeasurement Tmplt Lt";
                }
                action("Admeas. Column Template2")
                {
                    ApplicationArea = All;
                    Caption = 'Admeas. Column Template';
                    Tooltip = 'Admeas. Column Template.';
                    RunObject = Page "BET FN Admeasurement Col Tmplt";
                }
                action("Property Groups2")
                {
                    ApplicationArea = All;
                    Caption = 'Property Groups';
                    Tooltip = 'Property Groups.';
                    RunObject = Page "BET FN Property Groups";
                }
                action(Properties2)
                {
                    ApplicationArea = All;
                    Caption = 'Properties';
                    Tooltip = 'Properties.';
                    RunObject = Page "BET FN Property Definition";
                }
                action("Property Template2")
                {
                    ApplicationArea = All;
                    Caption = 'Property Template';
                    Tooltip = 'Property Template.';
                    RunObject = Page "BET FN Property Template";
                }
                action("Material Class2")
                {
                    ApplicationArea = All;
                    Caption = 'Material Class';
                    Tooltip = 'Material Class.';
                    RunObject = Page "BET FN Material Classification";
                }
                action("Ingredient Content2")
                {
                    ApplicationArea = All;
                    Caption = 'Ingredient Content';
                    Tooltip = 'Ingredient Content.';
                    RunObject = Page "BET FN Ingredient Content";
                }
                action(Material2)
                {
                    ApplicationArea = All;
                    Caption = 'Materials';
                    Tooltip = 'Materials.';
                    RunObject = Page "BET FN Material List";
                }
                action("Accessory Classes2")
                {
                    ApplicationArea = All;
                    Caption = 'Accessory Classes';
                    Tooltip = 'Accessory Classes.';
                    RunObject = Page "BET FN Accessory Class";
                }
                action(Accessories2)
                {
                    ApplicationArea = All;
                    Caption = 'Accessories';
                    Tooltip = 'Accessories.';
                    RunObject = Page "BET FN Accessory";
                }
                action("Property Text Classes2")
                {
                    ApplicationArea = All;
                    Caption = 'Property Text Classes';
                    Tooltip = 'Property Text Classes.';
                    RunObject = Page "BET FN Property Text Class";
                }
                action("Property Text2")
                {
                    ApplicationArea = All;
                    Caption = 'Property Text';
                    Tooltip = 'Property Text.';
                    RunObject = Page "BET FN Property Text Header";
                }
                action("Collection Themes2")
                {
                    ApplicationArea = All;
                    Caption = 'Collection Themes';
                    Tooltip = 'Collection Themes.';
                    RunObject = Page "BET FN Collection Themes";
                }
                action("Program2")
                {
                    ApplicationArea = All;
                    Caption = 'Program';
                    Tooltip = 'Program.';
                    RunObject = Page "BET FN Program";
                }
                action("Target Groups2")
                {
                    ApplicationArea = All;
                    Caption = 'Target Groups';
                    Tooltip = 'Target Groups.';
                    RunObject = Page "BET FN Target Group";
                }
                action("Price Level2")
                {
                    ApplicationArea = All;
                    Caption = 'Price Level';
                    Tooltip = 'Price Level.';
                    RunObject = Page "BET FN Price Level";
                }
                action("Calculation Templates2")
                {
                    ApplicationArea = All;
                    Caption = 'Calculation Templates';
                    Tooltip = 'Calculation Templates.';
                    RunObject = Page "BET FN Calculation Templates";
                }
                action("Label Type2")
                {
                    ApplicationArea = All;
                    Caption = 'Label Type';
                    Tooltip = 'Label Type.';
                    RunObject = Page "BET FN Label Type";
                }
                action("Status Colours2")
                {
                    ApplicationArea = All;
                    Caption = 'Status Colours';
                    Tooltip = 'Status Colours.';
                    RunObject = Page "BET FN Status Colours";
                }
            }
            group(Purchase)
            {
                Caption = 'Purchase';
                Image = Purchasing;
                action(Action1119402061)
                {
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    Tooltip = 'Vendors';
                    RunObject = Page "Vendor List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Vendors';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action(Vendors2)
                {
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    Tooltip = 'Vendors.';
                    RunObject = Page "Vendor List";
                }
                action(Contacts)
                {
                    ApplicationArea = All;
                    Caption = 'Contacts';
                    Tooltip = 'Contacts';
                    RunObject = Page "Contact List";
                }
                action("Collections List")
                {
                    ApplicationArea = All;
                    Caption = 'Collections';
                    Tooltip = 'Collections';
                    RunObject = Page "BET FN Collections List";
                }
                action("Retail Campaign")
                {
                    ApplicationArea = All;
                    Caption = 'Retail Campaigns';
                    Tooltip = 'Retail Campaigns';
                    RunObject = Page "BET FN Retail Action List";
                }
                action("Order Proposals")
                {
                    ApplicationArea = All;
                    Caption = 'Order Proposals';
                    Tooltip = 'Order Proposals';
                    RunObject = Page "BET FN Order Proposal List";
                }
                action(Action1119402068)
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Orders';
                    Tooltip = 'Purchase Orders';
                    RunObject = Page "Purchase Order List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Purchase Orders2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Purchase Orders2")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Orders';
                    Tooltip = 'Purchase Orders.';
                    RunObject = Page "Purchase Order List";
                }
                action("Purchase Return Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Return Orders';
                    Tooltip = 'Purchase Return Orders';
                    RunObject = Page "Purchase Return Order List";
                }
                action("Purchase Cr. Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Cr. Memos';
                    Tooltip = 'Purchase Cr. Memos';
                    RunObject = Page "Purchase Credit Memos";
                }
                action(Action1119402069)
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Invoices';
                    Tooltip = 'Purchase Invoices';
                    RunObject = Page "Purchase Invoices";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Purchase Invoices2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Purchase Invoices2")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Invoices';
                    Tooltip = 'Purchase Invoices.';
                    RunObject = Page "Purchase Invoices";
                }
                action("Component Providings")
                {
                    ApplicationArea = All;
                    Caption = 'Component Providings';
                    Tooltip = 'Component Providings';
                    RunObject = Page "BET FN Component Providing Lt";
                }
                action("Receipt Difference")
                {
                    ApplicationArea = All;
                    Caption = 'Receipt Differences';
                    Tooltip = 'Management of Receipt Differences.';
                    RunObject = Page "BET FN Receipt Difference";
                }

            }
            group("Purchase Setup")
            {
                Caption = 'Purchase Setup';
                Image = AdministrationSalesPurchases;
                action("Entry/Exit Points")
                {
                    ApplicationArea = All;
                    Caption = 'Entry/Exit Points';
                    Tooltip = 'Entry/Exit Points';
                    RunObject = Page "Entry/Exit Points";
                }
                action("Countries/Regions")
                {
                    ApplicationArea = All;
                    Caption = 'Countries/Regions';
                    Tooltip = 'Countries/Regions';
                    RunObject = Page "Countries/Regions";
                }
                action("Shipment Method")
                {
                    ApplicationArea = All;
                    Caption = 'Shipment Methods';
                    Tooltip = 'Shipment Methods';
                    RunObject = Page "Shipment Methods";
                }
                action("Transport Method")
                {
                    ApplicationArea = All;
                    Caption = 'Transport Methods';
                    Tooltip = 'Transport Methods';
                    RunObject = Page "Transport Methods";
                }
                action("Shipping Agents")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Agents';
                    Tooltip = 'Shipping Agents';
                    RunObject = Page "Shipping Agents";
                }
                action("User Setup")
                {
                    ApplicationArea = All;
                    Caption = 'User Setup';
                    Tooltip = 'User Setup';
                    RunObject = Page "User Setup";
                }
                action("Sanction Template List")
                {
                    ApplicationArea = All;
                    Caption = 'Sanction Templates';
                    Tooltip = 'Sanction Templates';
                    RunObject = Page "BET FN Sanction Template List";
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#18560 Pending removal - action will be replaced by new action Deficiency Template List';
                    ObsoleteTag = '20.2';
                }
                action("Sanction Tasks")
                {
                    ApplicationArea = All;
                    Caption = 'Sanction Tasks';
                    Tooltip = 'Sanction Tasks';
                    RunObject = Page "BET FN Sanction Task";
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#18560 Pending removal - action will be replaced by new action Deficiency Tasks';
                    ObsoleteTag = '20.2';
                }
                action("Deficiency Template List")
                {
                    ApplicationArea = All;
                    Caption = 'Deficiency Templates';
                    Tooltip = 'Deficiency Templates';
                    RunObject = Page "BET FN Deficiency Tmplt List";
                }
                action("Deficiency Tasks")
                {
                    ApplicationArea = All;
                    Caption = 'Deficiency Tasks';
                    Tooltip = 'Deficiency Tasks';
                    RunObject = Page "BET FN Deficiency Task";
                }
            }
            group(Action1117300040)
            {
                Caption = 'Warehouse Receipts';
                Image = Intrastat;
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Whse. Receipts Group';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
                action(Action1117300041)
                {
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    Tooltip = 'Vendors';
                    RunObject = Page "Vendor List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Vendors List';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action(Action1117300062)
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Orders';
                    Tooltip = 'Purchase Orders';
                    RunObject = Page "Purchase Order List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Purchase Order List';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action(Action1117300064)
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Invoices';
                    Tooltip = 'Purchase Invoices';
                    RunObject = Page "Purchase Invoices";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Purchase Invoice List2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("<Page Advice List>")
                {
                    ApplicationArea = All;
                    Caption = 'Advices';
                    Tooltip = 'Advices';
                    RunObject = Page "BET FN Advice List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Advices';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action(Action1117300065)
                {
                    ApplicationArea = All;
                    Caption = 'Warehouse Receipts';
                    Tooltip = 'Warehouse Receipts';
                    RunObject = Page "Warehouse Receipts";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Whse. Receipts';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Receipt Book List")
                {
                    ApplicationArea = All;
                    Caption = 'Receipt Books';
                    Tooltip = 'Receipt Books';
                    RunObject = Page "BET FN Receipt Book List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Receipt Book List2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Sanction List")
                {
                    ApplicationArea = All;
                    Caption = 'Sanctions';
                    Tooltip = 'Sanctions';
                    RunObject = Page "BET FN Sanction List";
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#18560 Pending removal - action will be replaced by new action Deficiency List';
                    ObsoleteTag = '20.2';
                }
                action("Retail Action")
                {
                    ApplicationArea = All;
                    Caption = 'Retail Action';
                    Tooltip = 'Retail Action';
                    RunObject = Page "BET FN Retail Action List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Retail Action List';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
            }
            group("Whse. Receipts Group")
            {
                Caption = 'Warehouse Receipts';
                Image = Intrastat;
                action("Vendors List")
                {
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    Tooltip = 'Vendors.';
                    RunObject = Page "Vendor List";
                }
                action("Purchase Order List")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Orders';
                    Tooltip = 'Purchase Orders.';
                    RunObject = Page "Purchase Order List";
                }
                action("Purchase Invoice List2")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Invoices';
                    Tooltip = 'Purchase Invoices.';
                    RunObject = Page "Purchase Invoices";
                }
                action("Advices")
                {
                    ApplicationArea = All;
                    Caption = 'Advices';
                    Tooltip = 'Advices.';
                    RunObject = Page "BET FN Advice List";
                }
                action("Whse. Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Warehouse Receipts';
                    Tooltip = 'Warehouse Receipts.';
                    RunObject = Page "Warehouse Receipts";
                }
                action("Receipt Book List2")
                {
                    ApplicationArea = All;
                    Caption = 'Receipt Books';
                    Tooltip = 'Receipt Books.';
                    RunObject = Page "BET FN Receipt Book List";
                }
                action("Deficiency List")
                {
                    ApplicationArea = All;
                    Caption = 'Deficiencies';
                    Tooltip = 'Deficiencies';
                    RunObject = Page "BET FN Deficiency List";
                }
                action("Retail Action List")
                {
                    ApplicationArea = All;
                    Caption = 'Retail Action';
                    Tooltip = 'Retail Action.';
                    RunObject = Page "BET FN Retail Action List";
                }
            }
            group("Posted Purchase Documents")
            {
                Caption = 'Posted Purchase Documents';
                Image = FiledPosted;
                action("<Page Posted Advice List>")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Advices';
                    Tooltip = 'Posted Advices';
                    RunObject = Page "BET FN Posted Advice List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Posted Advices';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Posted Advices")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Advices';
                    Tooltip = 'Posted Advices.';
                    RunObject = Page "BET FN Posted Advice List";
                }
                action("Posted Purchase Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Purchase Receipts';
                    Tooltip = 'Posted Purchase Receipts';
                    RunObject = Page "Posted Purchase Receipts";
                }
                action("Posted Warehouse Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Warehouse Receipts';
                    Tooltip = 'Posted Warehouse Receipts';
                    RunObject = Page "Posted Whse. Receipt List";
                }
                action("Posted Purchase Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Purchase Invoices';
                    Tooltip = 'Posted Purchase Invoices';
                    RunObject = Page "Posted Purchase Invoices";
                }
                action("Posted Return Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Return Shipments';
                    Tooltip = 'Posted Return Shipments';
                    RunObject = Page "Posted Return Shipments";
                }
                action("Purchase Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Credit Memos';
                    Tooltip = 'Purchase Credit Memos';
                    RunObject = Page "Posted Purchase Credit Memos";
                }
            }
            group(Sales)
            {
                Caption = 'Sales';
                Image = Sales;
                action(Action1117300024)
                {
                    ApplicationArea = All;
                    Caption = 'Customers';
                    Tooltip = 'Customers';
                    RunObject = Page "Customer List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Customer List';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Customer List")
                {
                    ApplicationArea = All;
                    Caption = 'Customers';
                    Tooltip = 'Customers.';
                    RunObject = Page "Customer List";
                }
                action(Action1119402072)
                {
                    ApplicationArea = All;
                    Caption = 'Sales Quotes';
                    Tooltip = 'Sales Quotes';
                    Image = Quote;
                    RunObject = Page "Sales Quotes";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Sales Quotes2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Sales Quotes2")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Quotes';
                    Tooltip = 'Sales Quotes.';
                    Image = Quote;
                    RunObject = Page "Sales Quotes";
                }
                action(Action1119402011)
                {
                    ApplicationArea = All;
                    Caption = 'Sales Orders';
                    Tooltip = 'Sales Orders';
                    RunObject = Page "Sales Order List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Sales Order List';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Sales Order List")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Orders';
                    Tooltip = 'Sales Orders.';
                    RunObject = Page "Sales Order List";
                }
                action("Sales Return Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Return Orders';
                    Tooltip = 'Sales Return Orders';
                    RunObject = Page "Sales Return Order List";
                }
                action("Sales Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Credit Memos';
                    Tooltip = 'Sales Credit Memos';
                    RunObject = Page "Sales Credit Memos";
                }
                action("Sales Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Invoices';
                    Tooltip = 'Sales Invoices';
                    RunObject = Page "Sales Invoice List";
                }
                action("Commission Calculation")
                {
                    ApplicationArea = All;
                    Caption = 'Commission Calculation';
                    Tooltip = 'Commission Calculation';
                    RunObject = Page "BET FN Commission Calcu Lt";
                }
                action("Bill of Materials")
                {
                    ApplicationArea = All;
                    Caption = 'Bill of Materials';
                    Tooltip = 'Bill of Materials';
                    RunObject = Page "Assembly BOM";
                    Visible = false;
                }
                action("Customer Invoice Discount")
                {
                    ApplicationArea = All;
                    Caption = 'Customer Invoice Discount';
                    Tooltip = 'Customer Invoice Discount';
                    RunObject = Page "Cust. Invoice Discounts";
                    Visible = false;
                }
                action("Correction Document List")
                {
                    ApplicationArea = All;
                    Caption = 'Correction Documents';
                    Tooltip = 'Correction Documents';
                    RunObject = Page "BET FN Order Correction List";
                }
                action("Warehouse Shipment List")
                {
                    ApplicationArea = All;
                    Caption = 'Warehouse Shipments';
                    ToolTip = 'View the list of ongoing warehouse shipments.';
                    RunObject = Page "Warehouse Shipment List";
                }
                action("Collective Invoice Lists")
                {
                    ApplicationArea = All;
                    Caption = 'Collective Invoices';
                    Tooltip = 'Collective Invoices';
                    RunObject = Page "BET FN Collective Inv Lt Lt";
                }
            }
            group("Sales Setup")
            {
                Caption = 'Sales Setup';
                Image = AdministrationSalesPurchases;
                action("Standard Sales Codes")
                {
                    ApplicationArea = All;
                    Caption = 'Standard Sales Codes';
                    Tooltip = 'Standard Sales Codes';
                    RunObject = Page "Standard Sales Codes";
                    Visible = false;
                }
                action("Salespeople/Purchasers")
                {
                    ApplicationArea = All;
                    Caption = 'Salespersons/Purchasers';
                    Tooltip = 'Salespersons/Purchasers';
                    RunObject = Page "Salespersons/Purchasers";
                    Visible = false;
                }
                action(Agents)
                {
                    ApplicationArea = All;
                    Caption = 'Agents';
                    Tooltip = 'Agents';
                    RunObject = Page "BET FN Agent List";
                }
                action(Commission)
                {
                    ApplicationArea = All;
                    Caption = 'Commission';
                    Tooltip = 'Commission';
                    RunObject = Page "BET FN Commission List";
                }
                action("Customer Groups")
                {
                    ApplicationArea = All;
                    Caption = 'Customer Groups';
                    Tooltip = 'Customer Groups';
                    RunObject = Page "BET FN Customer Group List";
                }
                action("Cancel Reasons")
                {
                    ApplicationArea = All;
                    Caption = 'Cancel Reasons';
                    Tooltip = 'Cancel Reasons';
                    RunObject = Page "BET FN Cancel Reason";
                }
                action(Action50062)
                {
                    ApplicationArea = All;
                    Caption = 'Order Types';
                    Tooltip = 'Order Types';
                    RunObject = Page "BET FN Order Types";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Order Type List';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Order Type List")
                {
                    ApplicationArea = All;
                    Caption = 'Order Types';
                    Tooltip = 'Order Types.';
                    RunObject = Page "BET FN Order Types";
                }
                action("Payment Terms")
                {
                    ApplicationArea = All;
                    Caption = 'Payment Terms';
                    Tooltip = 'Payment Terms';
                    RunObject = Page "Payment Terms";
                }
                action("Payment Methods")
                {
                    ApplicationArea = All;
                    Caption = 'Payment Methods';
                    Tooltip = 'Payment Methods';
                    RunObject = Page "Payment Methods";
                }
                action("Shipping Agent")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Agent';
                    Tooltip = 'Shipping Agent';
                    RunObject = Page "Shipping Agents";
                }
                action("Shipment Methods")
                {
                    ApplicationArea = All;
                    Caption = 'Shipment Methods';
                    Tooltip = 'Shipment Methods';
                    RunObject = Page "Shipment Methods";
                }
                action(Versandeinheiten)
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Units"';
                    Tooltip = 'Shipping Units"';
                    RunObject = Page "BET FN Shipping Units";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Shipping Units';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Shipping Units")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Units';
                    Tooltip = 'Shipping Units.';
                    RunObject = Page "BET FN Shipping Units";
                }
                action("Shipping Costs")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Costs';
                    Tooltip = 'Shipping Costs';
                    RunObject = Page "BET FN Shipping Costs";
                }
                action("Type of Send Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Type of Send Invoices';
                    Tooltip = 'Type of Send Invoices';
                    RunObject = Page "BET FN Type Of Send Documents";
                }
                action("Picking Proposal Batch Setup List")
                {
                    ApplicationArea = All;
                    Caption = 'Picking Proposal Batch Setup List';
                    Tooltip = 'Picking Proposal Batch Setup List';
                    RunObject = Page "BET FN PickgPrpsl Bat Setup Lt";
                }
            }
            group("Posted Sales Documents")
            {
                Caption = 'Posted Sales Documents';
                Image = FiledPosted;
                action("Page Sales List Archive")
                {
                    ApplicationArea = All;
                    Caption = 'Page Sales List Archive';
                    Tooltip = 'Page Sales List Archive';
                    RunObject = Page "Sales List Archive";
                }
                action("Posted Sales Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Invoices';
                    Tooltip = 'Open the list of posted sales credit memos.';
                    RunObject = Page "Posted Sales Invoices";
                }
                action("Posted Sales Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Shipments';
                    Tooltip = 'Open the list of posted sales shipments.';
                    RunObject = Page "Posted Sales Shipments";
                }
                action("Posted Sales Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Credit Memos';
                    Tooltip = 'Posted Sales Credit Memos';
                    RunObject = Page "Posted Sales Credit Memos";
                }
                action("Posted Return Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Return Receipts';
                    Tooltip = 'Posted Return Receipts';
                    RunObject = Page "Posted Return Receipts";
                }
                action("Posted Order Correction List")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Order Corrections';
                    Tooltip = 'Posted Order Corrections';
                    RunObject = Page "BET FN Posted Order Cor Lt";
                }
                action("Posted Warehouse Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Warehouse Shipments';
                    Tooltip = 'Open the list of posted warehouse shipments.';
                    RunObject = Page "Posted Whse. Shipment List";
                }
                action("Issued Reminders")
                {
                    ApplicationArea = All;
                    Caption = 'Issued Reminders';
                    Tooltip = 'Issued Reminders';
                    RunObject = Page "Issued Reminder List";
                }
                action("Commission Entries")
                {
                    ApplicationArea = All;
                    Caption = 'Commission Entries';
                    Tooltip = 'Commission Entries';
                    RunObject = Page "BET FN Commission Entries";
                }
            }
            group(CRM)
            {
                Caption = 'CRM';
                Image = Marketing;
                action(Action50036)
                {
                    ApplicationArea = All;
                    Caption = 'Contacts';
                    Tooltip = 'Contacts';
                    RunObject = Page "Contact List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Contact List';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Contact List")
                {
                    ApplicationArea = All;
                    Caption = 'Contacts';
                    Tooltip = 'Contacts.';
                    RunObject = Page "Contact List";
                }
                action(Action50037)
                {
                    ApplicationArea = All;
                    Caption = 'Customers';
                    Tooltip = 'Customers';
                    RunObject = Page "Customer List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Customers2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action(Customers2)
                {
                    ApplicationArea = All;
                    Caption = 'Customers';
                    Tooltip = 'Customers.';
                    RunObject = Page "Customer List";
                }
                action(Campaign)
                {
                    ApplicationArea = All;
                    Caption = 'Campaign';
                    Tooltip = 'Campaign';
                    RunObject = Page "Campaign List";
                }
                action("Retail Actions")
                {
                    ApplicationArea = All;
                    Caption = 'Retail Actions';
                    Tooltip = 'Retail Actions';
                    RunObject = Page "BET FN Retail Action List";
                }
                action("Opportunity List")
                {
                    ApplicationArea = All;
                    Caption = 'Opportunities';
                    Tooltip = 'Opportunities';
                    RunObject = Page "Opportunity List";
                }
                action(Segments)
                {
                    ApplicationArea = All;
                    Caption = 'Segments';
                    Tooltip = 'Segments';
                    RunObject = Page "Segment List";
                }
                action(Salespeople)
                {
                    ApplicationArea = All;
                    Caption = 'Salespersons';
                    Tooltip = 'Salespersons';
                    RunObject = Page "Salespersons/Purchasers";
                    RunPageView = WHERE("BET FN Purchaser Yes No" = CONST(false));
                }
                action(Teams)
                {
                    ApplicationArea = All;
                    Caption = 'Teams';
                    Tooltip = 'Teams';
                    RunObject = Page Teams;
                }
                action("Interaction Templates")
                {
                    ApplicationArea = All;
                    Caption = 'Interaction Templates';
                    Tooltip = 'Interaction Templates';
                    RunObject = Page "Interaction Templates";
                }
                action("Interaction Groups")
                {
                    ApplicationArea = All;
                    Caption = 'Interaction Groups';
                    Tooltip = 'Interaction Groups';
                    RunObject = Page "Interaction Groups";
                }
                action("Profile Questionnaires")
                {
                    ApplicationArea = All;
                    Caption = 'Profile Questionnaires';
                    Tooltip = 'Profile Questionnaires';
                    RunObject = Page "Profile Questionnaires";
                }
            }
            group("Retail Management")
            {
                Caption = 'Retail Management';
                Image = ResourcePlanning;
                action("Label Print Jobs")
                {
                    ApplicationArea = All;
                    Caption = 'Label Print Jobs';
                    RunObject = Page "BET FN Label Print Jobs";
                    ToolTip = 'Label Print Jobs';
                }
                action("Item Distribution List")
                {
                    ApplicationArea = All;
                    Caption = 'Item Distributions';
                    Tooltip = 'Item Distributions';
                    RunObject = Page "BET FN Item Distribution List";
                }
                action("Restacking List")
                {
                    ApplicationArea = All;
                    Caption = 'Restackings';
                    Tooltip = 'Restackings';
                    RunObject = Page "BET FN Restacking List";
                }
                action("Pull Back List")
                {
                    ApplicationArea = All;
                    Caption = 'Pull Backs';
                    Tooltip = 'Pull Backs';
                    RunObject = Page "BET FN Pull Back List";
                }
                action("NOS Proposal List")
                {
                    ApplicationArea = All;
                    Caption = 'NOS Proposals';
                    Tooltip = 'NOS Proposals';
                    RunObject = Page "BET FN NOS Proposal List";
                }
                action("Keep on Stock Quantity")
                {
                    ApplicationArea = All;
                    Caption = 'Keep on Stock Quantity';
                    Tooltip = 'Keep on Stock Quantity';
                    RunObject = Page "BET FN Keep In Stock Qty Lt";
                }
                action("NOS Correction Factor")
                {
                    ApplicationArea = All;
                    Caption = 'NOS Correction Factor';
                    Tooltip = 'NOS Correction Factor';
                    RunObject = Page "BET FN NOS Correction Factor";
                }
                action("NOS Sales Entry to Replenish")
                {
                    ApplicationArea = All;
                    Caption = 'NOS Sales Entry to Replenish';
                    Tooltip = 'NOS Sales Entry to Replenish';
                    RunObject = Page "BET FN NOS Sales Ent To Rplnsh";
                }
                action("NOS Replenishment")
                {
                    ApplicationArea = All;
                    Caption = 'NOS Replenishments';
                    Tooltip = 'NOS Replenishments';
                    RunObject = Page "BET FN Replenishment List";
                }
                action("Item Journals")
                {
                    ApplicationArea = All;
                    Caption = 'Item Journals';
                    Tooltip = 'Item Journals';
                    RunObject = Page "Item Journal Batches";
                }
                action("Price Management")
                {
                    ApplicationArea = All;
                    Caption = 'Price Managements';
                    Tooltip = 'Price Managements';
                    RunObject = Page "BET FN Price Mgt List";
                }
                action("Posted Price Management")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Price Managements';
                    Tooltip = 'Posted Price Managements';
                    RunObject = Page "BET FN Posted Price Mgt Lt";
                }
            }
            group(Action138)
            {
                Caption = 'Warehouse';
                Image = Intrastat;
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Warehouse Group';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
                action(Action1119402019)
                {
                    ApplicationArea = All;
                    Caption = 'Warehouse Receipts';
                    Tooltip = 'Warehouse Receipts';
                    RunObject = Page "Warehouse Receipts";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Warehouse Receipts2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action(Advice)
                {
                    ApplicationArea = All;
                    Caption = 'Advices';
                    Tooltip = 'Advices';
                    RunObject = Page "BET FN Advice List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Advice2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Picking Proposals")
                {
                    ApplicationArea = All;
                    Caption = 'Picking Proposals';
                    Tooltip = 'Picking Proposals';
                    RunObject = Page "BET FN Picking Proposal List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Picking Proposal List';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action(Action1119402021)
                {
                    ApplicationArea = All;
                    Caption = 'Warehouse Shipments';
                    ToolTip = 'View the list of ongoing warehouse shipments.';
                    RunObject = Page "Warehouse Shipment List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Warehouse Shipments';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Package List")
                {
                    ApplicationArea = All;
                    Caption = 'Packages';
                    Tooltip = 'Packages';
                    RunObject = Page "BET FN Package List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Packages';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Transfer Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Transfer Orders';
                    Tooltip = 'Transfer Orders';
                    Image = Document;
                    RunObject = Page "Transfer Orders";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Transfer Orders2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Posted Transfer Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Transfer Shipments';
                    Tooltip = 'Posted Transfer Shipments';
                    RunObject = Page "Posted Transfer Shipments";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Posted Transfer Shipments2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Posted Transfer Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Transfer Receipts';
                    Tooltip = 'Posted Transfer Receipts';
                    RunObject = Page "Posted Transfer Receipts";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Posted Transfer Receipts2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Quality Checks")
                {
                    ApplicationArea = All;
                    Caption = 'Quality Checks';
                    Tooltip = 'Quality Checks';
                    RunObject = Page "BET FN Quality Checksum";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Quality Checks2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
            }
            group("Warehouse Group")
            {
                Caption = 'Warehouse';
                Image = Intrastat;
                action("Warehouse Receipts2")
                {
                    ApplicationArea = All;
                    Caption = 'Warehouse Receipts';
                    Tooltip = 'Warehouse Receipts.';
                    RunObject = Page "Warehouse Receipts";
                }
                action(Advice2)
                {
                    ApplicationArea = All;
                    Caption = 'Advices';
                    Tooltip = 'Advices.';
                    RunObject = Page "BET FN Advice List";
                }
                action("Picking Proposal List")
                {
                    ApplicationArea = All;
                    Caption = 'Picking Proposals';
                    Tooltip = 'Picking Proposals.';
                    RunObject = Page "BET FN Picking Proposal List";
                }
                action("Warehouse Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Warehouse Shipments';
                    ToolTip = 'Warehouse Shipments.';
                    RunObject = Page "Warehouse Shipment List";
                }
                action("Packages")
                {
                    ApplicationArea = All;
                    Caption = 'Packages';
                    Tooltip = 'Packages.';
                    RunObject = Page "BET FN Package List";
                }
                action("Transfer Orders2")
                {
                    ApplicationArea = All;
                    Caption = 'Transfer Orders';
                    Tooltip = 'Transfer Orders.';
                    Image = Document;
                    RunObject = Page "Transfer Orders";
                }
                action("Posted Transfer Shipments2")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Transfer Shipments';
                    Tooltip = 'Posted Transfer Shipments.';
                    RunObject = Page "Posted Transfer Shipments";
                }
                action("Posted Transfer Receipts2")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Transfer Receipts';
                    Tooltip = 'Posted Transfer Receipts.';
                    RunObject = Page "Posted Transfer Receipts";
                }
                action("Quality Checks2")
                {
                    ApplicationArea = All;
                    Caption = 'Quality Checks';
                    Tooltip = 'Quality Checks.';
                    RunObject = Page "BET FN Quality Checksum";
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
                    ApplicationArea = All;
                    Caption = 'Phys. Inventory Management';
                    Tooltip = 'Phys. Inventory Management';
                    RunObject = Page "BET FN Physical Inventory Mgt";
                }
                action("Phys. Inventory Order List")
                {
                    ApplicationArea = All;
                    Caption = 'Phys. Inventory Orders';
                    Tooltip = 'Phys. Inventory Orders';
                    RunObject = Page "Physical Inventory Orders";
                }
                action("Phys. Inventory Recording List")
                {
                    ApplicationArea = All;
                    Caption = 'Phys. Inventory Recordings';
                    Tooltip = 'Phys. Inventory Recordings';
                    RunObject = Page "Phys. Inventory Recording List";
                }
                action("Posted Phys. Inventory Management")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Phys. Inventory Managements';
                    Tooltip = 'Posted Phys. Inventory Managements';
                    RunObject = Page "BET FN Physical Invt D Arch";
                }
                action("Posted Phys. Invt. Order List")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Phys. Invt. Orders';
                    Tooltip = 'Posted Phys. Invt. Orders';
                    RunObject = Page "Posted Phys. Invt. Order List";
                }
                action("Posted Phys. Inventory Recording List")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Phys. Inventory Recordings';
                    Tooltip = 'Posted Phys. Inventory Recordings';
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
                    ApplicationArea = All;
                    Caption = 'EDI File Browser';
                    Tooltip = 'EDI File Browser';
                    RunObject = Page "BET FN EDI File Browser";
                }
                action("IN PRICAT List")
                {
                    ApplicationArea = All;
                    Caption = 'IN PRICATs';
                    Tooltip = 'IN PRICATs';
                    RunObject = Page "BET FN IN PRICAT List";
                }
                action("IN ORDRSP List")
                {
                    ApplicationArea = All;
                    Caption = 'IN ORDRSPs';
                    Tooltip = 'IN ORDRSPs';
                    RunObject = Page "BET FN IN ORDRSP List";
                }
                action("IN DESADV List")
                {
                    ApplicationArea = All;
                    Caption = 'IN DESADVs';
                    Tooltip = 'IN DESADVs';
                    RunObject = Page "BET FN IN DESADV List";
                }
                action("IN INVOIC List")
                {
                    ApplicationArea = All;
                    Caption = 'IN INVOICs';
                    Tooltip = 'IN INVOICs';
                    RunObject = Page "BET FN IN INVOIC List";
                }
                action("OUT ORDERS List")
                {
                    ApplicationArea = All;
                    Caption = 'OUT ORDERs';
                    Tooltip = 'OUT ORDERs';
                    RunObject = Page "BET FN OUT ORDERS List";
                }
                action("OUT INVRPT List")
                {
                    ApplicationArea = All;
                    Caption = 'OUT INVRPTs';
                    Tooltip = 'OUT INVRPTs';
                    RunObject = Page "BET FN OUT INVRPT List";
                }
                action("OUT SLSRPT List")
                {
                    ApplicationArea = All;
                    Caption = 'OUT SLSRPTs';
                    Tooltip = 'OUT SLSRPTs';
                    RunObject = Page "BET FN OUT SLSRPT List";
                }
            }
            group("EDI with Customers")
            {
                Caption = 'EDI with Customers';
                Image = AdministrationSalesPurchases;
                Visible = false;
                action(Action5079275)
                {
                    ApplicationArea = All;
                    Caption = 'EDI File Browser';
                    Tooltip = 'EDI File Browser';
                    RunObject = Page "BET FN EDI File Browser";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action EDI File Browser2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("EDI File Browser2")
                {
                    ApplicationArea = All;
                    Caption = 'EDI File Browser';
                    Tooltip = 'EDI File Browser.';
                    RunObject = Page "BET FN EDI File Browser";
                }
                action("IN ORDERS")
                {
                    ApplicationArea = All;
                    Caption = 'IN ORDERs';
                    Tooltip = 'IN ORDERs';
                    RunObject = Page "BET FN IN ORDERS List";
                }
                action("IN INVRPT")
                {
                    ApplicationArea = All;
                    Caption = 'IN INVRPTs';
                    Tooltip = 'IN INVRPTs';
                    RunObject = Page "BET FN IN INVRPT List";
                }
                action("IN SLSRPT")
                {
                    ApplicationArea = All;
                    Caption = 'IN SLSRPTs';
                    Tooltip = 'IN SLSRPTs';
                    RunObject = Page "BET FN IN SLSRPT List";
                }
                action("OUT PRICAT")
                {
                    ApplicationArea = All;
                    Caption = 'OUT PRICATs';
                    Tooltip = 'OUT PRICATs';
                    RunObject = Page "BET FN OUT PRICAT List";
                }
                action("OUT ORDRSP")
                {
                    ApplicationArea = All;
                    Caption = 'OUT ORDRSPs';
                    Tooltip = 'OUT ORDRSPs';
                    RunObject = Page "BET FN OUT ORDRSP List";
                }
                action("OUT DESADV")
                {
                    ApplicationArea = All;
                    Caption = 'OUT DESADVs';
                    Tooltip = 'OUT DESADVs';
                    RunObject = Page "BET FN OUT DESADV List";
                }
                action("OUT INVOIC")
                {
                    ApplicationArea = All;
                    Caption = 'OUT INVOICs';
                    Tooltip = 'OUT INVOICs';
                    RunObject = Page "BET FN OUT INVOIC List";
                }
            }
            group(Finance)
            {
                Caption = 'Finance';
                Image = Journals;
                action("Chart of Accounts")
                {
                    ApplicationArea = All;
                    Caption = 'Chart of Accounts';
                    Tooltip = 'Chart of Accounts';
                    RunObject = Page "Chart of Accounts";
                }
                action("Bank Accounts")
                {
                    ApplicationArea = All;
                    Caption = 'Bank Accounts';
                    Tooltip = 'Bank Accounts';
                    RunObject = Page "Bank Account List";
                }
                action(Action144)
                {
                    ApplicationArea = All;
                    Caption = 'Currencies';
                    Tooltip = 'Currencies';
                    RunObject = Page Currencies;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Currencies2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action(Currencies2)
                {
                    ApplicationArea = All;
                    Caption = 'Currencies';
                    Tooltip = 'Currencies.';
                    RunObject = Page Currencies;
                }
                action("Accounting Periods")
                {
                    ApplicationArea = All;
                    Caption = 'Accounting Periods';
                    Tooltip = 'Accounting Periods';
                    Image = AccountingPeriods;
                    RunObject = Page "Accounting Periods";
                }
                action(Dimensions)
                {
                    ApplicationArea = All;
                    Caption = 'Dimensions';
                    Tooltip = 'Dimensions';
                    Image = Dimensions;
                    RunObject = Page Dimensions;
                }
                action("Bank Account Posting Groups")
                {
                    ApplicationArea = All;
                    Caption = 'Bank Account Posting Groups';
                    Tooltip = 'Bank Account Posting Groups';
                    RunObject = Page "Bank Account Posting Groups";
                }
                action("VAT Statements")
                {
                    ApplicationArea = All;
                    Caption = 'VAT Statements';
                    Tooltip = 'VAT Statements';
                    RunObject = Page "VAT Statement Names";
                }
                action(Customer)
                {
                    ApplicationArea = All;
                    Caption = 'Customers';
                    Tooltip = 'Customers';
                    RunObject = Page "Customer List";
                }
                action(Vendor)
                {
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    Tooltip = 'Vendors';
                    RunObject = Page "Vendor List";
                }
            }
            group(Planning)
            {
                Caption = 'Planning';
                Image = ResourcePlanning;
                action("Planning Documents")
                {
                    ApplicationArea = All;
                    Caption = 'Planning Documents';
                    Tooltip = 'Planning Documents';
                    RunObject = Page "BET FN Planning Documents";
                }
                action("Einrichtung Layout")
                {
                    ApplicationArea = All;
                    Caption = 'Setup Layout';
                    Tooltip = 'Setup Layout';
                    RunObject = Page "BET FN Planning Layout Tmplts";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Setup Layout';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Setup Layout")
                {
                    ApplicationArea = All;
                    Caption = 'Setup Layout';
                    Tooltip = 'Setup Layout.';
                    RunObject = Page "BET FN Planning Layout Tmplts";
                }
                action("Einrichtung Planungsebenen")
                {
                    ApplicationArea = All;
                    Caption = 'Setup Planning Levels';
                    Tooltip = 'Setup Planning Levels';
                    RunObject = Page "BET FN Planning Levels";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Setup Planning Levels';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Setup Planning Levels")
                {
                    ApplicationArea = All;
                    Caption = 'Setup Planning Levels';
                    Tooltip = 'Setup Planning Levels.';
                    RunObject = Page "BET FN Planning Levels";
                }
                action("Einrichtung Geschäftsjahr")
                {
                    ApplicationArea = All;
                    Caption = 'Setup Fiscal Year';
                    Tooltip = 'Setup Fiscal Year';
                    RunObject = Page "BET FN Financial Year";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Setup Fiscal Year';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Setup Fiscal Year")
                {
                    ApplicationArea = All;
                    Caption = 'Setup Fiscal Year';
                    Tooltip = 'Setup Fiscal Year.';
                    RunObject = Page "BET FN Financial Year";
                }
                action("Einrichtung Planungstypen")
                {
                    ApplicationArea = All;
                    Caption = 'Setup Planning Types';
                    Tooltip = 'Setup Planning Types';
                    RunObject = Page "BET FN Planning Type";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Setup Planning Types';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Setup Planning Types")
                {
                    ApplicationArea = All;
                    Caption = 'Setup Planning Types';
                    Tooltip = 'Setup Planning Types.';
                    RunObject = Page "BET FN Planning Type";
                }
                action("Einrichtung Export Feldreferenzen")
                {
                    ApplicationArea = All;
                    Caption = 'Setup Export Field References';
                    Tooltip = 'Setup Export Field References';
                    RunObject = Page "BET FN Planning Export Fld Ref";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Setup Export Field References';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Setup Export Field References")
                {
                    ApplicationArea = All;
                    Caption = 'Setup Export Field References';
                    Tooltip = 'Setup Export Field References.';
                    RunObject = Page "BET FN Planning Export Fld Ref";
                }
                action(Planungsposten)
                {
                    ApplicationArea = All;
                    Caption = 'Planning Entries';
                    Tooltip = 'Planning Entries';
                    RunObject = Page "BET FN Planning Entries DWH";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Planning Entries';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Planning Entries")
                {
                    ApplicationArea = All;
                    Caption = 'Planning Entries';
                    Tooltip = 'Planning Entries.';
                    RunObject = Page "BET FN Planning Entries DWH";
                }
            }
            group(Journals)
            {
                Caption = 'Journals';
                Image = Journals;
                action(Action5079200)
                {
                    ApplicationArea = All;
                    Caption = 'Item Journals';
                    Tooltip = 'Item Journals';
                    RunObject = Page "Item Journal Batches";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Item Journals Batches';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Item Journals Batches")
                {
                    ApplicationArea = All;
                    Caption = 'Item Journals';
                    Tooltip = 'Item Journals.';
                    RunObject = Page "Item Journal Batches";
                }
                action("Purchase Journals")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Journals';
                    Tooltip = 'Purchase Journals';
                    RunObject = Page "General Journal Batches";
                    RunPageView = WHERE("Template Type" = CONST(Purchases),
                                        Recurring = CONST(false));
                }
                action("Sales Journals")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Journals';
                    Tooltip = 'Sales Journals';
                    RunObject = Page "General Journal Batches";
                    RunPageView = WHERE("Template Type" = CONST(Sales),
                                        Recurring = CONST(false));
                }
                action("Cash Receipt Journals")
                {
                    ApplicationArea = All;
                    Caption = 'Cash Receipt Journals';
                    Tooltip = 'Cash Receipt Journals';
                    Image = Journals;
                    RunObject = Page "General Journal Batches";
                    RunPageView = WHERE("Template Type" = CONST("Cash Receipts"),
                                        Recurring = CONST(false));
                }
                action("Payment Journals")
                {
                    ApplicationArea = All;
                    Caption = 'Payment Journals';
                    Tooltip = 'Payment Journals';
                    Image = Journals;
                    RunObject = Page "General Journal Batches";
                    RunPageView = WHERE("Template Type" = CONST(Payments),
                                        Recurring = CONST(false));
                }
                action("IC General Journals")
                {
                    ApplicationArea = All;
                    Caption = 'IC General Journals';
                    Tooltip = 'IC General Journals';
                    RunObject = Page "General Journal Batches";
                    RunPageView = WHERE("Template Type" = CONST(Intercompany),
                                        Recurring = CONST(false));
                }
                action("General Journals")
                {
                    ApplicationArea = All;
                    Caption = 'General Journals';
                    Tooltip = 'General Journals';
                    RunObject = Page "General Journal Batches";
                    RunPageView = WHERE("Template Type" = CONST(General),
                                        Recurring = CONST(false));
                }
                action("Intrastat Journals")
                {
                    ApplicationArea = All;
                    Caption = 'Intrastat Journals';
                    Tooltip = 'Intrastat Journals';
                    RunObject = Page "Intrastat Jnl. Batches";
                }
            }
            group(Intercompany)
            {
                Caption = 'Intercompany';
                Visible = false;
                action("IC Partner")
                {
                    ApplicationArea = All;
                    Caption = 'IC Partners';
                    Tooltip = 'IC Partners';
                    RunObject = Page "IC Partner List";
                }
                action("IC Chart of Accounts")
                {
                    ApplicationArea = All;
                    Caption = 'IC Chart of Accounts';
                    Tooltip = 'IC Chart of Accounts';
                    RunObject = Page "IC Chart of Accounts";
                }
                action("IC Dimensions")
                {
                    ApplicationArea = All;
                    Caption = 'IC Dimensions';
                    Tooltip = 'IC Dimensions';
                    RunObject = Page "IC Dimensions";
                }
                action(Action1117300216)
                {
                    ApplicationArea = All;
                    Caption = 'IC General Journals';
                    Tooltip = 'IC General Journals';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action IC General Journals2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "General Journal Batches";
                    RunPageView = WHERE("Template Type" = CONST(Intercompany),
                                        Recurring = CONST(false));
                }
                action("IC General Journals2")
                {
                    ApplicationArea = All;
                    Caption = 'IC General Journals';
                    Tooltip = 'IC General Journals.';
                    RunObject = Page "General Journal Batches";
                    RunPageView = WHERE("Template Type" = CONST(Intercompany),
                                        Recurring = CONST(false));
                }
                action(Action1117300046)
                {
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    Tooltip = 'Vendors';
                    RunObject = Page "Vendor List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Vendors3';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action(Vendors3)
                {
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    Tooltip = 'Vendors.';
                    RunObject = Page "Vendor List";
                }
                action("Purchase Invoice List")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Invoices';
                    Tooltip = 'Purchase Invoices';
                    RunObject = Page "Purchase Invoices";
                }
                action("Purchase Return Order List")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Return Orders';
                    Tooltip = 'Purchase Return Orders';
                    RunObject = Page "Purchase Return Orders";
                }
                action(Action1117300210)
                {
                    ApplicationArea = All;
                    Caption = 'Customers';
                    Tooltip = 'Customers';
                    RunObject = Page "Customer List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Customers3';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action(Customers3)
                {
                    ApplicationArea = All;
                    Caption = 'Customers';
                    Tooltip = 'Customers.';
                    RunObject = Page "Customer List";
                }
                action("Sales Invoice List")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Invoices';
                    Tooltip = 'Sales Invoices';
                    RunObject = Page "Sales Invoice List";
                }
                action("Sales Return Order List")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Return Orders';
                    Tooltip = 'Sales Return Orders';
                    RunObject = Page "Sales Return Orders";
                }
                action("Handled IC Inbox Transactions")
                {
                    ApplicationArea = All;
                    Caption = 'Handled IC Inbox Transactions';
                    Tooltip = 'Handled IC Inbox Transactions';
                    RunObject = Page "Handled IC Inbox Transactions";
                }
                action("Handled IC Outbox Transactions")
                {
                    ApplicationArea = All;
                    Caption = 'Handled IC Outbox Transactions';
                    Tooltip = 'Handled IC Outbox Transactions';
                    RunObject = Page "Handled IC Outbox Transactions";
                }
            }
            group("NAS Job Queues")
            {
                Caption = 'NAS Job Queues';
                action("Control Lines NAS")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines NAS';
                    Tooltip = 'Control Lines NAS';
                    RunObject = Page "BET FN Control Lines Job Queue";
                }
                action("Job Queue Categories")
                {
                    ApplicationArea = All;
                    Caption = 'Job Queue Categories';
                    Tooltip = 'Job Queue Categories';
                    RunObject = Page "Job Queue Category List";
                }
                action("Job Queue Entries")
                {
                    ApplicationArea = All;
                    Caption = 'Job Queue Entries';
                    Tooltip = 'Job Queue Entries';
                    RunObject = Page "Job Queue Entries";
                }
                action("Job Queue Statistic")
                {
                    ApplicationArea = All;
                    Caption = 'Job Queue Statistic';
                    Tooltip = 'Job Queue Statistic';
                    Image = Statistics;
                    RunObject = Page "BET FN Job Queue Statistic";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#27632 - Job Queue Statistic will be removed.';
                    ObsoleteTag = '22.5';
                    Visible = false;
                    Enabled = false;
                }
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';
                action("Control Lines WWS")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines WWS';
                    Tooltip = 'Control Lines WWS';
                    RunObject = Page "BET FN Control Lines WWS";
                }
                action("Control Lines EDI")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines EDI';
                    Tooltip = 'Control Lines EDI';
                    RunObject = Page "BET FN Control Lines EDI";
                }
                action("Control Lines IC")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines IC';
                    Tooltip = 'Control Lines IC';
                    RunObject = Page "BET FN Control Lines IC";
                }
                action(Action5079279)
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines NAS';
                    Tooltip = 'Control Lines NAS';
                    RunObject = Page "BET FN Control Lines Job Queue";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Control Lines NAS2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Control Lines NAS2")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines NAS';
                    Tooltip = 'Control Lines NAS.';
                    RunObject = Page "BET FN Control Lines Job Queue";
                }
                action("Control Lines FICO")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines FICO';
                    Tooltip = 'Control Lines FICO';
                    RunObject = Page "BET FN Control Lines Fico";
                }
                action("<Page Control Line Company Setup>")
                {
                    ApplicationArea = All;
                    Caption = 'Controll Line Company Setup';
                    Tooltip = 'Controll Line Company Setup';
                    Image = SetupList;
                    RunObject = Page "BET FN Control Line Co Setup";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Controll Line Company Setup2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Controll Line Company Setup2")
                {
                    ApplicationArea = All;
                    Caption = 'Controll Line Company Setup';
                    Tooltip = 'Controll Line Company Setup.';
                    Image = SetupList;
                    RunObject = Page "BET FN Control Line Co Setup";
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
                    ApplicationArea = All;
                    Caption = 'User';
                    Tooltip = 'User';
                    RunObject = Page Users;
                }
                action(Action1119402053)
                {
                    ApplicationArea = All;
                    Caption = 'User Setup';
                    Tooltip = 'User Setup';
                    RunObject = Page "User Setup";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action User Setup2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("User Setup2")
                {
                    ApplicationArea = All;
                    Caption = 'User Setup';
                    Tooltip = 'User Setup.';
                    RunObject = Page "User Setup";
                }
                action("User Settings")
                {
                    ApplicationArea = All;
                    Caption = 'User Settings';
                    Tooltip = 'User Settings';
                    RunObject = Page "User Settings List";
                }
                action(Profiles)
                {
                    ApplicationArea = All;
                    Caption = 'Profiles';
                    Tooltip = 'Profiles';
                    RunObject = Page "Profile List";
                }
                action("ermission Sets")
                {
                    ApplicationArea = All;
                    Caption = 'Permission Sets';
                    Tooltip = 'Permission Sets';
                    RunObject = Page "Permission Sets";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Permission Sets';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Permission Sets")
                {
                    ApplicationArea = All;
                    Caption = 'Permission Sets';
                    Tooltip = 'Permission Sets.';
                    RunObject = Page "Permission Sets";
                }
            }
        }
    }
}

