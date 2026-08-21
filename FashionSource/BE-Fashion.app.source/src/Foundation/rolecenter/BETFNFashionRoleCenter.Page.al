/// <summary>
/// [rolecenter]
/// Modules: 
/// </summary>
page 5232620 "BET FN Fashion Role Center"
{
    Caption = 'Role Center';
    PageType = RoleCenter;
    Extensible = true;

    layout
    {
        area(RoleCenter)
        {
            group(Control1900724808)
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#48254 Pending removal - Legacy role center groups replaced by updated activity parts (will be removed in 30.5)';
                ObsoleteTag = '27.5';
                Visible = false;
                ShowCaption = false;
            }
            group(Control1900724708)
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#48254 Pending removal - Legacy role center groups replaced by updated activity parts (will be removed in 30.5)';
                ObsoleteTag = '27.5';
                ShowCaption = false;
                Visible = false;

            }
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
            part(BusinessPerformance; "Help And Chart Wrapper")
            {
                ApplicationArea = All;
            }
            part(PowerBIEmbeddedReportPart; "Power BI Embedded Report Part")
            {
                ApplicationArea = Basic, Suite;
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

    actions
    {
        area(Processing)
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
                    ToolTip = 'Company Information';
                    Image = CompanyInformation;
                    RunObject = page "Company Information";
                }
                action("General Ledger Setup")
                {
                    ApplicationArea = All;
                    Caption = 'General Ledger Setup';
                    ToolTip = 'General Ledger Setup';
                    Image = GeneralPostingSetup;
                    RunObject = page "General Ledger Setup";
                }
                action("Purchases & Payables Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Purchases & Payables Setup';
                    ToolTip = 'Purchases & Payables Setup';
                    Image = ReceivablesPayablesSetup;
                    RunObject = page "Purchases & Payables Setup";
                }
                action("Sales & Receivables Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Sales & Receivables Setup';
                    ToolTip = 'Sales & Receivables Setup';
                    Image = ReceivablesPayablesSetup;
                    RunObject = page "Sales & Receivables Setup";
                }
                action("Customer Structure List")
                {
                    ApplicationArea = All;
                    Caption = 'Customer Structure List';
                    ToolTip = 'Customer Structure List';
                    Image = Hierarchy;
                    RunObject = page "BET FN Customer Struct List";
                }
                action("IC Setup")
                {
                    ApplicationArea = All;
                    Caption = 'IC Setup';
                    ToolTip = 'IC Setup';
                    Image = Setup;
                    RunObject = page "BET FN Intercompany Setup FN";
                }
                action("Marketing Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Marketing Setup';
                    ToolTip = 'Marketing Setup';
                    Image = MarketingSetup;
                    RunObject = page "Marketing Setup";
                }
                action("Fashion Setup")
                {
                    ApplicationArea = All;
                    Caption = 'BE-terna Fashion Setup';
                    ToolTip = 'BE-terna Fashion Setup';
                    Image = Setup;
                    RunObject = page "BET FN Fashion Setup";
                }
                action("Fashion Dimensions")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimensions';
                    ToolTip = 'Fashion Dimensions';
                    Image = Dimensions;
                    RunObject = page "BET FN Fashion Dimensions";
                }
                action("PDM Setup")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = R;
                    ApplicationArea = All;
                    Caption = 'PDM Setup';
                    ToolTip = 'PDM Setup';
                    Image = SetupList;
                    RunObject = page "BET FN PDM Setup";
                }
                action("Inventory Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Inventory Setup';
                    ToolTip = 'Inventory Setup';
                    Image = InventorySetup;
                    RunObject = page "Inventory Setup";
                }
                action("Page BE.Warehouse Setup")
                {
                    ApplicationArea = All;
                    Caption = 'BE-Warehouse Setup';
                    ToolTip = 'BE-Warehouse Setup';
                    Image = InventorySetup;
                    RunObject = page "BET FN BE Warehouse Setup";
                }
                action("Providing Setup")
                {
                    AccessByPermission = tabledata "BET FN Providing Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Providing Setup';
                    ToolTip = 'Providing Setup';
                    Image = ProductionSetup;
                    RunObject = page "BET FN Providing Setup";
                }
                action("Quality Check Setup")
                {
                    AccessByPermission = tabledata "BET FN Quality Check Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Quality Check Setup';
                    ToolTip = 'Quality Check Setup';
                    Image = Setup;
                    RunObject = page "BET FN Quality Check Setup";
                }
                action("Print Container Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Print Container Setup';
                    ToolTip = 'Print Container Setup';
                    Image = PrintForm;
                    RunObject = page "BET FN Print Container Setup";
                }
                action("Change Log Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Change Log Setup';
                    ToolTip = 'Change Log Setup';
                    Image = LogSetup;
                    RunObject = page "Change Log Setup";
                }
                action("Document Search")
                {
                    ApplicationArea = All;
                    Caption = 'Document Search';
                    ToolTip = 'Document Search';
                    Image = Find;
                    RunObject = page "BET FN Doc. Search Fashion";
                }
                action("Advanced Inventory Information")
                {
                    ApplicationArea = All;
                    Caption = 'Advanced Inventory Information';
                    ToolTip = 'Advanced Inventory Information';
                    Image = ItemTracing;
                    RunObject = page "BET FN Advanced Invt Info";
                }
                action("Controll Line Company Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Controll Line Company Setup';
                    ToolTip = 'Controll Line Company Setup';
                    Image = SetupList;
                    RunObject = page "BET FN Control Line Co Setup";
                }
            }
            group(History)
            {
                Caption = 'History';
                action(Navigate)
                {
                    ApplicationArea = All;
                    Caption = 'Navigate';
                    ToolTip = 'Navigate';
                    Image = Navigate;
                    RunObject = page Navigate;
                }
            }
            group(Warehouse)
            {
                Caption = 'Warehouse';
                action("Picking Scanpages")
                {
                    ApplicationArea = All;
                    Caption = 'Picking Scanpages';
                    ToolTip = 'Picking Scanpages';
                    Image = PickWorksheet;
                    RunObject = page "BET FN Scanpage";
                }
            }
        }
        area(Embedding)
        {
            action("Sales Quotes")
            {
                ApplicationArea = All;
                Caption = 'Sales Quotes';
                ToolTip = 'Sales Quotes';
                Image = Quote;
                RunObject = page "Sales Quotes";
            }
            action("Sales Orders")
            {
                ApplicationArea = All;
                Caption = 'Sales Orders';
                ToolTip = 'Sales Orders';
                RunObject = page "Sales Order List";
            }
            action(Customers)
            {
                ApplicationArea = All;
                Caption = 'Customers';
                ToolTip = 'Customers';
                RunObject = page "Customer List";
            }
            action(Balance)
            {
                ApplicationArea = All;
                Caption = 'Balance';
                ToolTip = 'Balance';
                Image = Balance;
                RunObject = page "Customer List";
                RunPageView = where("Balance (LCY)" = filter(<> 0));
            }
            action("Purchase Orders")
            {
                ApplicationArea = All;
                Caption = 'Purchase Orders';
                ToolTip = 'Purchase Orders';
                RunObject = page "Purchase Order List";
            }
            action("Purchase Invoices")
            {
                ApplicationArea = All;
                Caption = 'Purchase Invoices';
                ToolTip = 'Purchase Invoices';
                RunObject = page "Purchase Invoices";
            }
            action("Warehouse Receipts")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Receipts';
                ToolTip = 'Warehouse Receipts';
                RunObject = page "Warehouse Receipts";
            }
            action(Vendors)
            {
                ApplicationArea = All;
                Caption = 'Vendors';
                ToolTip = 'Vendors';
                RunObject = page "Vendor List";
            }
            action(Balance2)
            {
                ApplicationArea = All;
                Caption = 'Balance';
                ToolTip = 'Balance.';
                Image = Balance;
                RunObject = page "Vendor List";
                RunPageView = where("Balance (LCY)" = filter(<> 0));
            }
            action(Items)
            {
                ApplicationArea = All;
                Caption = 'Items';
                ToolTip = 'Items';
                RunObject = page "Item List";
            }
        }
        area(Sections)
        {
            group("Master Data Items")
            {
                Caption = 'Master Data Items';
                Image = SNInfo;
                action(Models)
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Models';
                    ToolTip = 'Models';
                    RunObject = page "BET FN Model List";
                }
                action("Item List")
                {
                    ApplicationArea = All;
                    Caption = 'Items';
                    ToolTip = 'Items.';
                    RunObject = page "Item List";
                }
                action(Ingredients)
                {
                    ApplicationArea = All;
                    Caption = 'Ingredients';
                    ToolTip = 'Ingredients';
                    RunObject = page "BET FN Ingredient List";
                }
                action("EAN List")
                {
                    ApplicationArea = All;
                    Caption = 'EAN Codes';
                    ToolTip = 'Open the list of EAN Codes.';
                    RunObject = page "BET FN EAN List";
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#35558: replaced by GTIN List, switch to the new action immediately';
                    ObsoleteTag = '26.3';
                }
                action("GTIN List")
                {
                    ApplicationArea = All;
                    Caption = 'GTINs', Locked = true;
                    ToolTip = 'Open the list of GTIN Codes.';
                    Image = BarCode;
                    RunObject = page "Item Reference List";
                    RunPageView = sorting("Item No.") where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
                }
                action("Ident Numbers")
                {
                    ApplicationArea = All;
                    Caption = 'Ident Numbers';
                    ToolTip = 'Ident Numbers';
                    RunObject = page "BET FN Identification Nos Lt";
                }
                action(Bundles)
                {
                    ApplicationArea = All;
                    Caption = 'Bundles';
                    ToolTip = 'Bundles';
                    RunObject = page "BET FN Bundle List";
                }
                action("Sales Bonus Item")
                {
                    AccessByPermission = tabledata "BET FN Sales Bonus" = R;
                    ApplicationArea = All;
                    Caption = 'Sales Bonus Item';
                    ToolTip = 'Sales Bonus Item';
                    RunObject = page "BET FN Sales Bonus Item";
                }
                action("Stockkeeping Unit List")
                {
                    ApplicationArea = All;
                    Caption = 'Stockkeeping Units';
                    ToolTip = 'Stockkeeping Units';
                    RunObject = page "Stockkeeping Unit List";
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
                    ToolTip = 'Divisions';
                    RunObject = page "BET FN Division";
                }
                action("Main Waregroup")
                {
                    ApplicationArea = All;
                    Caption = 'Main Waregroups';
                    ToolTip = 'Main Waregroups';
                    RunObject = page "BET FN Main Waregroup";
                }
                action("Item Categories")
                {
                    ApplicationArea = All;
                    Caption = 'Item Categories';
                    ToolTip = 'Item Categories';
                    RunObject = page "Item Categories";
                }
                action("Brands List")
                {
                    ApplicationArea = All;
                    Caption = 'Brands';
                    ToolTip = 'Brands';
                    RunObject = page "BET FN Brands List";
                }
                action("Size Runs List")
                {
                    ApplicationArea = All;
                    Caption = 'Size Runs';
                    ToolTip = 'Size Runs';
                    RunObject = page "BET FN Size Run List";
                }
                action("Country Size Translation")
                {
                    ApplicationArea = All;
                    Caption = 'Country Size Translation';
                    ToolTip = 'Country Size Translation';
                    RunObject = page "BET FN Country Size Tranln";
                }
                action(Colours)
                {
                    ApplicationArea = All;
                    Caption = 'Colours';
                    ToolTip = 'Colours';
                    RunObject = page "BET FN Colours";
                }
                action("Statistic Colours")
                {
                    ApplicationArea = All;
                    Caption = 'Statistic Colours';
                    ToolTip = 'Statistic Colours';
                    RunObject = page "BET FN Statistic Colours";
                }
                action("Price Class")
                {
                    AccessByPermission = tabledata "BET FN Price Classification" = R;
                    ApplicationArea = All;
                    Caption = 'Price Class';
                    ToolTip = 'Price Class';
                    RunObject = page "BET FN Price Classification";
                }
                action("Rounded Prices List")
                {
                    AccessByPermission = tabledata "BET FN Rounded Prices Header" = R;
                    ApplicationArea = All;
                    Caption = 'Rounded Prices List';
                    ToolTip = 'Rounded Prices List';
                    RunObject = page "BET FN Rounded Prices List";
                }
                action("Sales Bonus Codes")
                {
                    AccessByPermission = tabledata "BET FN Sales Bonus" = R;
                    ApplicationArea = All;
                    Caption = 'Sales Bonus Codes';
                    ToolTip = 'Sales Bonus Codes';
                    RunObject = page "BET FN Sales Bonus";
                }
                action("Label Types")
                {
                    ApplicationArea = All;
                    Caption = 'Label Types';
                    ToolTip = 'Label Types';
                    RunObject = page "BET FN Label Type";
                }
                action("Units of Measure")
                {
                    ApplicationArea = All;
                    Caption = 'Units of Measure';
                    ToolTip = 'Units of Measure';
                    RunObject = page "Units of Measure";
                }
                action("Fashion Dimensions2")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimensions';
                    ToolTip = 'Fashion Dimensions.';
                    RunObject = page "BET FN Fashion Dimensions";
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
                    ToolTip = 'Seasons';
                    RunObject = page "BET FN Season";
                }
                action("Location List")
                {
                    ApplicationArea = All;
                    Caption = 'Locations';
                    ToolTip = 'Locations';
                    RunObject = page "Location List";
                }
                action("Sales Zone")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Zone';
                    ToolTip = 'Sales Zone';
                    RunObject = page "BET FN Sales Zone";
                }
                action("Location Ranking")
                {
                    ApplicationArea = All;
                    Caption = 'Location Ranking';
                    ToolTip = 'Location Ranking';
                    RunObject = page "BET FN Branch Ranking";
                }
                action("Standard Text Codes")
                {
                    ApplicationArea = All;
                    Caption = 'Standard Text Codes';
                    ToolTip = 'Standard Text Codes';
                    RunObject = page "Standard Text Codes";
                }
                action("Order Types")
                {
                    ApplicationArea = All;
                    Caption = 'Order Types';
                    ToolTip = 'Order Types';
                    RunObject = page "BET FN Order Types";
                }
                action("Base Calendar")
                {
                    ApplicationArea = All;
                    Caption = 'Base Calendar';
                    ToolTip = 'Base Calendar';
                    RunObject = page "Base Calendar List";
                }
                action(Currencies)
                {
                    ApplicationArea = All;
                    Caption = 'Currencies';
                    ToolTip = 'Currencies';
                    RunObject = page Currencies;
                }
                action("Fashion Document Source Tables")
                {
                    ApplicationArea = All;
                    Caption = 'External Document Source Tables';
                    ToolTip = 'External Document Source Tables';
                    RunObject = page "BET FN Fashion Doc Src Tabs";
                }
                action("Fashion Document Attachment Types")
                {
                    ApplicationArea = All;
                    Caption = 'External Document Attachment Types';
                    ToolTip = 'External Document Attachment Types';
                    RunObject = page "BET FN Attachment Type";
                }
            }
            group("PDM Product Development")
            {
                Caption = 'PDM Product Development';
                Image = ProductDesign;
                Visible = false;
                action(Collection)
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Collections';
                    ToolTip = 'Collections';
                    RunObject = page "BET FN Collections List";
                }
                action("Models List")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Models';
                    ToolTip = 'Models';
                    RunObject = page "BET FN Model List";
                }
                action("Calculations List")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Calculations';
                    ToolTip = 'Calculations';
                    RunObject = page "BET FN Calculation List";
                }
                action("Ingredient List")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Ingredients';
                    ToolTip = 'Ingredients.';
                    RunObject = page "BET FN Ingredient List";
                }
                action("Production BOM List (Base)")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Production BOM List (Base)';
                    ToolTip = 'Production BOM List (Base)';
                    RunObject = page "Production BOM List";
                }
                action("Routing List")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Routings';
                    ToolTip = 'Routings';
                    RunObject = page "Routing List";
                }
                action(Employees)
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Employees';
                    ToolTip = 'Employees';
                    RunObject = page "Salespersons/Purchasers";
                }
            }
            group("PDM Setup Group")
            {
                Caption = 'PDM Setup';
                Image = Setup;
                Visible = false;
                action("Washing Labels2")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Washing Labels';
                    ToolTip = 'Washing Labels.';
                    RunObject = page "BET FN Washing Labels";
                }
                action("Sample Types2")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Sample Types';
                    ToolTip = 'Sample Types.';
                    RunObject = page "BET FN Sample Type";
                }
                action("Model Procedure Tasks")
                {
                    ApplicationArea = All;
                    Caption = 'Model Procedure Tasks';
                    ToolTip = 'Model Procedure Tasks.';
                    Visible = false;
                    RunObject = page "BET FN Model Procedure Tasks";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37157 Pending - Moved to Process Chain (26.0)';
                    ObsoleteTag = '26.5';
                }
                action("Model Procedure Template")
                {
                    ApplicationArea = All;
                    Caption = 'Model Procedure Template';
                    ToolTip = 'Model Procedure Template.';
                    Visible = false;
                    RunObject = page "BET FN Model Procedure Tmplt";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37157 Removed to Page Process Chain Task';
                    ObsoleteTag = '26.0';
                }
                action("Admeasurement Scale Templates2")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Admeasurement Scale Templates';
                    ToolTip = 'Admeasurement Scale Templates.';
                    RunObject = page "BET FN Admeasurement Tmplt Lt";
                }
                action("Admeas. Column Template2")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Admeas. Column Template';
                    ToolTip = 'Admeas. Column Template.';
                    RunObject = page "BET FN Admeasurement Col Tmplt";
                }
                action("Property Groups2")
                {
                    AccessByPermission = tabledata "BET FN Property Definition" = R;
                    ApplicationArea = All;
                    Caption = 'Property Groups';
                    ToolTip = 'Property Groups.';
                    RunObject = page "BET FN Property Groups";
                }
                action(Properties2)
                {
                    AccessByPermission = tabledata "BET FN Property Definition" = R;
                    ApplicationArea = All;
                    Caption = 'Properties';
                    ToolTip = 'Properties.';
                    RunObject = page "BET FN Property Definition";
                }
                action("Property Template2")
                {
                    AccessByPermission = tabledata "BET FN Property Definition" = R;
                    ApplicationArea = All;
                    Caption = 'Property Template';
                    ToolTip = 'Property Template.';
                    RunObject = page "BET FN Property Template";
                }
                action("Material Class2")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Material Class';
                    ToolTip = 'Material Class.';
                    RunObject = page "BET FN Material Classification";
                }
                action("Ingredient Content2")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Ingredient Content';
                    ToolTip = 'Ingredient Content.';
                    RunObject = page "BET FN Ingredient Content";
                }
                action(Material2)
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Materials';
                    ToolTip = 'Materials.';
                    RunObject = page "BET FN Material List";
                }
                action("Accessory Classes2")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Accessory Classes';
                    ToolTip = 'Accessory Classes.';
                    RunObject = page "BET FN Accessory Class";
                }
                action(Accessories2)
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Accessories';
                    ToolTip = 'Accessories.';
                    RunObject = page "BET FN Accessory";
                }
                action("Property Text Classes2")
                {
                    AccessByPermission = tabledata "BET FN Property Definition" = R;
                    ApplicationArea = All;
                    Caption = 'Property Text Classes';
                    ToolTip = 'Property Text Classes.';
                    RunObject = page "BET FN Property Text Class";
                }
                action("Property Text2")
                {
                    AccessByPermission = tabledata "BET FN Property Definition" = R;
                    ApplicationArea = All;
                    Caption = 'Property Text';
                    ToolTip = 'Property Text.';
                    RunObject = page "BET FN Property Text Header";
                }
                action("Collection Themes2")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#35451 Pending removal - Reason: deprecated (will be removed in [30.1])';
                    ObsoleteTag = '28.1';
                    Visible = false;
                    ApplicationArea = All;
                    Caption = 'Collection Themes';
                    ToolTip = 'Collection Themes.';
                    RunObject = page "BET FN Collection Themes";
                }
                action(Program2)
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Program';
                    ToolTip = 'Program.';
                    RunObject = page "BET FN Program";
                }
                action("Target Groups2")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Target Groups';
                    ToolTip = 'Target Groups.';
                    RunObject = page "BET FN Target Group";
                }
                action("Price Level2")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Price Level';
                    ToolTip = 'Price Level.';
                    RunObject = page "BET FN Price Level";
                }
                action("Calculation Templates2")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Calculation Templates';
                    ToolTip = 'Calculation Templates.';
                    RunObject = page "BET FN Calculation Templates";
                }
                action("Label Type2")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Label Type';
                    ToolTip = 'Label Type.';
                    RunObject = page "BET FN Label Type";
                }
                action("Status Colours2")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Status Colours';
                    ToolTip = 'Status Colours.';
                    RunObject = page "BET FN Status Colours";
                }
            }
            group(Purchase)
            {
                Caption = 'Purchase';
                Image = Purchasing;

                action(Vendors2)
                {
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    ToolTip = 'Vendors.';
                    RunObject = page "Vendor List";
                }
                action(Contacts)
                {
                    ApplicationArea = All;
                    Caption = 'Contacts';
                    ToolTip = 'Contacts';
                    RunObject = page "Contact List";
                }
                action("Collections List")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Collections';
                    ToolTip = 'Collections';
                    RunObject = page "BET FN Collections List";
                }
                action("Retail Campaign")
                {
                    AccessByPermission = tabledata "BET FN Retail Action Assigned" = R;
                    ApplicationArea = All;
                    Caption = 'Retail Campaigns';
                    ToolTip = 'Retail Campaigns';
                    RunObject = page "BET FN Retail Action List";
                }
                action("Order Proposals")
                {
                    AccessByPermission = tabledata "BET FN Order Proposal Header" = R;
                    ApplicationArea = All;
                    Caption = 'Order Proposals';
                    ToolTip = 'Order Proposals';
                    RunObject = page "BET FN Order Proposal List";
                }
                action("Purchase Orders2")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Orders';
                    ToolTip = 'Purchase Orders.';
                    RunObject = page "Purchase Order List";
                }
                action("Purchase Return Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Return Orders';
                    ToolTip = 'Purchase Return Orders';
                    RunObject = page "Purchase Return Order List";
                }
                action("Purchase Cr. Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Cr. Memos';
                    ToolTip = 'Purchase Cr. Memos';
                    RunObject = page "Purchase Credit Memos";
                }
                action("Purchase Invoices2")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Invoices';
                    ToolTip = 'Purchase Invoices.';
                    RunObject = page "Purchase Invoices";
                }
                action("Component Providings")
                {
                    AccessByPermission = tabledata "BET FN Component Providing Hdr" = R;
                    ApplicationArea = All;
                    Caption = 'Component Providings';
                    ToolTip = 'Component Providings';
                    RunObject = page "BET FN Component Providing Lt";
                }
                action("Receipt Difference")
                {
                    ApplicationArea = All;
                    Caption = 'Receipt Differences';
                    ToolTip = 'Management of Receipt Differences.';
                    RunObject = page "BET FN Receipt Difference";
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
                    ToolTip = 'Entry/Exit Points';
                    RunObject = page "Entry/Exit Points";
                }
                action("Countries/Regions")
                {
                    ApplicationArea = All;
                    Caption = 'Countries/Regions';
                    ToolTip = 'Countries/Regions';
                    RunObject = page "Countries/Regions";
                }
                action("Shipment Method")
                {
                    ApplicationArea = All;
                    Caption = 'Shipment Methods';
                    ToolTip = 'Shipment Methods';
                    RunObject = page "Shipment Methods";
                }
                action("Transport Method")
                {
                    ApplicationArea = All;
                    Caption = 'Transport Methods';
                    ToolTip = 'Transport Methods';
                    RunObject = page "Transport Methods";
                }
                action("Shipping Agents")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Agents';
                    ToolTip = 'Shipping Agents';
                    RunObject = page "Shipping Agents";
                }
                action("User Setup")
                {
                    ApplicationArea = All;
                    Caption = 'User Setup';
                    ToolTip = 'User Setup';
                    RunObject = page "User Setup";
                }
                action("Deficiency Template List")
                {
                    AccessByPermission = tabledata "BET FN Deficiency Header" = R;
                    ApplicationArea = All;
                    Caption = 'Deficiency Templates';
                    ToolTip = 'Deficiency Templates';
                    RunObject = page "BET FN Deficiency Tmplt List";
                }
                action("Deficiency Tasks")
                {
                    AccessByPermission = tabledata "BET FN Deficiency Header" = R;
                    ApplicationArea = All;
                    Caption = 'Deficiency Tasks';
                    ToolTip = 'Deficiency Tasks';
                    RunObject = page "BET FN Deficiency Task";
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
                    ToolTip = 'Vendors.';
                    RunObject = page "Vendor List";
                }
                action("Purchase Order List")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Orders';
                    ToolTip = 'Purchase Orders.';
                    RunObject = page "Purchase Order List";
                }
                action("Purchase Invoice List2")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Invoices';
                    ToolTip = 'Purchase Invoices.';
                    RunObject = page "Purchase Invoices";
                }
                action(Advices)
                {
                    AccessByPermission = tabledata "BET FN Advice Header" = R;
                    ApplicationArea = All;
                    Caption = 'Advices';
                    ToolTip = 'Advices.';
                    RunObject = page "BET FN Advice List";
                }
                action("Product Delivery Planning")
                {
                    ApplicationArea = All;
                    Caption = 'Product Delivery Planning';
                    RunObject = page "Product Delivery Planning List";
                    ToolTip = 'Manage delivery planning for items, including delivery dates and rhythms for vendors';
                }
                action("Whse. Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Warehouse Receipts';
                    ToolTip = 'Warehouse Receipts.';
                    RunObject = page "Warehouse Receipts";
                }
                action("Receipt Book List2")
                {
                    ApplicationArea = All;
                    Caption = 'Receipt Books';
                    ToolTip = 'Receipt Books.';
                    RunObject = page "BET FN Receipt Book List";
                }
                action("Deficiency List")
                {
                    AccessByPermission = tabledata "BET FN Deficiency Header" = R;
                    ApplicationArea = All;
                    Caption = 'Deficiencies';
                    ToolTip = 'Deficiencies';
                    RunObject = page "BET FN Deficiency List";
                }
                action("Retail Action List")
                {
                    AccessByPermission = tabledata "BET FN Retail Action Assigned" = R;
                    ApplicationArea = All;
                    Caption = 'Retail Action';
                    ToolTip = 'Retail Action.';
                    RunObject = page "BET FN Retail Action List";
                }
            }
            group("Posted Purchase Documents")
            {
                Caption = 'Posted Purchase Documents';
                Image = FiledPosted;

                action("Posted Advices")
                {
                    AccessByPermission = tabledata "BET FN Advice Header" = R;
                    ApplicationArea = All;
                    Caption = 'Posted Advices';
                    ToolTip = 'Posted Advices.';
                    RunObject = page "BET FN Posted Advice List";
                }
                action("Posted Purchase Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Purchase Receipts';
                    ToolTip = 'Posted Purchase Receipts';
                    RunObject = page "Posted Purchase Receipts";
                }
                action("Posted Warehouse Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Warehouse Receipts';
                    ToolTip = 'Posted Warehouse Receipts';
                    RunObject = page "Posted Whse. Receipt List";
                }
                action("Posted Purchase Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Purchase Invoices';
                    ToolTip = 'Posted Purchase Invoices';
                    RunObject = page "Posted Purchase Invoices";
                }
                action("Posted Return Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Return Shipments';
                    ToolTip = 'Posted Return Shipments';
                    RunObject = page "Posted Return Shipments";
                }
                action("Purchase Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Credit Memos';
                    ToolTip = 'Purchase Credit Memos';
                    RunObject = page "Posted Purchase Credit Memos";
                }
            }
            group(Sales)
            {
                Caption = 'Sales';
                Image = Sales;

                action("Customer List")
                {
                    ApplicationArea = All;
                    Caption = 'Customers';
                    ToolTip = 'Customers.';
                    RunObject = page "Customer List";
                }
                action("Sales Quotes2")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Quotes';
                    ToolTip = 'Sales Quotes.';
                    Image = Quote;
                    RunObject = page "Sales Quotes";
                }
                action("Sales Order List")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Orders';
                    ToolTip = 'Sales Orders.';
                    RunObject = page "Sales Order List";
                }
                action("Sales Return Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Return Orders';
                    ToolTip = 'Sales Return Orders';
                    RunObject = page "Sales Return Order List";
                }
                action("Sales Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Credit Memos';
                    ToolTip = 'Sales Credit Memos';
                    RunObject = page "Sales Credit Memos";
                }
                action("Sales Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Invoices';
                    ToolTip = 'Sales Invoices';
                    RunObject = page "Sales Invoice List";
                }
                action("Commission Calculation")
                {
                    AccessByPermission = tabledata "BET FN Commission" = R;
                    ApplicationArea = All;
                    Caption = 'Commission Calculation';
                    ToolTip = 'Commission Calculation';
                    RunObject = page "BET FN Commission Calcu Lt";
                }
                action("Bill of Materials")
                {
                    ApplicationArea = All;
                    Caption = 'Bill of Materials';
                    ToolTip = 'Bill of Materials';
                    RunObject = page "Assembly BOM";
                    Visible = false;
                }
                action("Customer Invoice Discount")
                {
                    ApplicationArea = All;
                    Caption = 'Customer Invoice Discount';
                    ToolTip = 'Customer Invoice Discount';
                    RunObject = page "Cust. Invoice Discounts";
                    Visible = false;
                }
                action("Correction Document List")
                {
                    AccessByPermission = tabledata "BET FN Order Correction Header" = R;
                    ApplicationArea = All;
                    Caption = 'Correction Documents';
                    ToolTip = 'Correction Documents';
                    RunObject = page "BET FN Order Correction List";
                }
                action("Warehouse Shipment List")
                {
                    ApplicationArea = All;
                    Caption = 'Warehouse Shipments';
                    ToolTip = 'View the list of ongoing warehouse shipments.';
                    RunObject = page "Warehouse Shipment List";
                }
                action("Collective Invoice Lists")
                {
                    AccessByPermission = tabledata "BET FN Collective Inv Lt Hdr" = R;
                    ApplicationArea = All;
                    Caption = 'Collective Invoices';
                    ToolTip = 'Collective Invoices';
                    RunObject = page "BET FN Collective Inv Lt Lt";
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
                    ToolTip = 'Standard Sales Codes';
                    RunObject = page "Standard Sales Codes";
                    Visible = false;
                }
                action("Salespeople/Purchasers")
                {
                    ApplicationArea = All;
                    Caption = 'Salespersons/Purchasers';
                    ToolTip = 'Salespersons/Purchasers';
                    RunObject = page "Salespersons/Purchasers";
                    Visible = false;
                }
                action(Agents)
                {
                    AccessByPermission = tabledata "BET FN Agent" = R;
                    ApplicationArea = All;
                    Caption = 'Agents';
                    ToolTip = 'Agents';
                    RunObject = page "BET FN Agent List";
                }
                action(Commission)
                {
                    AccessByPermission = tabledata "BET FN Commission" = R;
                    ApplicationArea = All;
                    Caption = 'Commission';
                    ToolTip = 'Commission';
                    RunObject = page "BET FN Commission List";
                }
                action("Customer Groups")
                {
                    ApplicationArea = All;
                    Caption = 'Customer Groups';
                    ToolTip = 'Customer Groups';
                    RunObject = page "BET FN Customer Group List";
                }
                action("Cancel Reasons")
                {
                    ApplicationArea = All;
                    Caption = 'Cancel Reasons';
                    ToolTip = 'Cancel Reasons';
                    RunObject = page "BET FN Cancel Reason";
                }
                action("Order Type List")
                {
                    ApplicationArea = All;
                    Caption = 'Order Types';
                    ToolTip = 'Order Types.';
                    RunObject = page "BET FN Order Types";
                }
                action("Payment Terms")
                {
                    ApplicationArea = All;
                    Caption = 'Payment Terms';
                    ToolTip = 'Payment Terms';
                    RunObject = page "Payment Terms";
                }
                action("Payment Methods")
                {
                    ApplicationArea = All;
                    Caption = 'Payment Methods';
                    ToolTip = 'Payment Methods';
                    RunObject = page "Payment Methods";
                }
                action("Shipping Agent")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Agent';
                    ToolTip = 'Shipping Agent';
                    RunObject = page "Shipping Agents";
                }
                action("Shipment Methods")
                {
                    ApplicationArea = All;
                    Caption = 'Shipment Methods';
                    ToolTip = 'Shipment Methods';
                    RunObject = page "Shipment Methods";
                }
                action("Shipping Units")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Units';
                    ToolTip = 'Shipping Units.';
                    RunObject = page "BET FN Shipping Units";
                }
                action("Shipping Costs")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Costs';
                    ToolTip = 'Shipping Costs';
                    RunObject = page "BET FN Ship. Costs";
                }
                action("Type of Send Invoices")
                {
                    AccessByPermission = tabledata "BET FN Type Of Send Document" = R;
                    ApplicationArea = All;
                    Caption = 'Type of Send Invoices';
                    ToolTip = 'Type of Send Invoices';
                    RunObject = page "BET FN Type Of Send Documents";
                }
                action("Picking Proposal Batch Setup List")
                {
                    AccessByPermission = tabledata "BET FN Picking Proposal Header" = R;
                    ApplicationArea = All;
                    Caption = 'Picking Proposal Batch Setup List';
                    ToolTip = 'Picking Proposal Batch Setup List';
                    RunObject = page "BET FN PickgPrpsl Bat Setup Lt";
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
                    ToolTip = 'Page Sales List Archive';
                    RunObject = page "Sales List Archive";
                }
                action("Posted Sales Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Invoices';
                    ToolTip = 'Open the list of posted sales credit memos.';
                    RunObject = page "Posted Sales Invoices";
                }
                action("Posted Sales Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Shipments';
                    ToolTip = 'Open the list of posted sales shipments.';
                    RunObject = page "Posted Sales Shipments";
                }
                action("Posted Sales Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Credit Memos';
                    ToolTip = 'Posted Sales Credit Memos';
                    RunObject = page "Posted Sales Credit Memos";
                }
                action("Posted Return Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Return Receipts';
                    ToolTip = 'Posted Return Receipts';
                    RunObject = page "Posted Return Receipts";
                }
                action("Posted Order Correction List")
                {
                    AccessByPermission = tabledata "BET FN Order Correction Header" = R;
                    ApplicationArea = All;
                    Caption = 'Posted Order Corrections';
                    ToolTip = 'Posted Order Corrections';
                    RunObject = page "BET FN Posted Order Cor Lt";
                }
                action("Posted Warehouse Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Warehouse Shipments';
                    ToolTip = 'Open the list of posted warehouse shipments.';
                    RunObject = page "Posted Whse. Shipment List";
                }
                action("Issued Reminders")
                {
                    ApplicationArea = All;
                    Caption = 'Issued Reminders';
                    ToolTip = 'Issued Reminders';
                    RunObject = page "Issued Reminder List";
                }
                action("Commission Entries")
                {
                    AccessByPermission = tabledata "BET FN Commission" = R;
                    ApplicationArea = All;
                    Caption = 'Commission Entries';
                    ToolTip = 'Commission Entries';
                    RunObject = page "BET FN Commission Entries";
                }
            }
            group(CRM)
            {
                Caption = 'CRM';
                Image = Marketing;

                action("Contact List")
                {
                    ApplicationArea = All;
                    Caption = 'Contacts';
                    ToolTip = 'Contacts.';
                    RunObject = page "Contact List";
                }
                action(Customers2)
                {
                    ApplicationArea = All;
                    Caption = 'Customers';
                    ToolTip = 'Customers.';
                    RunObject = page "Customer List";
                }
                action(Campaign)
                {
                    ApplicationArea = All;
                    Caption = 'Campaign';
                    ToolTip = 'Campaign';
                    RunObject = page "Campaign List";
                }
                action("Retail Actions")
                {
                    AccessByPermission = tabledata "BET FN Retail Action Assigned" = R;
                    ApplicationArea = All;
                    Caption = 'Retail Actions';
                    ToolTip = 'Retail Actions';
                    RunObject = page "BET FN Retail Action List";
                }
                action("Opportunity List")
                {
                    ApplicationArea = All;
                    Caption = 'Opportunities';
                    ToolTip = 'Opportunities';
                    RunObject = page "Opportunity List";
                }
                action(Segments)
                {
                    ApplicationArea = All;
                    Caption = 'Segments';
                    ToolTip = 'Segments';
                    RunObject = page "Segment List";
                }
                action(Salespeople)
                {
                    ApplicationArea = All;
                    Caption = 'Salespersons';
                    ToolTip = 'Salespersons';
                    RunObject = page "Salespersons/Purchasers";
                    RunPageView = where("BET FN Purchaser Yes No" = const(false));
                }
                action(Teams)
                {
                    ApplicationArea = All;
                    Caption = 'Teams';
                    ToolTip = 'Teams';
                    RunObject = page Teams;
                }
                action("Interaction Templates")
                {
                    ApplicationArea = All;
                    Caption = 'Interaction Templates';
                    ToolTip = 'Interaction Templates';
                    RunObject = page "Interaction Templates";
                }
                action("Interaction Groups")
                {
                    ApplicationArea = All;
                    Caption = 'Interaction Groups';
                    ToolTip = 'Interaction Groups';
                    RunObject = page "Interaction Groups";
                }
                action("Profile Questionnaires")
                {
                    ApplicationArea = All;
                    Caption = 'Profile Questionnaires';
                    ToolTip = 'Profile Questionnaires';
                    RunObject = page "Profile Questionnaires";
                }
            }
            group("Retail Management")
            {
                Caption = 'Retail Management';
                Image = ResourcePlanning;
                action("Label Print Jobs")
                {
                    AccessByPermission = tabledata "BET FN Label Print Job Header" = R;
                    ApplicationArea = All;
                    Caption = 'Label Print Jobs';
                    RunObject = page "BET FN Label Print Jobs";
                    ToolTip = 'Label Print Jobs';
                }
                action("Item Distribution List")
                {
                    AccessByPermission = tabledata "BET FN Distribution Hdr Purch" = R;
                    ApplicationArea = All;
                    Caption = 'Item Distributions';
                    ToolTip = 'Item Distributions';
                    RunObject = page "BET FN Item Distribution List";
                }
                action("Restacking List")
                {
                    AccessByPermission = tabledata "BET FN Restacking Header" = R;
                    ApplicationArea = All;
                    Caption = 'Restackings';
                    ToolTip = 'Restackings';
                    RunObject = page "BET FN Restacking List";
                }
                action("Pull Back List")
                {
                    AccessByPermission = tabledata "BET FN Pull Back Header" = R;
                    ApplicationArea = All;
                    Caption = 'Pull Backs';
                    ToolTip = 'Pull Backs';
                    RunObject = page "BET FN Pull Back List";
                }
                action("NOS Proposal List")
                {
                    AccessByPermission = tabledata "BET FN NOS Proposal Header" = R;
                    ApplicationArea = All;
                    Caption = 'NOS Proposals';
                    ToolTip = 'NOS Proposals';
                    RunObject = page "BET FN NOS Proposal List";
                }
                action("Keep on Stock Quantity")
                {
                    AccessByPermission = tabledata "BET FN Replenishment Header" = R;
                    ApplicationArea = All;
                    Caption = 'Keep on Stock Quantity';
                    ToolTip = 'Keep on Stock Quantity';
                    RunObject = page "BET FN Keep In Stock Qty Lt";
                }
                action("NOS Correction Factor")
                {
                    AccessByPermission = tabledata "BET FN Replenishment Header" = R;
                    ApplicationArea = All;
                    Caption = 'NOS Correction Factor';
                    ToolTip = 'NOS Correction Factor';
                    RunObject = page "BET FN NOS Correction Factor";
                }
                action("NOS Sales Entry to Replenish")
                {
                    AccessByPermission = tabledata "BET FN Replenishment Header" = R;
                    ApplicationArea = All;
                    Caption = 'NOS Sales Entry to Replenish';
                    ToolTip = 'NOS Sales Entry to Replenish';
                    RunObject = page "BET FN NOS Sales Ent To Rplnsh";
                }
                action("NOS Replenishment")
                {
                    AccessByPermission = tabledata "BET FN Replenishment Header" = R;
                    ApplicationArea = All;
                    Caption = 'NOS Replenishments';
                    ToolTip = 'NOS Replenishments';
                    RunObject = page "BET FN Replenishment List";
                }
                action("Item Journals")
                {
                    ApplicationArea = All;
                    Caption = 'Item Journals';
                    ToolTip = 'Item Journals';
                    RunObject = page "Item Journal Batches";
                }
                action("Price Management")
                {
                    AccessByPermission = tabledata "BET FN Price Mgt Header" = R;
                    ApplicationArea = All;
                    Caption = 'Price Managements';
                    ToolTip = 'Price Managements';
                    RunObject = page "BET FN Price Mgt List";
                }
                action("Posted Price Management")
                {
                    AccessByPermission = tabledata "BET FN Price Mgt Header" = R;
                    ApplicationArea = All;
                    Caption = 'Posted Price Managements';
                    ToolTip = 'Posted Price Managements';
                    RunObject = page "BET FN Posted Price Mgt Lt";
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
                    ToolTip = 'Warehouse Receipts.';
                    RunObject = page "Warehouse Receipts";
                }
                action(Advice2)
                {
                    AccessByPermission = tabledata "BET FN Advice Header" = R;
                    ApplicationArea = All;
                    Caption = 'Advices';
                    ToolTip = 'Advices.';
                    RunObject = page "BET FN Advice List";
                }
                action("Picking Proposal List")
                {
                    AccessByPermission = tabledata "BET FN Picking Proposal Header" = R;
                    ApplicationArea = All;
                    Caption = 'Picking Proposals';
                    ToolTip = 'Picking Proposals.';
                    RunObject = page "BET FN Picking Proposal List";
                }
                action("Warehouse Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Warehouse Shipments';
                    ToolTip = 'Warehouse Shipments.';
                    RunObject = page "Warehouse Shipment List";
                }
                action(Packages)
                {
                    AccessByPermission = tabledata "BET FN Package Header" = R;
                    ApplicationArea = All;
                    Caption = 'Packages';
                    ToolTip = 'Packages.';
                    RunObject = page "BET FN Package List";
                }
                action("Transfer Orders2")
                {
                    ApplicationArea = All;
                    Caption = 'Transfer Orders';
                    ToolTip = 'Transfer Orders.';
                    Image = Document;
                    RunObject = page "Transfer Orders";
                }
                action("Posted Transfer Shipments2")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Transfer Shipments';
                    ToolTip = 'Posted Transfer Shipments.';
                    RunObject = page "Posted Transfer Shipments";
                }
                action("Posted Transfer Receipts2")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Transfer Receipts';
                    ToolTip = 'Posted Transfer Receipts.';
                    RunObject = page "Posted Transfer Receipts";
                }
                action("Quality Checks2")
                {
                    AccessByPermission = tabledata "BET FN Quality Check Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Quality Checks';
                    ToolTip = 'Quality Checks.';
                    RunObject = page "BET FN Quality Checksum";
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
                    AccessByPermission = tabledata "Phys. Invt. Order Header" = R;
                    ApplicationArea = All;
                    Caption = 'Phys. Inventory Management';
                    ToolTip = 'Phys. Inventory Management';
                    RunObject = page "BET FN Physical Inventory Mgt";
                }
                action("Phys. Inventory Order List")
                {
                    AccessByPermission = tabledata "Phys. Invt. Order Header" = R;
                    ApplicationArea = All;
                    Caption = 'Phys. Inventory Orders';
                    ToolTip = 'Phys. Inventory Orders';
                    RunObject = page "Physical Inventory Orders";
                }
                action("Phys. Inventory Recording List")
                {
                    AccessByPermission = tabledata "Phys. Invt. Order Header" = R;
                    ApplicationArea = All;
                    Caption = 'Phys. Inventory Recordings';
                    ToolTip = 'Phys. Inventory Recordings';
                    RunObject = page "Phys. Inventory Recording List";
                }
                action("Posted Phys. Inventory Management")
                {
                    AccessByPermission = tabledata "Phys. Invt. Order Header" = R;
                    ApplicationArea = All;
                    Caption = 'Posted Phys. Inventory Managements';
                    ToolTip = 'Posted Phys. Inventory Managements';
                    RunObject = page "BET FN Physical Invt D Arch";
                }
                action("Posted Phys. Invt. Order List")
                {
                    AccessByPermission = tabledata "Phys. Invt. Order Header" = R;
                    ApplicationArea = All;
                    Caption = 'Posted Phys. Invt. Orders';
                    ToolTip = 'Posted Phys. Invt. Orders';
                    RunObject = page "Posted Phys. Invt. Order List";
                }
                action("Posted Phys. Inventory Recording List")
                {
                    AccessByPermission = tabledata "Phys. Invt. Order Header" = R;
                    ApplicationArea = All;
                    Caption = 'Posted Phys. Inventory Recordings';
                    ToolTip = 'Posted Phys. Inventory Recordings';
                    RunObject = page "Posted Phys. Invt. Rec. List";
                }
            }
            group("EDI with Vendors")
            {
                Caption = 'EDI with Vendors';
                Image = AdministrationSalesPurchases;
                Visible = false;
                action("EDI File Browser")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    ApplicationArea = All;
                    Caption = 'EDI File Browser';
                    ToolTip = 'EDI File Browser';
                    RunObject = page "BET FN EDI File Browser";
                }
                action("IN PRICAT List")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    ApplicationArea = All;
                    Caption = 'IN PRICATs';
                    ToolTip = 'IN PRICATs';
                    RunObject = page "BET FN IN PRICAT List";
                }
                action("IN ORDRSP List")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    ApplicationArea = All;
                    Caption = 'IN ORDRSPs';
                    ToolTip = 'IN ORDRSPs';
                    RunObject = page "BET FN IN ORDRSP List";
                }
                action("IN DESADV List")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    ApplicationArea = All;
                    Caption = 'IN DESADVs';
                    ToolTip = 'IN DESADVs';
                    RunObject = page "BET FN IN DESADV List";
                }
                action("IN INVOIC List")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    ApplicationArea = All;
                    Caption = 'IN INVOICs';
                    ToolTip = 'IN INVOICs';
                    RunObject = page "BET FN IN INVOIC List";
                }
                action("OUT ORDERS List")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    ApplicationArea = All;
                    Caption = 'OUT ORDERs';
                    ToolTip = 'OUT ORDERs';
                    RunObject = page "BET FN OUT ORDERS List";
                }
                action("OUT INVRPT List")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    ApplicationArea = All;
                    Caption = 'OUT INVRPTs';
                    ToolTip = 'OUT INVRPTs';
                    RunObject = page "BET FN OUT INVRPT List";
                }
                action("OUT SLSRPT List")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    ApplicationArea = All;
                    Caption = 'OUT SLSRPTs';
                    ToolTip = 'OUT SLSRPTs';
                    RunObject = page "BET FN OUT SLSRPT List";
                }
            }
            group("EDI with Customers")
            {
                Caption = 'EDI with Customers';
                Image = AdministrationSalesPurchases;
                Visible = false;

                action("EDI File Browser2")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    ApplicationArea = All;
                    Caption = 'EDI File Browser';
                    ToolTip = 'EDI File Browser.';
                    RunObject = page "BET FN EDI File Browser";
                }
                action("IN ORDERS")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    ApplicationArea = All;
                    Caption = 'IN ORDERs';
                    ToolTip = 'IN ORDERs';
                    RunObject = page "BET FN IN ORDERS List";
                }
                action("IN INVRPT")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    ApplicationArea = All;
                    Caption = 'IN INVRPTs';
                    ToolTip = 'IN INVRPTs';
                    RunObject = page "BET FN IN INVRPT List";
                }
                action("IN SLSRPT")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    ApplicationArea = All;
                    Caption = 'IN SLSRPTs';
                    ToolTip = 'IN SLSRPTs';
                    RunObject = page "BET FN IN SLSRPT List";
                }
                action("OUT PRICAT")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    ApplicationArea = All;
                    Caption = 'OUT PRICATs';
                    ToolTip = 'OUT PRICATs';
                    RunObject = page "BET FN OUT PRICAT List";
                }
                action("OUT ORDRSP")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    ApplicationArea = All;
                    Caption = 'OUT ORDRSPs';
                    ToolTip = 'OUT ORDRSPs';
                    RunObject = page "BET FN OUT ORDRSP List";
                }
                action("OUT DESADV")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    ApplicationArea = All;
                    Caption = 'OUT DESADVs';
                    ToolTip = 'OUT DESADVs';
                    RunObject = page "BET FN OUT DESADV List";
                }
                action("OUT INVOIC")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    ApplicationArea = All;
                    Caption = 'OUT INVOICs';
                    ToolTip = 'OUT INVOICs';
                    RunObject = page "BET FN OUT INVOIC List";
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
                    ToolTip = 'Chart of Accounts';
                    RunObject = page "Chart of Accounts";
                }
                action("Bank Accounts")
                {
                    ApplicationArea = All;
                    Caption = 'Bank Accounts';
                    ToolTip = 'Bank Accounts';
                    RunObject = page "Bank Account List";
                }
                action(Currencies2)
                {
                    ApplicationArea = All;
                    Caption = 'Currencies';
                    ToolTip = 'Currencies.';
                    RunObject = page Currencies;
                }
                action("Accounting Periods")
                {
                    ApplicationArea = All;
                    Caption = 'Accounting Periods';
                    ToolTip = 'Accounting Periods';
                    Image = AccountingPeriods;
                    RunObject = page "Accounting Periods";
                }
                action(Dimensions)
                {
                    ApplicationArea = All;
                    Caption = 'Dimensions';
                    ToolTip = 'Dimensions';
                    Image = Dimensions;
                    RunObject = page Dimensions;
                }
                action("Bank Account Posting Groups")
                {
                    ApplicationArea = All;
                    Caption = 'Bank Account Posting Groups';
                    ToolTip = 'Bank Account Posting Groups';
                    RunObject = page "Bank Account Posting Groups";
                }
                action("VAT Statements")
                {
                    ApplicationArea = All;
                    Caption = 'VAT Statements';
                    ToolTip = 'VAT Statements';
                    RunObject = page "VAT Statement Names";
                }
                action(Customer)
                {
                    ApplicationArea = All;
                    Caption = 'Customers';
                    ToolTip = 'Customers';
                    RunObject = page "Customer List";
                }
                action(Vendor)
                {
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    ToolTip = 'Vendors';
                    RunObject = page "Vendor List";
                }
            }
            group(Planning)
            {
                Caption = 'Planning';
                Image = ResourcePlanning;
                action("Planning Documents")
                {
                    AccessByPermission = tabledata "BET FN Planning Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Planning Documents';
                    ToolTip = 'Planning Documents';
                    RunObject = page "BET FN Planning Documents";
                }
                action("Setup Layout")
                {
                    AccessByPermission = tabledata "BET FN Planning Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Setup Layout';
                    ToolTip = 'Setup Layout.';
                    RunObject = page "BET FN Planning Layout Tmplts";
                }
                action("Setup Planning Levels")
                {
                    AccessByPermission = tabledata "BET FN Planning Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Setup Planning Levels';
                    ToolTip = 'Setup Planning Levels.';
                    RunObject = page "BET FN Planning Levels";
                }
                action("Setup Fiscal Year")
                {
                    AccessByPermission = tabledata "BET FN Planning Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Setup Fiscal Year';
                    ToolTip = 'Setup Fiscal Year.';
                    RunObject = page "BET FN Financial Year";
                }
                action("Setup Planning Types")
                {
                    AccessByPermission = tabledata "BET FN Planning Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Setup Planning Types';
                    ToolTip = 'Setup Planning Types.';
                    RunObject = page "BET FN Planning Type";
                }
                action("Setup Export Field References")
                {
                    AccessByPermission = tabledata "BET FN Planning Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Setup Export Field References';
                    ToolTip = 'Setup Export Field References.';
                    RunObject = page "BET FN Planning Export Fld Ref";
                }
                action("Planning Entries")
                {
                    AccessByPermission = tabledata "BET FN Planning Setup" = R;
                    ApplicationArea = All;
                    Caption = 'Planning Entries';
                    ToolTip = 'Planning Entries.';
                    RunObject = page "BET FN Planning Entries DWH";
                }
                action("NOS Planning")
                {
                    AccessByPermission = tabledata "BET FN Planning Setup" = R;
                    ApplicationArea = All;
                    Caption = 'NOS Planning';
                    ToolTip = 'NOS Planning.';
                    RunObject = page "Dispo NOS Headers";
                }
            }
            group(Journals)
            {
                Caption = 'Journals';
                Image = Journals;

                action("Item Journals Batches")
                {
                    ApplicationArea = All;
                    Caption = 'Item Journals';
                    ToolTip = 'Item Journals.';
                    RunObject = page "Item Journal Batches";
                }
                action("Purchase Journals")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Journals';
                    ToolTip = 'Purchase Journals';
                    RunObject = page "General Journal Batches";
                    RunPageView = where("Template Type" = const(Purchases),
                                        Recurring = const(false));
                }
                action("Sales Journals")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Journals';
                    ToolTip = 'Sales Journals';
                    RunObject = page "General Journal Batches";
                    RunPageView = where("Template Type" = const(Sales),
                                        Recurring = const(false));
                }
                action("Cash Receipt Journals")
                {
                    ApplicationArea = All;
                    Caption = 'Cash Receipt Journals';
                    ToolTip = 'Cash Receipt Journals';
                    Image = Journals;
                    RunObject = page "General Journal Batches";
                    RunPageView = where("Template Type" = const("Cash Receipts"),
                                        Recurring = const(false));
                }
                action("Payment Journals")
                {
                    ApplicationArea = All;
                    Caption = 'Payment Journals';
                    ToolTip = 'Payment Journals';
                    Image = Journals;
                    RunObject = page "General Journal Batches";
                    RunPageView = where("Template Type" = const(Payments),
                                        Recurring = const(false));
                }
                action("IC General Journals")
                {
                    ApplicationArea = All;
                    Caption = 'IC General Journals';
                    ToolTip = 'IC General Journals';
                    RunObject = page "General Journal Batches";
                    RunPageView = where("Template Type" = const(Intercompany),
                                        Recurring = const(false));
                }
                action("General Journals")
                {
                    ApplicationArea = All;
                    Caption = 'General Journals';
                    ToolTip = 'General Journals';
                    RunObject = page "General Journal Batches";
                    RunPageView = where("Template Type" = const(General),
                                        Recurring = const(false));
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
                    ToolTip = 'IC Partners';
                    RunObject = page "IC Partner List";
                }
                action("IC Chart of Accounts")
                {
                    ApplicationArea = All;
                    Caption = 'IC Chart of Accounts';
                    ToolTip = 'IC Chart of Accounts';
                    RunObject = page "IC Chart of Accounts";
                }
                action("IC Dimensions")
                {
                    ApplicationArea = All;
                    Caption = 'IC Dimensions';
                    ToolTip = 'IC Dimensions';
                    RunObject = page "IC Dimensions";
                }
                action("IC General Journals2")
                {
                    ApplicationArea = All;
                    Caption = 'IC General Journals';
                    ToolTip = 'IC General Journals.';
                    RunObject = page "General Journal Batches";
                    RunPageView = where("Template Type" = const(Intercompany),
                                        Recurring = const(false));
                }
                action(Vendors3)
                {
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    ToolTip = 'Vendors.';
                    RunObject = page "Vendor List";
                }
                action("Purchase Invoice List")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Invoices';
                    ToolTip = 'Purchase Invoices';
                    RunObject = page "Purchase Invoices";
                }
                action("Purchase Return Order List")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Return Orders';
                    ToolTip = 'Purchase Return Orders';
                    RunObject = page "Purchase Return Orders";
                }
                action(Customers3)
                {
                    ApplicationArea = All;
                    Caption = 'Customers';
                    ToolTip = 'Customers.';
                    RunObject = page "Customer List";
                }
                action("Sales Invoice List")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Invoices';
                    ToolTip = 'Sales Invoices';
                    RunObject = page "Sales Invoice List";
                }
                action("Sales Return Order List")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Return Orders';
                    ToolTip = 'Sales Return Orders';
                    RunObject = page "Sales Return Orders";
                }
                action("Handled IC Inbox Transactions")
                {
                    ApplicationArea = All;
                    Caption = 'Handled IC Inbox Transactions';
                    ToolTip = 'Handled IC Inbox Transactions';
                    RunObject = page "Handled IC Inbox Transactions";
                }
                action("Handled IC Outbox Transactions")
                {
                    ApplicationArea = All;
                    Caption = 'Handled IC Outbox Transactions';
                    ToolTip = 'Handled IC Outbox Transactions';
                    RunObject = page "Handled IC Outbox Transactions";
                }
            }
            group("NAS Job Queues")
            {
                Caption = 'NAS Job Queues';
                action("Control Lines NAS")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = R;
                    ApplicationArea = All;
                    Caption = 'Control Lines NAS';
                    ToolTip = 'Control Lines NAS';
                    RunObject = page "BET FN Control Lines Job Queue";
                }
                action("Job Queue Categories")
                {
                    ApplicationArea = All;
                    Caption = 'Job Queue Categories';
                    ToolTip = 'Job Queue Categories';
                    RunObject = page "Job Queue Category List";
                }
                action("Job Queue Entries")
                {
                    ApplicationArea = All;
                    Caption = 'Job Queue Entries';
                    ToolTip = 'Job Queue Entries';
                    RunObject = page "Job Queue Entries";
                }
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';
                action("Control Lines WWS")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = R;
                    ApplicationArea = All;
                    Caption = 'Control Lines WWS';
                    ToolTip = 'Control Lines WWS';
                    RunObject = page "BET FN Control Lines WWS";
                }
                action("Control Lines EDI")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = R;
                    ApplicationArea = All;
                    Caption = 'Control Lines EDI';
                    ToolTip = 'Control Lines EDI';
                    RunObject = page "BET FN Control Lines EDI";
                }
                action("Control Lines IC")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = R;
                    ApplicationArea = All;
                    Caption = 'Control Lines IC';
                    ToolTip = 'Control Lines IC';
                    RunObject = page "BET FN Control Lines IC";
                }
                action("Control Lines NAS2")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = R;
                    ApplicationArea = All;
                    Caption = 'Control Lines NAS';
                    ToolTip = 'Control Lines NAS.';
                    RunObject = page "BET FN Control Lines Job Queue";
                }
                action("Control Lines FICO")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = R;
                    ApplicationArea = All;
                    Caption = 'Control Lines FICO';
                    ToolTip = 'Control Lines FICO';
                    RunObject = page "BET FN Control Lines Fico";
                }
                action("Controll Line Company Setup2")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = R;
                    ApplicationArea = All;
                    Caption = 'Controll Line Company Setup';
                    ToolTip = 'Controll Line Company Setup.';
                    Image = SetupList;
                    RunObject = page "BET FN Control Line Co Setup";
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
                    ToolTip = 'User';
                    RunObject = page Users;
                }
                action("User Setup2")
                {
                    ApplicationArea = All;
                    Caption = 'User Setup';
                    ToolTip = 'User Setup.';
                    RunObject = page "User Setup";
                }
                action("User Settings")
                {
                    ApplicationArea = All;
                    Caption = 'User Settings';
                    ToolTip = 'User Settings';
                    RunObject = page "User Settings List";
                }
                action(Profiles)
                {
                    ApplicationArea = All;
                    Caption = 'Profiles';
                    ToolTip = 'Profiles';
                    RunObject = page "Profile List";
                }
                action("Permission Sets")
                {
                    ApplicationArea = All;
                    Caption = 'Permission Sets';
                    ToolTip = 'Permission Sets.';
                    RunObject = page "Permission Sets";
                }
            }
        }
    }
}

