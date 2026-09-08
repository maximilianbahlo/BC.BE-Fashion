/// <summary>
/// [rolecenter]
/// Modules: 
/// </summary>
page 5232618 "BET FN PDM Role Center"
{
    //                    Diagramme, Modelle, Zutaten, QS Belege anzeigen
    // 

    Caption = 'Role Center';
    PageType = RoleCenter;
    Extensible = true;

    layout
    {
        area(RoleCenter)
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
            part(BusinessPerformance; "Help And Chart Wrapper")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Tasks)
            {
                Caption = 'Tasks';
                action("Sales per Location and Period")
                {
                    ApplicationArea = All;
                    Caption = 'Sales per Location and Period';
                    Image = Sales;
                    RunObject = page "BET FN Sales Per Loc And Prd";
                    ToolTip = 'Sales per Location and Period';
                }
                action("Items b&y colours and sizes")
                {
                    ApplicationArea = All;
                    Caption = 'Inventory Matrix';
                    Image = ItemTrackingLines;
                    RunObject = page "BET FN Inventory Matrix";
                    ToolTip = 'Inventory Matrix';
                }
                action("Advanced Inventory Information")
                {
                    ApplicationArea = All;
                    Caption = 'Advanced Inventory Information';
                    Image = ItemTracing;
                    RunObject = page "BET FN Advanced Invt Info";
                    ToolTip = 'Advanced Inventory Information';
                }
                action("Item Availability Matrix")
                {
                    ApplicationArea = All;
                    Caption = 'Item Availability Matrix';
                    Image = ItemAvailability;
                    RunObject = page "BET FN Item Availability Mtx";
                    ToolTip = 'Item Availability Matrix';
                }
                action("Wholesale Availability")
                {
                    ApplicationArea = All;
                    Caption = 'Wholesale Availability';
                    Image = ItemAvailability;
                    RunObject = page "BET FN Whole Sale Availability";
                    ToolTip = 'Wholesale Availability';
                }
                action("Item Search")
                {
                    ApplicationArea = All;
                    Caption = 'Item Search';
                    Image = Item;
                    RunObject = page "BET FN Items Search";
                    ToolTip = 'Item Search';
                }
                action("Document Search")
                {
                    ApplicationArea = All;
                    Caption = 'Document Search';
                    Image = Find;
                    RunObject = page "BET FN Doc. Search Fashion";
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
                    RunObject = page "Purchases & Payables Setup";
                    ToolTip = 'Purchases & Payables Setup';
                }
                action("Fashion Setup")
                {
                    ApplicationArea = All;
                    Caption = 'BE-terna Fashion Setup';
                    Image = Setup;
                    RunObject = page "BET FN Fashion Setup";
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
                    RunObject = page Navigate;
                    ToolTip = 'Navigate';
                }
            }
        }
        area(Embedding)
        {
            action("Models List")
            {
                AccessByPermission = tabledata "BET FN PDM Setup" = r;
                ApplicationArea = All;
                Caption = 'Models';
                RunObject = page "BET FN Model List";
                ToolTip = 'Models';
            }
            action("Ingredient List")
            {
                AccessByPermission = tabledata "BET FN PDM Setup" = r;
                ApplicationArea = All;
                Caption = 'Ingredients';
                RunObject = page "BET FN Ingredient List";
                ToolTip = 'Ingredients';
            }
            action("Sales Quotes")
            {
                ApplicationArea = All;
                Caption = 'Sales Quotes';
                Image = Quote;
                RunObject = page "Sales Quotes";
                ToolTip = 'Sales Quotes';
            }
            action("Sales Orders")
            {
                ApplicationArea = All;
                Caption = 'Sales Orders';
                RunObject = page "Sales Order List";
                ToolTip = 'Sales Orders';
            }
            action(Customers)
            {
                ApplicationArea = All;
                Caption = 'Customers';
                RunObject = page "Customer List";
                ToolTip = 'Customers';
            }
            action(Balance)
            {
                ApplicationArea = All;
                Caption = 'Balance';
                Image = Balance;
                RunObject = page "Customer List";
                RunPageView = where("Balance (LCY)" = filter(<> 0));
                ToolTip = 'Balance';
            }
            action("Purchase Orders")
            {
                ApplicationArea = All;
                Caption = 'Purchase Orders';
                RunObject = page "Purchase Order List";
                ToolTip = 'Purchase Orders';
            }
            action("Purchase Invoices")
            {
                ApplicationArea = All;
                Caption = 'Purchase Invoices';
                RunObject = page "Purchase Invoices";
                ToolTip = 'Purchase Invoices';
            }
            action("Warehouse Receipts")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Receipts';
                RunObject = page "Warehouse Receipts";
                ToolTip = 'Warehouse Receipts';
            }
            action(Vendors)
            {
                ApplicationArea = All;
                Caption = 'Vendors';
                RunObject = page "Vendor List";
                ToolTip = 'Vendors';
            }
            action("QC Documents")
            {
                AccessByPermission = tabledata "BET FN Quality Check Setup" = r;
                ApplicationArea = All;
                Caption = 'QC Documents';
                RunObject = page "BET FN Quality Checksum";
                ToolTip = 'QC Documents';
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
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Models';
                    RunObject = page "BET FN Model List";
                    ToolTip = 'Models';
                }
                action(Items)
                {
                    ApplicationArea = All;
                    Caption = 'Items';
                    RunObject = page "Item List";
                    ToolTip = 'Items';
                }
                action(Ingredients)
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Ingredients';
                    RunObject = page "BET FN Ingredient List";
                    ToolTip = 'Ingredients';
                }
                action("EAN List")
                {
                    ApplicationArea = All;
                    Caption = 'EAN Codes';
                    RunObject = page "BET FN EAN List";
                    ToolTip = 'Open the list of EAN Codes.';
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
                action(Bundles)
                {
                    ApplicationArea = All;
                    Caption = 'Bundles';
                    RunObject = page "BET FN Bundle List";
                    ToolTip = 'Bundles';
                }
                action("Sales Bonus Item")
                {
                    AccessByPermission = tabledata "BET FN Sales Bonus" = r;
                    ApplicationArea = All;
                    Caption = 'Sales Bonus Item';
                    RunObject = page "BET FN Sales Bonus Item";
                    ToolTip = 'Sales Bonus Item';
                }
                action("Stockkeeping Unit List")
                {
                    ApplicationArea = All;
                    Caption = 'Stockkeeping Units';
                    RunObject = page "Stockkeeping Unit List";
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
                    RunObject = page "BET FN Division";
                    ToolTip = 'Divisions';
                }
                action("Main Waregroup")
                {
                    ApplicationArea = All;
                    Caption = 'Main Waregroups';
                    RunObject = page "BET FN Main Waregroup";
                    ToolTip = 'Main Waregroups';
                }
                action("Item Categories")
                {
                    ApplicationArea = All;
                    Caption = 'Item Categories';
                    RunObject = page "Item Categories";
                    ToolTip = 'Item Categories';
                }
                action("Brands List")
                {
                    ApplicationArea = All;
                    Caption = 'Brands';
                    RunObject = page "BET FN Brands List";
                    ToolTip = 'Brands';
                }
                action("Size Runs List")
                {
                    ApplicationArea = All;
                    Caption = 'Size Runs';
                    RunObject = page "BET FN Size Run List";
                    ToolTip = 'Size Runs';
                }
                action("Country Size Translation")
                {
                    ApplicationArea = All;
                    Caption = 'Country Size Translation';
                    RunObject = page "BET FN Country Size Tranln";
                    ToolTip = 'Country Size Translation';
                }
                action(Colours)
                {
                    ApplicationArea = All;
                    Caption = 'Colours';
                    RunObject = page "BET FN Colours";
                    ToolTip = 'Colours';
                }
                action("Price Class")
                {
                    AccessByPermission = tabledata "BET FN Price Classification" = r;
                    ApplicationArea = All;
                    Caption = 'Price Class';
                    RunObject = page "BET FN Price Classification";
                    ToolTip = 'Price Class';
                }
                action("Rounded Prices List")
                {
                    AccessByPermission = tabledata "BET FN Rounded Prices Header" = r;
                    ApplicationArea = All;
                    Caption = 'Rounded Prices List';
                    RunObject = page "BET FN Rounded Prices List";
                    ToolTip = 'Rounded Prices List';
                }
                action("Sales Bonus Codes")
                {
                    AccessByPermission = tabledata "BET FN Sales Bonus" = r;
                    ApplicationArea = All;
                    Caption = 'Sales Bonus Codes';
                    RunObject = page "BET FN Sales Bonus";
                    ToolTip = 'Sales Bonus Codes';
                }
                action("Label Types")
                {
                    ApplicationArea = All;
                    Caption = 'Label Types';
                    RunObject = page "BET FN Label Type";
                    ToolTip = 'Label Types';
                }
                action("Units of Measure")
                {
                    ApplicationArea = All;
                    Caption = 'Units of Measure';
                    RunObject = page "Units of Measure";
                    ToolTip = 'Units of Measure';
                }
                action("Fashion Dimensions")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimensions';
                    RunObject = page "BET FN Fashion Dimensions";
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
                    RunObject = page "BET FN Season";
                    ToolTip = 'Seasons';
                }
                action("Location List")
                {
                    ApplicationArea = All;
                    Caption = 'Location List';
                    RunObject = page "Location List";
                    ToolTip = 'Location List';
                }
                action("Standard Text Codes")
                {
                    ApplicationArea = All;
                    Caption = 'Standard Text Codes';
                    RunObject = page "Standard Text Codes";
                    ToolTip = 'Standard Text Codes';
                }
                action("Base Calendar")
                {
                    ApplicationArea = All;
                    Caption = 'Base Calendar';
                    RunObject = page "Base Calendar List";
                    ToolTip = 'Base Calendar';
                }
                action("External Documents Setup")
                {
                    ApplicationArea = All;
                    Caption = 'External Documents Setup';
                    RunObject = page "BET FN Fashion Documents Setup";
                    ToolTip = 'Definition of Source Tables and Document Types';
                }
            }
            group("PDM Product Development")
            {
                Caption = 'PDM Product Development';
                Image = ProductDesign;
                action(Collection)
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Collections';
                    RunObject = page "BET FN Collections List";
                    ToolTip = 'Collections';
                }
                action("Model List")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Models List';
                    RunObject = page "BET FN Model List";
                    ToolTip = 'Models List';
                }
                action("Calculations List")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Calculations List';
                    RunObject = page "BET FN Calculation List";
                    ToolTip = 'Calculations List';
                }
                action("Ingredients List")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Ingredients';
                    RunObject = page "BET FN Ingredient List";
                    ToolTip = 'Ingredients';
                }
                action("Product Delivery Planning")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Product Delivery Planning';
                    RunObject = page "Product Delivery Planning List";
                    ToolTip = 'Manage delivery planning for items, including delivery dates and rhythms for vendors';
                }
                action("Production BOM List (Base)")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Production BOM List (Base)';
                    RunObject = page "Production BOM List";
                    ToolTip = 'Production BOM List (Base)';
                }
                action("Routing List")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Routing List';
                    RunObject = page "Routing List";
                    ToolTip = 'Routing List';
                }
                action(Employees)
                {
                    ApplicationArea = All;
                    Caption = '', Locked = true;
                    RunObject = page "Salespersons/Purchasers";
                    ToolTip = 'Employees';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37157 Pending - Moved to Process Chain';
                    ObsoleteTag = '26.0';
                }

            }
            group("PDM Setup")
            {
                Caption = 'PDM Setup';
                Image = Setup;
                action("Washing Labels")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Washing Labels';
                    RunObject = page "BET FN Washing Labels";
                    ToolTip = 'Washing Labels';
                }
                action("Sample Types")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Sample Types';
                    RunObject = page "BET FN Sample Type";
                    ToolTip = 'Sample Types';
                }
                action("Model Procedure Tasks")
                {
                    ApplicationArea = All;
                    Caption = 'Model Procedure Tasks';
                    RunObject = page "BET FN Model Procedure Tasks";
                    ToolTip = 'Model Procedure Tasks';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37157 Removed to  Process Chain Tasks';
                    ObsoleteTag = '26.0';

                }
                action("Model Procedure Template")
                {
                    ApplicationArea = All;
                    Caption = 'Model Procedure Template';
                    RunObject = page "BET FN Model Procedure Tmplt";
                    ToolTip = 'Model Procedure Template';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37157 Removed to  Process Chain Templates';
                    ObsoleteTag = '26.0';
                }
                action("Admeasurement Scale Templates")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Admeasurement Scale Templates';
                    RunObject = page "BET FN Admeasurement Tmplt Lt";
                    ToolTip = 'Admeasurement Scale Templates';
                }
                action("Admeas. Column Template")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Admeas. Column Template';
                    RunObject = page "BET FN Admeasurement Col Tmplt";
                    ToolTip = 'Admeas. Column Template';
                }
                action("Property Groups")
                {
                    AccessByPermission = tabledata "BET FN Property Definition" = r;
                    ApplicationArea = All;
                    Caption = 'Property Groups';
                    RunObject = page "BET FN Property Groups";
                    ToolTip = 'Property Groups';
                }
                action(Properties)
                {
                    AccessByPermission = tabledata "BET FN Property Definition" = r;
                    ApplicationArea = All;
                    Caption = 'Properties';
                    RunObject = page "BET FN Property Definition";
                    ToolTip = 'Properties';
                }
                action("Property Template")
                {
                    AccessByPermission = tabledata "BET FN Property Definition" = r;
                    ApplicationArea = All;
                    Caption = 'Property Template';
                    RunObject = page "BET FN Property Template";
                    ToolTip = 'Property Template';
                }
                action("Material Class")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Material Class';
                    RunObject = page "BET FN Material Classification";
                    ToolTip = 'Material Class';
                }
                action("Ingredient Content")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Ingredient Content';
                    RunObject = page "BET FN Ingredient Content";
                    ToolTip = 'Ingredient Content';
                }
                action(Material)
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Materials';
                    RunObject = page "BET FN Material List";
                    ToolTip = 'Materials';
                }
                action("Accessory Classes")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Accessory Classes';
                    RunObject = page "BET FN Accessory Class";
                    ToolTip = 'Accessory Classes';
                }
                action(Accessories)
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Accessories';
                    RunObject = page "BET FN Accessory";
                    ToolTip = 'Accessories';
                }
                action("Property Text Classes")
                {
                    AccessByPermission = tabledata "BET FN Property Definition" = r;
                    ApplicationArea = All;
                    Caption = 'Property Text Classes';
                    RunObject = page "BET FN Property Text Class";
                    ToolTip = 'Property Text Classes';
                }
                action("Property Text")
                {
                    AccessByPermission = tabledata "BET FN Property Definition" = r;
                    ApplicationArea = All;
                    Caption = 'Property Text';
                    RunObject = page "BET FN Property Text Header";
                    ToolTip = 'Property Text';
                }
                action("Collection Themes")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#35451 Pending removal - Reason: deprecated (will be removed in [30.1])';
                    ObsoleteTag = '28.1';
                    Visible = false;
                    ApplicationArea = All;
                    Caption = 'Collection Themes';
                    RunObject = page "BET FN Collection Themes";
                    ToolTip = 'Collection Themes';
                }
                action(Program)
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Program';
                    RunObject = page "BET FN Program";
                    ToolTip = 'Program';
                }
                action("Target Groups")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Target Groups';
                    RunObject = page "BET FN Target Group";
                    ToolTip = 'Target Groups';
                }
                action("Price Level")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Price Level';
                    RunObject = page "BET FN Price Level";
                    ToolTip = 'Price Level';
                }
                action("Calculation Templates")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Calculation Templates';
                    RunObject = page "BET FN Calculation Templates";
                    ToolTip = 'Calculation Templates';
                }
                action("Label Type")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Label Type';
                    RunObject = page "BET FN Label Type";
                    ToolTip = 'Label Type';
                }
                action("Status Colours")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Status Colours';
                    RunObject = page "BET FN Status Colours";
                    ToolTip = 'Status Colours';
                }
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';
                action("Control Lines WWS")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    ApplicationArea = All;
                    Caption = 'Control Lines WWS';
                    RunObject = page "BET FN Control Lines WWS";
                    ToolTip = 'Control Lines WWS';
                }
                action("Control Lines EDI")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    ApplicationArea = All;
                    Caption = 'Control Lines EDI';
                    RunObject = page "BET FN Control Lines EDI";
                    ToolTip = 'Control Lines EDI';
                }
                action("Control Lines IC")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    ApplicationArea = All;
                    Caption = 'Control Lines IC';
                    RunObject = page "BET FN Control Lines IC";
                    ToolTip = 'Control Lines IC';
                }
                action("Control Lines NAS")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    ApplicationArea = All;
                    Caption = 'Control Lines NAS';
                    RunObject = page "BET FN Control Lines Job Queue";
                    ToolTip = 'Control Lines NAS';
                }
                action("Control Lines FICO")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    ApplicationArea = All;
                    Caption = 'Control Lines FICO';
                    RunObject = page "BET FN Control Lines Fico";
                    ToolTip = 'Control Lines FICO';
                }
                action("Controll Line Company Setup")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    ApplicationArea = All;
                    Caption = 'Controll Line Company Setup';
                    ToolTip = 'Controll Line Company Setup.';
                    Image = SetupList;
                    RunObject = page "BET FN Control Line Co Setup";
                }
            }
        }
    }
}

