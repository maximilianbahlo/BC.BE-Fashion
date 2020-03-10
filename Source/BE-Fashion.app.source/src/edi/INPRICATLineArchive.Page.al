page 5079466 "IN PRICAT Line Archive"
{
    // beterna BL 10.05.2017 : "No Process" eingefügt (#820)
    // beterna BL 30.07.2018 : Layout

    Caption = 'IN PRICAT Line Archive';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "IN PRICAT Line Archive";
    SourceTableView = SORTING("Date Archived", "Time Archived");
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Manual Archived"; "Manual Archived")
                {
                }
                field("Version No."; "Version No.")
                {
                }
                field("Archived By"; "Archived By")
                {
                }
                field("Date Archived"; "Date Archived")
                {
                }
                field("Time Archived"; "Time Archived")
                {
                }
                field("Error Text"; "Error Text")
                {
                }
                field("No Process"; "No Process")
                {
                }
                field("EAN created"; "EAN created")
                {
                }
                field("EAN Creation Date"; "EAN Creation Date")
                {
                }
                field("EAN Creation Time"; "EAN Creation Time")
                {
                }
                field("Vendor Item No. (internal)"; "Vendor Item No. (internal)")
                {
                }
                field("Vendor Item Description"; "Vendor Item Description")
                {
                }
                field(Colour; Colour)
                {
                }
                field("Colour Description"; "Colour Description")
                {
                }
                field("Size 1"; "Size 1")
                {
                }
                field("Size 2"; "Size 2")
                {
                }
                field(EAN; EAN)
                {
                }
                field("Brand/Division"; "Brand/Division")
                {
                }
                field(Season; Season)
                {
                }
                field("EAN (internal)"; "EAN (internal)")
                {
                }
                field("Item No. (internal)"; "Item No. (internal)")
                {
                }
                field("Variant Code (internal)"; "Variant Code (internal)")
                {
                }
                field("Catalog Price Purchase (int.)"; "Catalog Price Purchase (int.)")
                {
                }
                field("Suggested Retail Price (int.)"; "Suggested Retail Price (int.)")
                {
                }
                field("Label Price (LCY) (internal)"; "Label Price (LCY) (internal)")
                {
                }
                field("New Vendor Item No."; "New Vendor Item No.")
                {
                }
                field("EAN existing"; "EAN existing")
                {
                }
                field("New internal EAN-Code"; "New internal EAN-Code")
                {
                    Visible = false;
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Record Key"; "Record Key")
                {
                }
                field("Catalog Document No."; "Catalog Document No.")
                {
                    Visible = false;
                }
                field("Message Function Code"; "Message Function Code")
                {
                    Visible = false;
                }
                field("Document Date"; "Document Date")
                {
                    Visible = false;
                }
                field("GLN Vendor"; "GLN Vendor")
                {
                }
                field("Additional Partner ID Vendor"; "Additional Partner ID Vendor")
                {
                    Visible = false;
                }
                field("GLN Customer"; "GLN Customer")
                {
                }
                field("Additional Partner ID Customer"; "Additional Partner ID Customer")
                {
                    Visible = false;
                }
                field("Product Group Type Code"; "Product Group Type Code")
                {
                    Visible = false;
                }
                field("Product Group Code"; "Product Group Code")
                {
                    Visible = false;
                }
                field("Product Group Text"; "Product Group Text")
                {
                    Visible = false;
                }
                field("Position No."; "Position No.")
                {
                    Visible = false;
                }
                field("Action Request Code"; "Action Request Code")
                {
                    Visible = false;
                }
                field("Availability Advice Code"; "Availability Advice Code")
                {
                    Visible = false;
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                }
                field("Customer Item No."; "Customer Item No.")
                {
                    Visible = false;
                }
                field("Form-/Model Code"; "Form-/Model Code")
                {
                    Visible = false;
                }
                field("Tariff No."; "Tariff No.")
                {
                    Visible = false;
                }
                field("Serial No."; "Serial No.")
                {
                    Visible = false;
                }
                field("Origin Country Code"; "Origin Country Code")
                {
                    Visible = false;
                }
                field("Starting Date Availability"; "Starting Date Availability")
                {
                    Visible = false;
                }
                field("Finish Date Availability"; "Finish Date Availability")
                {
                    Visible = false;
                }
                field("Catalog Price Purchase"; "Catalog Price Purchase")
                {
                }
                field("Currency Code (Purch.)"; "Currency Code (Purch.)")
                {
                }
                field("Suggested Retail Price"; "Suggested Retail Price")
                {
                }
                field("Currency Code (Sales)"; "Currency Code (Sales)")
                {
                }
                field("Label Price (LCY)"; "Label Price (LCY)")
                {
                    Visible = false;
                }
                field("Currency Code (Label)"; "Currency Code (Label)")
                {
                    Visible = false;
                }
                field("Minimum Order Quantity"; "Minimum Order Quantity")
                {
                    Visible = false;
                }
                field("Maximum Order Quantity"; "Maximum Order Quantity")
                {
                    Visible = false;
                }
                field("Measuring Unit of Order Qty."; "Measuring Unit of Order Qty.")
                {
                    Visible = false;
                }
                field("No. of Consumer Units"; "No. of Consumer Units")
                {
                    Visible = false;
                }
                field("Packing Type"; "Packing Type")
                {
                    Visible = false;
                }
                field("EAN of Substitutes"; "EAN of Substitutes")
                {
                    Visible = false;
                }
                field("Form-/Model Description"; "Form-/Model Description")
                {
                    Visible = false;
                }
                field("Product Group Code Vendor"; "Product Group Code Vendor")
                {
                }
                field("Product Group Code Customer"; "Product Group Code Customer")
                {
                    Visible = false;
                }
                field("Product Group Code DTB"; "Product Group Code DTB")
                {
                }
                field("Purchasing Dept. Code"; "Purchasing Dept. Code")
                {
                    Visible = false;
                }
                field("PLU Text"; "PLU Text")
                {
                    Visible = false;
                }
                field("First Possible Order Date"; "First Possible Order Date")
                {
                    Visible = false;
                }
                field("Last Possible Order Date"; "Last Possible Order Date")
                {
                    Visible = false;
                }
                field("Earliest Delivery Date"; "Earliest Delivery Date")
                {
                    Visible = false;
                }
                field("Latest Delivery Date"; "Latest Delivery Date")
                {
                    Visible = false;
                }
                field("Sales Campaign Code"; "Sales Campaign Code")
                {
                    Visible = false;
                }
                field("Sales Campaign Price"; "Sales Campaign Price")
                {
                    Visible = false;
                }
                field("First Validity Date (Cmp. Pr.)"; "First Validity Date (Cmp. Pr.)")
                {
                    Visible = false;
                }
                field("Last Validity Date (Cmp. Pr.)"; "Last Validity Date (Cmp. Pr.)")
                {
                    Visible = false;
                }
                field("Collection Code"; "Collection Code")
                {
                    Visible = false;
                }
                field(Gender; Gender)
                {
                    Visible = false;
                }
                field("Special Item"; "Special Item")
                {
                    Visible = false;
                }
                field("Area Item"; "Area Item")
                {
                    Visible = false;
                }
                field(NOS; NOS)
                {
                    Visible = false;
                }
                field(Consignment; Consignment)
                {
                    Visible = false;
                }
                field("Private Brand"; "Private Brand")
                {
                    Visible = false;
                }
                field(Present; Present)
                {
                    Visible = false;
                }
                field(Length; Length)
                {
                    Visible = false;
                }
                field(Width; Width)
                {
                    Visible = false;
                }
                field(Height; Height)
                {
                    Visible = false;
                }
                field("Measuring Unit of Dimensions"; "Measuring Unit of Dimensions")
                {
                    Visible = false;
                }
                field("Gross Weight"; "Gross Weight")
                {
                    Visible = false;
                }
                field("Net Weight"; "Net Weight")
                {
                    Visible = false;
                }
                field("Measuring Unit of Weights"; "Measuring Unit of Weights")
                {
                    Visible = false;
                }
                field("Handling Instruction Code"; "Handling Instruction Code")
                {
                    Visible = false;
                }
                field("Handling Instruction Descr."; "Handling Instruction Descr.")
                {
                    Visible = false;
                }
                field("Image No."; "Image No.")
                {
                    Visible = false;
                }
                field(Material; Material)
                {
                    Visible = false;
                }
                field("Function"; "Function")
                {
                    Visible = false;
                }
                field("Care Instruction Code"; "Care Instruction Code")
                {
                    Visible = false;
                }
                field(Design; Design)
                {
                    Visible = false;
                }
                field("Product Group Code BTE"; "Product Group Code BTE")
                {
                }
                field("GLN Manufacturer"; "GLN Manufacturer")
                {
                    Visible = false;
                }
                field("Manufacturer Item No."; "Manufacturer Item No.")
                {
                    Visible = false;
                }
                field("Manufacturer Colour"; "Manufacturer Colour")
                {
                    Visible = false;
                }
                field("Manufacturer Size"; "Manufacturer Size")
                {
                    Visible = false;
                }
                field("Manufacturer Purch. Price"; "Manufacturer Purch. Price")
                {
                    Visible = false;
                }
                field("Base Price Group"; "Base Price Group")
                {
                    Visible = false;
                }
                field("Base Price Group, Descr."; "Base Price Group, Descr.")
                {
                    Visible = false;
                }
                field("Rounding rule"; "Rounding rule")
                {
                    Visible = false;
                }
                field("Area"; Area)
                {
                    Visible = false;
                }
                field(Responsibility; Responsibility)
                {
                    Visible = false;
                }
                field(VAT; VAT)
                {
                    Visible = false;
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
            action(EANs)
            {
                Caption = 'EANs';
                Image = ListPage;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "EAN List";
                RunPageLink = "Item No." = FIELD("Item No. (internal)"),
                              "Variant Code" = FIELD("Variant Code (internal)");
            }
            action(Item)
            {
                Caption = 'Item';
                Image = Item;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Item Card";
                RunPageLink = "No." = FIELD("Item No. (internal)");
            }
        }
    }

    trigger OnOpenPage()
    var
        Found_L: Boolean;
    begin
        Found_L := FindFirst();
    end;
}

