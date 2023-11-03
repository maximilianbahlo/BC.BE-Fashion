/// <summary>
/// [rolecenter]
/// Modules: 
/// </summary>
page 5232618 "BET FN PDM Role Center"
{
    // BEDAV USC 13.07.16 Aktualisierung des Rollencenters auf Basis ENTW_FN_Demo_216 (Ticket 721)
    //                    Diagramme, Modelle, Zutaten, QS Belege anzeigen
    // 
    // BEDAV   YB  22.02.2017 Ticket  874 - eigene Menügruppe "Kontrollzeilen" eingefügt
    // beterna ROP 03.07.2018 #1139, "Country Size Translation"
    // beterna KWE 10.07.19 - Action TextManagementSetup entfernt

    Caption = 'Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            part(Control5079210; "BET FN PDM Activities")
            {
                ApplicationArea = All;
            }
            part(Control5079201; "My Vendors")
            {
                ApplicationArea = All;
            }
            part(Control5079200; "My Items")
            {
                ApplicationArea = All;
            }
            part("Report Inbox Part"; "Report Inbox Part")
            {
                ApplicationArea = All;
            }
            part(PowerBIEmbeddedReportPart; "Power BI Embedded Report Part")
            {
                ApplicationArea = Basic, Suite;
            }
            part("Power BI Report Spinner Part"; "Power BI Report Spinner Part")
            {
                ApplicationArea = All;
                ObsoleteState = Pending;
                ObsoleteReason = 'Replaced by PowerBIEmbeddedReportPart';
                Visible = false;
                ObsoleteTag = '21.0';
            }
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
        }
    }

    actions
    {
        area(processing)
        {
            group(Tasks)
            {
                Caption = 'Tasks';
                action("Sales per Location and Period")
                {
                    ApplicationArea = All;
                    Caption = 'Sales per Location and Period';
                    Image = Sales;
                    RunObject = Page "BET FN Sales Per Loc And Prd";
                    ToolTip = 'Sales per Location and Period';
                }
                action("Items b&y colours and sizes")
                {
                    ApplicationArea = All;
                    Caption = 'Items by Colours and Sizes';
                    Image = ItemTrackingLines;
                    RunObject = Page "BET FN Inventory Matrix";
                    ToolTip = 'Items by Colours and Sizes';
                }
                action("Advanced Inventory Information")
                {
                    ApplicationArea = All;
                    Caption = 'Advanced Inventory Information';
                    Image = ItemTracing;
                    RunObject = Page "BET FN Advanced Inventory Info";
                    ToolTip = 'Advanced Inventory Information';
                }
                action("Item Availability Matrix")
                {
                    ApplicationArea = All;
                    Caption = 'Item Availability Matrix';
                    Image = ItemAvailability;
                    RunObject = Page "BET FN Item Availability Mtx";
                    ToolTip = 'Item Availability Matrix';
                }
                action("Wholesale Availability")
                {
                    ApplicationArea = All;
                    Caption = 'Wholesale Availability';
                    Image = ItemAvailability;
                    RunObject = Page "BET FN Whole Sale Availability";
                    ToolTip = 'Wholesale Availability';
                }
                action("Purchase Order Statistic")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Order Statistic';
                    Image = Statistics;
                    RunObject = Page "BET FN Purchase Ord Stats Fltr";
                    ToolTip = 'Purchase Order Statistic';
                }
                action("Item Search")
                {
                    ApplicationArea = All;
                    Caption = 'Item Search';
                    Image = Item;
                    RunObject = Page "BET FN Item Search";
                    ToolTip = 'Item Search';
                }
                action("Document Search")
                {
                    ApplicationArea = All;
                    Caption = 'Document Search';
                    Image = Find;
                    RunObject = Page "BET FN Document Search Fashion";
                    ToolTip = 'Document Search';
                }
            }
            group(Administration)
            {
                Caption = 'Administration';
                action("Purchases & Payables Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Purchases & Payables Setup';
                    Image = ReceivablesPayablesSetup;
                    RunObject = Page "Purchases & Payables Setup";
                    ToolTip = 'Purchases & Payables Setup';
                }
                action("Fashion Setup")
                {
                    ApplicationArea = All;
                    Caption = 'BE-terna Fashion Setup';
                    Image = Setup;
                    RunObject = Page "BET FN Fashion Setup";
                    ToolTip = 'BE-terna Fashion Setup';
                }
            }
            group(History)
            {
                Caption = 'History';
                action(Navigate)
                {
                    ApplicationArea = All;
                    Caption = 'Navigate';
                    Image = Navigate;
                    RunObject = Page Navigate;
                    ToolTip = 'Navigate';
                }
            }
        }
        area(embedding)
        {
            action("Models List")
            {
                ApplicationArea = All;
                Caption = 'Models';
                RunObject = Page "BET FN Model List";
                ToolTip = 'Models';
            }
            action("Ingredient List")
            {
                ApplicationArea = All;
                Caption = 'Ingredients';
                RunObject = Page "BET FN Ingredient List";
                ToolTip = 'Ingredients';
            }
            action("Sales Quotes")
            {
                ApplicationArea = All;
                Caption = 'Sales Quotes';
                Image = Quote;
                RunObject = Page "Sales Quotes";
                ToolTip = 'Sales Quotes';
            }
            action("Sales Orders")
            {
                ApplicationArea = All;
                Caption = 'Sales Orders';
                RunObject = Page "Sales Order List";
                ToolTip = 'Sales Orders';
            }
            action(Customers)
            {
                ApplicationArea = All;
                Caption = 'Customers';
                RunObject = Page "Customer List";
                ToolTip = 'Customers';
            }
            action(Balance)
            {
                ApplicationArea = All;
                Caption = 'Balance';
                Image = Balance;
                RunObject = Page "Customer List";
                RunPageView = where("Balance (LCY)" = filter(<> 0));
                ToolTip = 'Balance';
            }
            action("Purchase Orders")
            {
                ApplicationArea = All;
                Caption = 'Purchase Orders';
                RunObject = Page "Purchase Order List";
                ToolTip = 'Purchase Orders';
            }
            action("Purchase Invoices")
            {
                ApplicationArea = All;
                Caption = 'Purchase Invoices';
                RunObject = Page "Purchase Invoices";
                ToolTip = 'Purchase Invoices';
            }
            action("Warehouse Receipts")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Receipts';
                RunObject = Page "Warehouse Receipts";
                ToolTip = 'Warehouse Receipts';
            }
            action(Vendors)
            {
                ApplicationArea = All;
                Caption = 'Vendors';
                RunObject = Page "Vendor List";
                ToolTip = 'Vendors';
            }
            action("QC Documents")
            {
                ApplicationArea = All;
                Caption = 'QC Documents';
                RunObject = Page "BET FN Quality Checksum";
                ToolTip = 'QC Documents';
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
                    RunObject = Page "BET FN Model List";
                    ToolTip = 'Models';
                }
                action(Items)
                {
                    ApplicationArea = All;
                    Caption = 'Items';
                    RunObject = Page "Item List";
                    ToolTip = 'Items';
                }
                action(Ingredients)
                {
                    ApplicationArea = All;
                    Caption = 'Ingredients';
                    RunObject = Page "BET FN Ingredient List";
                    ToolTip = 'Ingredients';
                }
                action("EAN List")
                {
                    ApplicationArea = All;
                    Caption = 'EAN Codes';
                    RunObject = Page "BET FN EAN List";
                    Tooltip = 'Open the list of EAN Codes.';
                }
                action(Bundles)
                {
                    ApplicationArea = All;
                    Caption = 'Bundles';
                    RunObject = Page "BET FN Bundle List";
                    ToolTip = 'Bundles';
                }
                action("Sales Bonus Item")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Bonus Item';
                    RunObject = Page "BET FN Sales Bonus Item";
                    ToolTip = 'Sales Bonus Item';
                }
                action("Stockkeeping Unit List")
                {
                    ApplicationArea = All;
                    Caption = 'Stockkeeping Units';
                    RunObject = Page "Stockkeeping Unit List";
                    ToolTip = 'Stockkeeping Units';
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
                    RunObject = Page "BET FN Division";
                    ToolTip = 'Divisions';
                }
                action("Main Waregroup")
                {
                    ApplicationArea = All;
                    Caption = 'Main Waregroups';
                    RunObject = Page "BET FN Main Waregroup";
                    ToolTip = 'Main Waregroups';
                }
                action("Item Categories")
                {
                    ApplicationArea = All;
                    Caption = 'Item Categories';
                    RunObject = Page "Item Categories";
                    ToolTip = 'Item Categories';
                }
                action("Brands List")
                {
                    ApplicationArea = All;
                    Caption = 'Brands';
                    RunObject = Page "BET FN Brands List";
                    ToolTip = 'Brands';
                }
                action("Size Runs List")
                {
                    ApplicationArea = All;
                    Caption = 'Size Runs';
                    RunObject = Page "BET FN Size Run List";
                    ToolTip = 'Size Runs';
                }
                action("Country Size Translation")
                {
                    ApplicationArea = All;
                    Caption = 'Country Size Translation';
                    RunObject = Page "BET FN Country Size Tranln";
                    ToolTip = 'Country Size Translation';
                }
                action(Colours)
                {
                    ApplicationArea = All;
                    Caption = 'Colours';
                    RunObject = Page "BET FN Colours";
                    ToolTip = 'Colours';
                }
                action("Price Class")
                {
                    ApplicationArea = All;
                    Caption = 'Price Class';
                    RunObject = Page "BET FN Price Classification";
                    ToolTip = 'Price Class';
                }
                action("Rounded Prices List")
                {
                    ApplicationArea = All;
                    Caption = 'Rounded Prices List';
                    RunObject = Page "BET FN Rounded Prices List";
                    ToolTip = 'Rounded Prices List';
                }
                action("Sales Bonus Codes")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Bonus Codes';
                    RunObject = Page "BET FN Sales Bonus";
                    ToolTip = 'Sales Bonus Codes';
                }
                action("Label Types")
                {
                    ApplicationArea = All;
                    Caption = 'Label Types';
                    RunObject = Page "BET FN Label Type";
                    ToolTip = 'Label Types';
                }
                action("Units of Measure")
                {
                    ApplicationArea = All;
                    Caption = 'Units of Measure';
                    RunObject = Page "Units of Measure";
                    ToolTip = 'Units of Measure';
                }
                action("Fashion Dimensions")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimensions';
                    RunObject = Page "BET FN Fashion Dimensions";
                    ToolTip = 'Fashion Dimensions';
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
                    RunObject = Page "BET FN Season";
                    ToolTip = 'Seasons';
                }
                action("Location List")
                {
                    ApplicationArea = All;
                    Caption = 'Location List';
                    RunObject = Page "Location List";
                    ToolTip = 'Location List';
                }
                action("Standard Text Codes")
                {
                    ApplicationArea = All;
                    Caption = 'Standard Text Codes';
                    RunObject = Page "Standard Text Codes";
                    ToolTip = 'Standard Text Codes';
                }
                action("Base Calendar")
                {
                    ApplicationArea = All;
                    Caption = 'Base Calendar';
                    RunObject = Page "Base Calendar List";
                    ToolTip = 'Base Calendar';
                }
            }
            group("PDM Product Development")
            {
                Caption = 'PDM Product Development';
                Image = ProductDesign;
                action(Collection)
                {
                    ApplicationArea = All;
                    Caption = 'Collections';
                    RunObject = Page "BET FN Collections List";
                    ToolTip = 'Collections';
                }
                action("Model List")
                {
                    ApplicationArea = All;
                    Caption = 'Models List';
                    RunObject = Page "BET FN Model List";
                    ToolTip = 'Models List';
                }
                action("Calculations List")
                {
                    ApplicationArea = All;
                    Caption = 'Calculations List';
                    RunObject = Page "BET FN Calculation List";
                    ToolTip = 'Calculations List';
                }
                action("Ingredients List")
                {
                    ApplicationArea = All;
                    Caption = 'Ingredients';
                    RunObject = Page "BET FN Ingredient List";
                    ToolTip = 'Ingredients';
                }
                action("Production BOM List (Base)")
                {
                    ApplicationArea = All;
                    Caption = 'Production BOM List (Base)';
                    RunObject = Page "Production BOM List";
                    ToolTip = 'Production BOM List (Base)';
                }
                action("Routing List")
                {
                    ApplicationArea = All;
                    Caption = 'Routing List';
                    RunObject = Page "Routing List";
                    ToolTip = 'Routing List';
                }
                action(Employees)
                {
                    ApplicationArea = All;
                    Caption = 'Employees';
                    RunObject = Page "Salespersons/Purchasers";
                    ToolTip = 'Employees';
                }
            }
            group("PDM Setup")
            {
                Caption = 'PDM Setup';
                Image = Setup;
                action("Washing Labels")
                {
                    ApplicationArea = All;
                    Caption = 'Washing Labels';
                    RunObject = Page "BET FN Washing Labels";
                    ToolTip = 'Washing Labels';
                }
                action("Sample Types")
                {
                    ApplicationArea = All;
                    Caption = 'Sample Types';
                    RunObject = Page "BET FN Sample Type";
                    ToolTip = 'Sample Types';
                }
                action("Model Procedure Tasks")
                {
                    ApplicationArea = All;
                    Caption = 'Model Procedure Tasks';
                    RunObject = Page "BET FN Model Procedure Tasks";
                    ToolTip = 'Model Procedure Tasks';
                }
                action("Model Procedure Template")
                {
                    ApplicationArea = All;
                    Caption = 'Model Procedure Template';
                    RunObject = Page "BET FN Model Procedure Tmplt";
                    ToolTip = 'Model Procedure Template';
                }
                action("Admeasurement Scale Templates")
                {
                    ApplicationArea = All;
                    Caption = 'Admeasurement Scale Templates';
                    RunObject = Page "BET FN Admeasurement Tmplt Lt";
                    ToolTip = 'Admeasurement Scale Templates';
                }
                action("Admeas. Column Template")
                {
                    ApplicationArea = All;
                    Caption = 'Admeas. Column Template';
                    RunObject = Page "BET FN Admeasurement Col Tmplt";
                    ToolTip = 'Admeas. Column Template';
                }
                action("Property Groups")
                {
                    ApplicationArea = All;
                    Caption = 'Property Groups';
                    RunObject = Page "BET FN Property Groups";
                    ToolTip = 'Property Groups';
                }
                action(Properties)
                {
                    ApplicationArea = All;
                    Caption = 'Properties';
                    RunObject = Page "BET FN Property Definition";
                    ToolTip = 'Properties';
                }
                action("Property Template")
                {
                    ApplicationArea = All;
                    Caption = 'Property Template';
                    RunObject = Page "BET FN Property Template";
                    ToolTip = 'Property Template';
                }
                action("Material Class")
                {
                    ApplicationArea = All;
                    Caption = 'Material Class';
                    RunObject = Page "BET FN Material Classification";
                    ToolTip = 'Material Class';
                }
                action("Ingredient Content")
                {
                    ApplicationArea = All;
                    Caption = 'Ingredient Content';
                    RunObject = Page "BET FN Ingredient Content";
                    ToolTip = 'Ingredient Content';
                }
                action(Material)
                {
                    ApplicationArea = All;
                    Caption = 'Materials';
                    RunObject = Page "BET FN Material List";
                    ToolTip = 'Materials';
                }
                action("Accessory Classes")
                {
                    ApplicationArea = All;
                    Caption = 'Accessory Classes';
                    RunObject = Page "BET FN Accessory Class";
                    ToolTip = 'Accessory Classes';
                }
                action(Accessories)
                {
                    ApplicationArea = All;
                    Caption = 'Accessories';
                    RunObject = Page "BET FN Accessory";
                    ToolTip = 'Accessories';
                }
                action("Property Text Classes")
                {
                    ApplicationArea = All;
                    Caption = 'Property Text Classes';
                    RunObject = Page "BET FN Property Text Class";
                    ToolTip = 'Property Text Classes';
                }
                action("Property Text")
                {
                    ApplicationArea = All;
                    Caption = 'Property Text';
                    RunObject = Page "BET FN Property Text Header";
                    ToolTip = 'Property Text';
                }
                action("Collection Themes")
                {
                    ApplicationArea = All;
                    Caption = 'Collection Themes';
                    RunObject = Page "BET FN Collection Themes";
                    ToolTip = 'Collection Themes';
                }
                action("Program")
                {
                    ApplicationArea = All;
                    Caption = 'Program';
                    RunObject = Page "BET FN Program";
                    ToolTip = 'Program';
                }
                action("Target Groups")
                {
                    ApplicationArea = All;
                    Caption = 'Target Groups';
                    RunObject = Page "BET FN Target Group";
                    ToolTip = 'Target Groups';
                }
                action("Price Level")
                {
                    ApplicationArea = All;
                    Caption = 'Price Level';
                    RunObject = Page "BET FN Price Level";
                    ToolTip = 'Price Level';
                }
                action("Calculation Templates")
                {
                    ApplicationArea = All;
                    Caption = 'Calculation Templates';
                    RunObject = Page "BET FN Calculation Templates";
                    ToolTip = 'Calculation Templates';
                }
                action("Label Type")
                {
                    ApplicationArea = All;
                    Caption = 'Label Type';
                    RunObject = Page "BET FN Label Type";
                    ToolTip = 'Label Type';
                }
                action("Status Colours")
                {
                    ApplicationArea = All;
                    Caption = 'Status Colours';
                    RunObject = Page "BET FN Status Colours";
                    ToolTip = 'Status Colours';
                }
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';
                action("Control Lines WWS")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines WWS';
                    RunObject = Page "BET FN Control Lines WWS";
                    ToolTip = 'Control Lines WWS';
                }
                action("Control Lines EDI")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines EDI';
                    RunObject = Page "BET FN Control Lines EDI";
                    ToolTip = 'Control Lines EDI';
                }
                action("Control Lines IC")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines IC';
                    RunObject = Page "BET FN Control Lines IC";
                    ToolTip = 'Control Lines IC';
                }
                action("Control Lines NAS")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines NAS';
                    RunObject = Page "BET FN Control Lines Job Queue";
                    ToolTip = 'Control Lines NAS';
                }
                action("Control Lines FICO")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines FICO';
                    RunObject = Page "BET FN Control Lines Fico";
                    ToolTip = 'Control Lines FICO';
                }
                action("<Page Control Line Company Setup>")
                {
                    ApplicationArea = All;
                    Caption = 'Controll Line Company Setup';
                    Image = SetupList;
                    RunObject = Page "BET FN Control Line Co Setup";
                    ToolTip = 'Controll Line Company Setup';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Controll Line Company Setup';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Controll Line Company Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Controll Line Company Setup';
                    ToolTip = 'Controll Line Company Setup.';
                    Image = SetupList;
                    RunObject = Page "BET FN Control Line Co Setup";
                }
            }
        }
    }
}

