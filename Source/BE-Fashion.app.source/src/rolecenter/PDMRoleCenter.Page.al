/// <summary>
/// [rolecenter]
/// Modules: 
/// </summary>
page 5232618 "PDM Role Center"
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
            group(Control5079212)
            {
                ShowCaption = false;
                part(Control5079210; "PDM Activities")
                {
                    ApplicationArea = All;
                }
                systempart(Control5079209; Outlook)
                {
                    ApplicationArea = All;
                }
                systempart(Control5079208; MyNotes)
                {
                    ApplicationArea = All;
                }
            }
            group(Control5079207)
            {
                ShowCaption = false;
                part(Control5079205; "Generic Chart")
                {
                    ApplicationArea = All;
                    AccessByPermission = TableData "Acc. Schedule Name" = R;
                }
                part(Control5079204; "My Customers")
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
                action("Sales per Location an Period")
                {
                    ApplicationArea = All;
                    Caption = 'Sales per Location an Period';
                    Tooltip = 'Sales per Location an Period';
                    Image = Sales;
                    RunObject = Page "Sales per Location an Period";
                }
                action("Items b&y colours and sizes")
                {
                    ApplicationArea = All;
                    Caption = 'Items b&y colours and sizes';
                    Tooltip = 'Items b&y colours and sizes';
                    Image = ItemTrackingLines;
                    RunObject = Page "Inventory Matrix";
                }
                action("Advanced Inventory Information")
                {
                    ApplicationArea = All;
                    Caption = 'Advanced Inventory Information';
                    Tooltip = 'Advanced Inventory Information';
                    Image = ItemTracing;
                    RunObject = Page "Advanced InventoryInformation";
                }
                action("Item Availibilitymatrix")
                {
                    ApplicationArea = All;
                    Caption = 'Item Availibilitymatrix';
                    Tooltip = 'Item Availibilitymatrix';
                    Image = ItemAvailability;
                    RunObject = Page "Item Availability Matrix";
                }
                action("Wholesale Availibility")
                {
                    ApplicationArea = All;
                    Caption = 'Wholesale Availibility';
                    Tooltip = 'Wholesale Availibility';
                    Image = ItemAvailability;
                    RunObject = Page "Whole Sale Availability";
                }
                action("Purchase Order Statistic")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Order Statistic';
                    Tooltip = 'Purchase Order Statistic';
                    Image = Statistics;
                    RunObject = Page "Purchase Order Statistic Filt.";
                }
                action("Item Search")
                {
                    ApplicationArea = All;
                    Caption = 'Item Search';
                    Tooltip = 'Item Search';
                    Image = Item;
                    RunObject = Page "Item Search";
                }
                action("Document Search")
                {
                    ApplicationArea = All;
                    Caption = 'Document Search';
                    Tooltip = 'Document Search';
                    Image = Find;
                    RunObject = Page "Document Search FN";
                }
            }
            group(Administration)
            {
                Caption = 'Administration';
                action("Purchases & Payables Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Purchases & Payables Setup';
                    Tooltip = 'Purchases & Payables Setup';
                    Image = ReceivablesPayablesSetup;
                    RunObject = Page "Purchases & Payables Setup";
                }
                action("Fashion Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Setup';
                    Tooltip = 'Fashion Setup';
                    Image = Setup;
                    RunObject = Page "Fashion Setup";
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
        }
        area(embedding)
        {
            action("Models List")
            {
                ApplicationArea = All;
                Caption = 'Models List';
                Tooltip = 'Models List';
                RunObject = Page "Model List";
            }
            action(Ingredients)
            {
                ApplicationArea = All;
                Caption = 'Ingredients';
                Tooltip = 'Ingredients';
                RunObject = Page "Ingredient List";
            }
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
            action("QS-Belege")
            {
                ApplicationArea = All;
                Caption = 'QS-Belege';
                Tooltip = 'QS-Belege';
                RunObject = Page "Quality Checks";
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
                    ApplicationArea = All;
                    Caption = 'Models';
                    Tooltip = 'Models';
                    RunObject = Page "Model List";
                }
                action(Items)
                {
                    ApplicationArea = All;
                    Caption = 'Items';
                    Tooltip = 'Items';
                    RunObject = Page "Item List";
                }
                action(Action5079266)
                {
                    ApplicationArea = All;
                    Caption = 'Ingredients';
                    Tooltip = 'Ingredients';
                    RunObject = Page "Ingredient List";
                }
                action("EAN List")
                {
                    ApplicationArea = All;
                    Caption = 'EAN List';
                    Tooltip = 'EAN List';
                    RunObject = Page "EAN List";
                }
                action(Bundles)
                {
                    ApplicationArea = All;
                    Caption = 'Bundles';
                    Tooltip = 'Bundles';
                    RunObject = Page "Bundle List";
                }
                action("Sales Bonus Item")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Bonus Item';
                    Tooltip = 'Sales Bonus Item';
                    RunObject = Page "Sales Bonus Item";
                }
                action("Stockkeeping Unit List")
                {
                    ApplicationArea = All;
                    Caption = 'Stockkeeping Unit List';
                    Tooltip = 'Stockkeeping Unit List';
                    RunObject = Page "Stockkeeping Unit List";
                }
            }
            group("Master Datas Goods")
            {
                Caption = 'Master Datas Goods';
                Image = SNInfo;
                action(Division)
                {
                    ApplicationArea = All;
                    Caption = 'Division';
                    Tooltip = 'Division';
                    RunObject = Page Division;
                }
                action("Main Waregroup")
                {
                    ApplicationArea = All;
                    Caption = 'Main Waregroup';
                    Tooltip = 'Main Waregroup';
                    RunObject = Page "Main Waregroup";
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
                    Caption = 'Brands List';
                    Tooltip = 'Brands List';
                    RunObject = Page "Brands List";
                }
                action("Size Runs List")
                {
                    ApplicationArea = All;
                    Caption = 'Size Runs List';
                    Tooltip = 'Size Runs List';
                    RunObject = Page "Size Run List";
                }
                action("Country Size Translation")
                {
                    ApplicationArea = All;
                    Caption = 'Country Size Translation';
                    Tooltip = 'Country Size Translation';
                    RunObject = Page "Country Size Translation";
                }
                action(Colours)
                {
                    ApplicationArea = All;
                    Caption = 'Colours';
                    Tooltip = 'Colours';
                    RunObject = Page Colours;
                }
                action("Price Class")
                {
                    ApplicationArea = All;
                    Caption = 'Price Class';
                    Tooltip = 'Price Class';
                    RunObject = Page "Price Class";
                }
                action("Rounded Prices List")
                {
                    ApplicationArea = All;
                    Caption = 'Rounded Prices List';
                    Tooltip = 'Rounded Prices List';
                    RunObject = Page "Rounded Prices List";
                }
                action("Sales Bonus Codes")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Bonus Codes';
                    Tooltip = 'Sales Bonus Codes';
                    RunObject = Page "Sales Bonus";
                }
                action("Label Types")
                {
                    ApplicationArea = All;
                    Caption = 'Label Types';
                    Tooltip = 'Label Types';
                    RunObject = Page "Label Type";
                }
                action("Units of Measure")
                {
                    ApplicationArea = All;
                    Caption = 'Units of Measure';
                    Tooltip = 'Units of Measure';
                    RunObject = Page "Units of Measure";
                }
                action("Fashion Dimensions")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimensions';
                    Tooltip = 'Fashion Dimensions';
                    RunObject = Page "Fashion Dimensions";
                }
            }
            group("Master Datas Other")
            {
                Caption = 'Master Datas Other';
                Image = SNInfo;
                action(Seasons)
                {
                    ApplicationArea = All;
                    Caption = 'Seasons';
                    Tooltip = 'Seasons';
                    RunObject = Page Season;
                }
                action("Location List")
                {
                    ApplicationArea = All;
                    Caption = 'Location List';
                    Tooltip = 'Location List';
                    RunObject = Page "Location List";
                }
                action("Standard Text Codes")
                {
                    ApplicationArea = All;
                    Caption = 'Standard Text Codes';
                    Tooltip = 'Standard Text Codes';
                    RunObject = Page "Standard Text Codes";
                }
                action("Base Calendar")
                {
                    ApplicationArea = All;
                    Caption = 'Base Calendar';
                    Tooltip = 'Base Calendar';
                    RunObject = Page "Base Calendar List";
                }
            }
            group("PDM Product Development")
            {
                Caption = 'PDM Product Development';
                Image = ProductDesign;
                action(Collection)
                {
                    ApplicationArea = All;
                    Caption = 'Collection';
                    Tooltip = 'Collection';
                    RunObject = Page "Collections List";
                }
                action(Action5079239)
                {
                    ApplicationArea = All;
                    Caption = 'Models List';
                    Tooltip = 'Models List';
                    RunObject = Page "Model List";
                }
                action("Calculations List")
                {
                    ApplicationArea = All;
                    Caption = 'Calculations List';
                    Tooltip = 'Calculations List';
                    RunObject = Page "Calculation List";
                }
                action(Action5079237)
                {
                    ApplicationArea = All;
                    Caption = 'Ingredients';
                    Tooltip = 'Ingredients';
                    RunObject = Page "Ingredient List";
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
                    Caption = 'Routing List';
                    Tooltip = 'Routing List';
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
            group("PDM Setup")
            {
                Caption = 'PDM Setup';
                Image = Setup;
                action("Washing Labels")
                {
                    ApplicationArea = All;
                    Caption = 'Washing Labels';
                    Tooltip = 'Washing Labels';
                    RunObject = Page "Washing Labels";
                }
                action("Sample Types")
                {
                    ApplicationArea = All;
                    Caption = 'Sample Types';
                    Tooltip = 'Sample Types';
                    RunObject = Page "Sample Type";
                }
                action("Model Procedur Taks")
                {
                    ApplicationArea = All;
                    Caption = 'Model Procedur Taks';
                    Tooltip = 'Model Procedur Taks';
                    RunObject = Page "Model Procedure Tasks";
                }
                action("Model Procedur Template")
                {
                    ApplicationArea = All;
                    Caption = 'Model Procedur Template';
                    Tooltip = 'Model Procedur Template';
                    RunObject = Page "Model Procedure Template";
                }
                action("Admeasurement Scale Templates")
                {
                    ApplicationArea = All;
                    Caption = 'Admeasurement Scale Templates';
                    Tooltip = 'Admeasurement Scale Templates';
                    RunObject = Page "Admeasurement Template List";
                }
                action("Admeas. Column Template")
                {
                    ApplicationArea = All;
                    Caption = 'Admeas. Column Template';
                    Tooltip = 'Admeas. Column Template';
                    RunObject = Page "Admeas. Column Template";
                }
                action("Property Groups")
                {
                    ApplicationArea = All;
                    Caption = 'Property Groups';
                    Tooltip = 'Property Groups';
                    RunObject = Page "Property Groups";
                }
                action(Properties)
                {
                    ApplicationArea = All;
                    Caption = 'Properties';
                    Tooltip = 'Properties';
                    RunObject = Page "Property Definitions";
                }
                action("Property Template")
                {
                    ApplicationArea = All;
                    Caption = 'Property Template';
                    Tooltip = 'Property Template';
                    RunObject = Page "Property Template";
                }
                action("Material Class")
                {
                    ApplicationArea = All;
                    Caption = 'Material Class';
                    Tooltip = 'Material Class';
                    RunObject = Page "Material Class";
                }
                action("Ingredient Content")
                {
                    ApplicationArea = All;
                    Caption = 'Ingredient Content';
                    Tooltip = 'Ingredient Content';
                    RunObject = Page "Ingredient Content";
                }
                action(Material)
                {
                    ApplicationArea = All;
                    Caption = 'Material';
                    Tooltip = 'Material';
                    RunObject = Page "Material List";
                }
                action("Accessory Classes")
                {
                    ApplicationArea = All;
                    Caption = 'Accessory Classes';
                    Tooltip = 'Accessory Classes';
                    RunObject = Page "Accessory Classes";
                }
                action(Accessories)
                {
                    ApplicationArea = All;
                    Caption = 'Accessories';
                    Tooltip = 'Accessories';
                    RunObject = Page Accessories;
                }
                action("Property Text Classes")
                {
                    ApplicationArea = All;
                    Caption = 'Property Text Classes';
                    Tooltip = 'Property Text Classes';
                    RunObject = Page "Property Text Class";
                }
                action("Property Text")
                {
                    ApplicationArea = All;
                    Caption = 'Property Text';
                    Tooltip = 'Property Text';
                    RunObject = Page "Property Text Header";
                }
                action("Collection Themes")
                {
                    ApplicationArea = All;
                    Caption = 'Collection Themes';
                    Tooltip = 'Collection Themes';
                    RunObject = Page "Collection Themes";
                }
                action("Program")
                {
                    ApplicationArea = All;
                    Caption = 'Program';
                    Tooltip = 'Program';
                    RunObject = Page Program;
                }
                action("Target Groups")
                {
                    ApplicationArea = All;
                    Caption = 'Target Groups';
                    Tooltip = 'Target Groups';
                    RunObject = Page "Target Group";
                }
                action("Price Level")
                {
                    ApplicationArea = All;
                    Caption = 'Price Level';
                    Tooltip = 'Price Level';
                    RunObject = Page "Price Level";
                }
                action("Calculation Templates")
                {
                    ApplicationArea = All;
                    Caption = 'Calculation Templates';
                    Tooltip = 'Calculation Templates';
                    RunObject = Page "Calculation Templates";
                }
                action("Label Type")
                {
                    ApplicationArea = All;
                    Caption = 'Label Type';
                    Tooltip = 'Label Type';
                    RunObject = Page "Label Type";
                }
                action("Status Colours")
                {
                    ApplicationArea = All;
                    Caption = 'Status Colours';
                    Tooltip = 'Status Colours';
                    RunObject = Page "Status Colours";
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
                    RunObject = Page "Control Lines WWS";
                }
                action("Control Lines EDI")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines EDI';
                    Tooltip = 'Control Lines EDI';
                    RunObject = Page "Control Lines EDI";
                }
                action("Control Lines IC")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines IC';
                    Tooltip = 'Control Lines IC';
                    RunObject = Page "Control Lines IC";
                }
                action("Control Lines NAS")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines NAS';
                    Tooltip = 'Control Lines NAS';
                    RunObject = Page "Control Lines Job Queue";
                }
                action("Control Lines FICO")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines FICO';
                    Tooltip = 'Control Lines FICO';
                    RunObject = Page "Control Lines FICO";
                }
                action("<Page Control Line Company Setup>")
                {
                    ApplicationArea = All;
                    Caption = 'Controll Line Company Setup';
                    Tooltip = 'Controll Line Company Setup';
                    Image = SetupList;
                    RunObject = Page "Control Line Company Setup";
                }
            }
        }
    }
}

