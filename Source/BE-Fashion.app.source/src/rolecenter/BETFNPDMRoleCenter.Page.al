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
            part("Power BI Report Spinner Part"; "Power BI Report Spinner Part")
            {
                ApplicationArea = All;
            }
            part(Control5079241; "Generic Chart")
            {
                ApplicationArea = All;
                AccessByPermission = TableData "Acc. Schedule Name" = R;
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
                    ToolTip = 'Specifies the Sales per Location and Period action.';
                }
                action("Items b&y colours and sizes")
                {
                    ApplicationArea = All;
                    Caption = 'Items b&y Colours and Sizes';
                    Image = ItemTrackingLines;
                    RunObject = Page "BET FN Inventory Matrix";
                    ToolTip = 'Specifies the Items b&y Colours and Sizes action.';
                }
                action("Advanced Inventory Information")
                {
                    ApplicationArea = All;
                    Caption = 'Advanced Inventory Information';
                    Image = ItemTracing;
                    RunObject = Page "BET FN Advanced Inventory Info";
                    ToolTip = 'Specifies the Advanced Inventory Information action.';
                }
                action("Item Availability Matrix")
                {
                    ApplicationArea = All;
                    Caption = 'Item Availability Matrix';
                    Image = ItemAvailability;
                    RunObject = Page "BET FN Item Availability Mtx";
                    ToolTip = 'Specifies the Item Availability Matrix action.';
                }
                action("Wholesale Availability")
                {
                    ApplicationArea = All;
                    Caption = 'Wholesale Availability';
                    Image = ItemAvailability;
                    RunObject = Page "BET FN Whole Sale Availability";
                    ToolTip = 'Specifies the Wholesale Availability action.';
                }
                action("Purchase Order Statistic")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Order Statistic';
                    Image = Statistics;
                    RunObject = Page "BET FN Purchase Ord Stats Fltr";
                    ToolTip = 'Specifies the Purchase Order Statistic action.';
                }
                action("Item Search")
                {
                    ApplicationArea = All;
                    Caption = 'Item Search';
                    Image = Item;
                    RunObject = Page "BET FN Item Search";
                    ToolTip = 'Specifies the Item Search action.';
                }
                action("Document Search")
                {
                    ApplicationArea = All;
                    Caption = 'Document Search';
                    Image = Find;
                    RunObject = Page "BET FN Document Search Fashion";
                    ToolTip = 'Specifies the Document Search action.';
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
                    ToolTip = 'Specifies the Purchases & Payables Setup action.';
                }
                action("Fashion Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Setup';
                    Image = Setup;
                    RunObject = Page "BET FN Fashion Setup";
                    ToolTip = 'Specifies the Fashion Setup action.';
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
                    ToolTip = 'Specifies the Navigate action.';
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
                ToolTip = 'Specifies the Models action.';
            }
            action("Ingredient List")
            {
                ApplicationArea = All;
                Caption = 'Ingredients';
                RunObject = Page "BET FN Ingredient List";
                ToolTip = 'Specifies the Ingredients action.';
            }
            action("Sales Quotes")
            {
                ApplicationArea = All;
                Caption = 'Sales Quotes';
                Image = Quote;
                RunObject = Page "Sales Quotes";
                ToolTip = 'Specifies the Sales Quotes action.';
            }
            action("Sales Orders")
            {
                ApplicationArea = All;
                Caption = 'Sales Orders';
                RunObject = Page "Sales Order List";
                ToolTip = 'Specifies the Sales Orders action.';
            }
            action(Customers)
            {
                ApplicationArea = All;
                Caption = 'Customers';
                RunObject = Page "Customer List";
                ToolTip = 'Specifies the Customers action.';
            }
            action(Balance)
            {
                ApplicationArea = All;
                Caption = 'Balance';
                Image = Balance;
                RunObject = Page "Customer List";
                RunPageView = WHERE("Balance (LCY)" = FILTER(<> 0));
                ToolTip = 'Specifies the Balance action.';
            }
            action("Purchase Orders")
            {
                ApplicationArea = All;
                Caption = 'Purchase Orders';
                RunObject = Page "Purchase Order List";
                ToolTip = 'Specifies the Purchase Orders action.';
            }
            action("Purchase Invoices")
            {
                ApplicationArea = All;
                Caption = 'Purchase Invoices';
                RunObject = Page "Purchase Invoices";
                ToolTip = 'Specifies the Purchase Invoices action.';
            }
            action("Warehouse Receipts")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Receipts';
                RunObject = Page "Warehouse Receipts";
                ToolTip = 'Specifies the Warehouse Receipts action.';
            }
            action(Vendors)
            {
                ApplicationArea = All;
                Caption = 'Vendors';
                RunObject = Page "Vendor List";
                ToolTip = 'Specifies the Vendors action.';
            }
            action("QC Documents")
            {
                ApplicationArea = All;
                Caption = 'QC Documents';
                RunObject = Page "BET FN Quality Checksum";
                ToolTip = 'Specifies the QC Documents action.';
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
                    ToolTip = 'Specifies the Models action.';
                }
                action(Items)
                {
                    ApplicationArea = All;
                    Caption = 'Items';
                    RunObject = Page "Item List";
                    ToolTip = 'Specifies the Items action.';
                }
                action(Ingredients)
                {
                    ApplicationArea = All;
                    Caption = 'Ingredients';
                    RunObject = Page "BET FN Ingredient List";
                    ToolTip = 'Specifies the Ingredients action.';
                }
                action("EAN List")
                {
                    ApplicationArea = All;
                    Caption = 'EANs';
                    RunObject = Page "BET FN EAN List";
                    ToolTip = 'Specifies the EANs action.';
                }
                action(Bundles)
                {
                    ApplicationArea = All;
                    Caption = 'Bundles';
                    RunObject = Page "BET FN Bundle List";
                    ToolTip = 'Specifies the Bundles action.';
                }
                action("Sales Bonus Item")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Bonus Item';
                    RunObject = Page "BET FN Sales Bonus Item";
                    ToolTip = 'Specifies the Sales Bonus Item action.';
                }
                action("Stockkeeping Unit List")
                {
                    ApplicationArea = All;
                    Caption = 'Stockkeeping Units';
                    RunObject = Page "Stockkeeping Unit List";
                    ToolTip = 'Specifies the Stockkeeping Units action.';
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
                    ToolTip = 'Specifies the Divisions action.';
                }
                action("Main Waregroup")
                {
                    ApplicationArea = All;
                    Caption = 'Main Waregroups';
                    RunObject = Page "BET FN Main Waregroup";
                    ToolTip = 'Specifies the Main Waregroups action.';
                }
                action("Item Categories")
                {
                    ApplicationArea = All;
                    Caption = 'Item Categories';
                    RunObject = Page "Item Categories";
                    ToolTip = 'Specifies the Item Categories action.';
                }
                action("Brands List")
                {
                    ApplicationArea = All;
                    Caption = 'Brands';
                    RunObject = Page "BET FN Brands List";
                    ToolTip = 'Specifies the Brands action.';
                }
                action("Size Runs List")
                {
                    ApplicationArea = All;
                    Caption = 'Size Runs';
                    RunObject = Page "BET FN Size Run List";
                    ToolTip = 'Specifies the Size Runs action.';
                }
                action("Country Size Translation")
                {
                    ApplicationArea = All;
                    Caption = 'Country Size Translation';
                    RunObject = Page "BET FN Country Size Tranln";
                    ToolTip = 'Specifies the Country Size Translation action.';
                }
                action(Colours)
                {
                    ApplicationArea = All;
                    Caption = 'Colours';
                    RunObject = Page "BET FN Colours";
                    ToolTip = 'Specifies the Colours action.';
                }
                action("Price Class")
                {
                    ApplicationArea = All;
                    Caption = 'Price Class';
                    RunObject = Page "BET FN Price Classification";
                    ToolTip = 'Specifies the Price Class action.';
                }
                action("Rounded Prices List")
                {
                    ApplicationArea = All;
                    Caption = 'Rounded Prices List';
                    RunObject = Page "BET FN Rounded Prices List";
                    ToolTip = 'Specifies the Rounded Prices List action.';
                }
                action("Sales Bonus Codes")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Bonus Codes';
                    RunObject = Page "BET FN Sales Bonus";
                    ToolTip = 'Specifies the Sales Bonus Codes action.';
                }
                action("Label Types")
                {
                    ApplicationArea = All;
                    Caption = 'Label Types';
                    RunObject = Page "BET FN Label Type";
                    ToolTip = 'Specifies the Label Types action.';
                }
                action("Units of Measure")
                {
                    ApplicationArea = All;
                    Caption = 'Units of Measure';
                    RunObject = Page "Units of Measure";
                    ToolTip = 'Specifies the Units of Measure action.';
                }
                action("Fashion Dimensions")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimensions';
                    RunObject = Page "BET FN Fashion Dimensions";
                    ToolTip = 'Specifies the Fashion Dimensions action.';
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
                    ToolTip = 'Specifies the Seasons action.';
                }
                action("Location List")
                {
                    ApplicationArea = All;
                    Caption = 'Location List';
                    RunObject = Page "Location List";
                    ToolTip = 'Specifies the Location List action.';
                }
                action("Standard Text Codes")
                {
                    ApplicationArea = All;
                    Caption = 'Standard Text Codes';
                    RunObject = Page "Standard Text Codes";
                    ToolTip = 'Specifies the Standard Text Codes action.';
                }
                action("Base Calendar")
                {
                    ApplicationArea = All;
                    Caption = 'Base Calendar';
                    RunObject = Page "Base Calendar List";
                    ToolTip = 'Specifies the Base Calendar action.';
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
                    ToolTip = 'Specifies the Collections action.';
                }
                action("Model List")
                {
                    ApplicationArea = All;
                    Caption = 'Models List';
                    RunObject = Page "BET FN Model List";
                    ToolTip = 'Specifies the Models List action.';
                }
                action("Calculations List")
                {
                    ApplicationArea = All;
                    Caption = 'Calculations List';
                    RunObject = Page "BET FN Calculation List";
                    ToolTip = 'Specifies the Calculations List action.';
                }
                action("Ingredients List")
                {
                    ApplicationArea = All;
                    Caption = 'Ingredients';
                    RunObject = Page "BET FN Ingredient List";
                    ToolTip = 'Specifies the Ingredients action.';
                }
                action("Production BOM List (Base)")
                {
                    ApplicationArea = All;
                    Caption = 'Production BOM List (Base)';
                    RunObject = Page "Production BOM List";
                    ToolTip = 'Specifies the Production BOM List (Base) action.';
                }
                action("Routing List")
                {
                    ApplicationArea = All;
                    Caption = 'Routing List';
                    RunObject = Page "Routing List";
                    ToolTip = 'Specifies the Routing List action.';
                }
                action(Employees)
                {
                    ApplicationArea = All;
                    Caption = 'Employees';
                    RunObject = Page "Salespersons/Purchasers";
                    ToolTip = 'Specifies the Employees action.';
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
                    ToolTip = 'Specifies the Washing Labels action.';
                }
                action("Sample Types")
                {
                    ApplicationArea = All;
                    Caption = 'Sample Types';
                    RunObject = Page "BET FN Sample Type";
                    ToolTip = 'Specifies the Sample Types action.';
                }
                action("Model Procedure Tasks")
                {
                    ApplicationArea = All;
                    Caption = 'Model Procedure Tasks';
                    RunObject = Page "BET FN Model Procedure Tasks";
                    ToolTip = 'Specifies the Model Procedure Tasks action.';
                }
                action("Model Procedure Template")
                {
                    ApplicationArea = All;
                    Caption = 'Model Procedure Template';
                    RunObject = Page "BET FN Model Procedure Tmplt";
                    ToolTip = 'Specifies the Model Procedure Template action.';
                }
                action("Admeasurement Scale Templates")
                {
                    ApplicationArea = All;
                    Caption = 'Admeasurement Scale Templates';
                    RunObject = Page "BET FN Admeasurement Tmplt Lt";
                    ToolTip = 'Specifies the Admeasurement Scale Templates action.';
                }
                action("Admeas. Column Template")
                {
                    ApplicationArea = All;
                    Caption = 'Admeas. Column Template';
                    RunObject = Page "BET FN Admeasurement Col Tmplt";
                    ToolTip = 'Specifies the Admeas. Column Template action.';
                }
                action("Property Groups")
                {
                    ApplicationArea = All;
                    Caption = 'Property Groups';
                    RunObject = Page "BET FN Property Groups";
                    ToolTip = 'Specifies the Property Groups action.';
                }
                action(Properties)
                {
                    ApplicationArea = All;
                    Caption = 'Properties';
                    RunObject = Page "BET FN Property Definition";
                    ToolTip = 'Specifies the Properties action.';
                }
                action("Property Template")
                {
                    ApplicationArea = All;
                    Caption = 'Property Template';
                    RunObject = Page "BET FN Property Template";
                    ToolTip = 'Specifies the Property Template action.';
                }
                action("Material Class")
                {
                    ApplicationArea = All;
                    Caption = 'Material Class';
                    RunObject = Page "BET FN Material Classification";
                    ToolTip = 'Specifies the Material Class action.';
                }
                action("Ingredient Content")
                {
                    ApplicationArea = All;
                    Caption = 'Ingredient Content';
                    RunObject = Page "BET FN Ingredient Content";
                    ToolTip = 'Specifies the Ingredient Content action.';
                }
                action(Material)
                {
                    ApplicationArea = All;
                    Caption = 'Materials';
                    RunObject = Page "BET FN Material List";
                    ToolTip = 'Specifies the Materials action.';
                }
                action("Accessory Classes")
                {
                    ApplicationArea = All;
                    Caption = 'Accessory Classes';
                    RunObject = Page "BET FN Accessory Class";
                    ToolTip = 'Specifies the Accessory Classes action.';
                }
                action(Accessories)
                {
                    ApplicationArea = All;
                    Caption = 'Accessories';
                    RunObject = Page "BET FN Accessory";
                    ToolTip = 'Specifies the Accessories action.';
                }
                action("Property Text Classes")
                {
                    ApplicationArea = All;
                    Caption = 'Property Text Classes';
                    RunObject = Page "BET FN Property Text Class";
                    ToolTip = 'Specifies the Property Text Classes action.';
                }
                action("Property Text")
                {
                    ApplicationArea = All;
                    Caption = 'Property Text';
                    RunObject = Page "BET FN Property Text Header";
                    ToolTip = 'Specifies the Property Text action.';
                }
                action("Collection Themes")
                {
                    ApplicationArea = All;
                    Caption = 'Collection Themes';
                    RunObject = Page "BET FN Collection Themes";
                    ToolTip = 'Specifies the Collection Themes action.';
                }
                action("Program")
                {
                    ApplicationArea = All;
                    Caption = 'Program';
                    RunObject = Page "BET FN Program";
                    ToolTip = 'Specifies the Program action.';
                }
                action("Target Groups")
                {
                    ApplicationArea = All;
                    Caption = 'Target Groups';
                    RunObject = Page "BET FN Target Group";
                    ToolTip = 'Specifies the Target Groups action.';
                }
                action("Price Level")
                {
                    ApplicationArea = All;
                    Caption = 'Price Level';
                    RunObject = Page "BET FN Price Level";
                    ToolTip = 'Specifies the Price Level action.';
                }
                action("Calculation Templates")
                {
                    ApplicationArea = All;
                    Caption = 'Calculation Templates';
                    RunObject = Page "BET FN Calculation Templates";
                    ToolTip = 'Specifies the Calculation Templates action.';
                }
                action("Label Type")
                {
                    ApplicationArea = All;
                    Caption = 'Label Type';
                    RunObject = Page "BET FN Label Type";
                    ToolTip = 'Specifies the Label Type action.';
                }
                action("Status Colours")
                {
                    ApplicationArea = All;
                    Caption = 'Status Colours';
                    RunObject = Page "BET FN Status Colours";
                    ToolTip = 'Specifies the Status Colours action.';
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
                    ToolTip = 'Specifies the Control Lines WWS action.';
                }
                action("Control Lines EDI")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines EDI';
                    RunObject = Page "BET FN Control Lines EDI";
                    ToolTip = 'Specifies the Control Lines EDI action.';
                }
                action("Control Lines IC")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines IC';
                    RunObject = Page "BET FN Control Lines IC";
                    ToolTip = 'Specifies the Control Lines IC action.';
                }
                action("Control Lines NAS")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines NAS';
                    RunObject = Page "BET FN Control Lines Job Queue";
                    ToolTip = 'Specifies the Control Lines NAS action.';
                }
                action("Control Lines FICO")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines FICO';
                    RunObject = Page "BET FN Control Lines Fico";
                    ToolTip = 'Specifies the Control Lines FICO action.';
                }
                action("<Page Control Line Company Setup>")
                {
                    ApplicationArea = All;
                    Caption = 'Controll Line Company Setup';
                    Image = SetupList;
                    RunObject = Page "BET FN Control Line Co Setup";
                    ToolTip = 'Specifies the Controll Line Company Setup action.';
                }
            }
        }
    }
}

