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
                }
                systempart(Control5079209; Outlook)
                {
                }
                systempart(Control5079208; MyNotes)
                {
                }
            }
            group(Control5079207)
            {
                ShowCaption = false;
                part(Control5079205; "Generic Chart")
                {
                    AccessByPermission = TableData "Acc. Schedule Name" = R;
                }
                part(Control5079204; "My Customers")
                {
                }
                part(Control5079201; "My Vendors")
                {
                }
                part(Control5079200; "My Items")
                {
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
                    Caption = 'Sales per Location an Period';
                    Image = Sales;
                    RunObject = Page "Sales per Location an Period";
                }
                action("Items b&y colours and sizes")
                {
                    Caption = 'Items b&y colours and sizes';
                    Image = ItemTrackingLines;
                    RunObject = Page "Inventory Matrix";
                }
                action("Advanced Inventory Information")
                {
                    Caption = 'Advanced Inventory Information';
                    Image = ItemTracing;
                    RunObject = Page "Advanced InventoryInformation";
                }
                action("Item Availibilitymatrix")
                {
                    Caption = 'Item Availibilitymatrix';
                    Image = ItemAvailability;
                    RunObject = Page "Item Availability Matrix";
                }
                action("Wholesale Availibility")
                {
                    Caption = 'Wholesale Availibility';
                    Image = ItemAvailability;
                    RunObject = Page "Whole Sale Availability";
                }
                action("Purchase Order Statistic")
                {
                    Caption = 'Purchase Order Statistic';
                    Image = Statistics;
                    RunObject = Page "Purchase Order Statistic Filt.";
                }
                action("Item Search")
                {
                    Caption = 'Item Search';
                    Image = Item;
                    RunObject = Page "Item Search";
                }
                action("Document Search")
                {
                    Caption = 'Document Search';
                    Image = Find;
                    RunObject = Page "Document Search FN";
                }
            }
            group(Administration)
            {
                Caption = 'Administration';
                action("Purchases & Payables Setup")
                {
                    Caption = 'Purchases & Payables Setup';
                    Image = ReceivablesPayablesSetup;
                    RunObject = Page "Purchases & Payables Setup";
                }
                action("Fashion Setup")
                {
                    Caption = 'Fashion Setup';
                    Image = Setup;
                    RunObject = Page "Fashion Setup";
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
        }
        area(embedding)
        {
            action("Models List")
            {
                Caption = 'Models List';
                RunObject = Page "Model List";
            }
            action(Ingredients)
            {
                Caption = 'Ingredients';
                RunObject = Page "Ingredient List";
            }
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
            action("QS-Belege")
            {
                Caption = 'QS-Belege';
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
                    Caption = 'Models';
                    RunObject = Page "Model List";
                }
                action(Items)
                {
                    Caption = 'Items';
                    RunObject = Page "Item List";
                }
                action(Action5079266)
                {
                    Caption = 'Ingredients';
                    RunObject = Page "Ingredient List";
                }
                action("EAN List")
                {
                    Caption = 'EAN List';
                    RunObject = Page "EAN List";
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
                action("Fashion Dimensions")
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
                action("Standard Text Codes")
                {
                    Caption = 'Standard Text Codes';
                    RunObject = Page "Standard Text Codes";
                }
                action("Base Calendar")
                {
                    Caption = 'Base Calendar';
                    RunObject = Page "Base Calendar List";
                }
            }
            group("PDM Product Development")
            {
                Caption = 'PDM Product Development';
                Image = ProductDesign;
                action(Collection)
                {
                    Caption = 'Collection';
                    RunObject = Page "Collections List";
                }
                action(Action5079239)
                {
                    Caption = 'Models List';
                    RunObject = Page "Model List";
                }
                action("Calculations List")
                {
                    Caption = 'Calculations List';
                    RunObject = Page "Calculation List";
                }
                action(Action5079237)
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
            group("PDM Setup")
            {
                Caption = 'PDM Setup';
                Image = Setup;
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
                action("Control Lines NAS")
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
        }
    }
}

