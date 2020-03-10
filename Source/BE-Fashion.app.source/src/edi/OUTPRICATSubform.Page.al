page 5079454 "OUT PRICAT Subform"
{
    // BEDAV BL 11.03.2016 Layout

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "OUT PRICAT Line";
    SourceTableView = SORTING("Document No.", "Line No.");

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Record Key"; "Record Key")
                {
                }
                field("Catalog Document No."; "Catalog Document No.")
                {
                }
                field("Message Function Code"; "Message Function Code")
                {
                }
                field("Document Date"; "Document Date")
                {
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
                }
                field("Position No."; "Position No.")
                {
                }
                field("Action Request Code"; "Action Request Code")
                {
                }
                field("Availability Advice Code"; "Availability Advice Code")
                {
                    Visible = false;
                }
                field(EAN; EAN)
                {
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                }
                field("Customer Item No."; "Customer Item No.")
                {
                }
                field("Size 1"; "Size 1")
                {
                }
                field("Size 2"; "Size 2")
                {
                }
                field("Colour Description"; "Colour Description")
                {
                }
                field("Form-/Model Code"; "Form-/Model Code")
                {
                    Visible = false;
                }
                field("Tariff No."; "Tariff No.")
                {
                }
                field("Serial No."; "Serial No.")
                {
                    Visible = false;
                }
                field("Vendor Item Description"; "Vendor Item Description")
                {
                }
                field("Origin Country Code"; "Origin Country Code")
                {
                }
                field("Starting Date Availability"; "Starting Date Availability")
                {
                }
                field("Finish Date Availability"; "Finish Date Availability")
                {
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
                }
                field("Minimum Order Quantity"; "Minimum Order Quantity")
                {
                }
                field("Maximum Order Quantity"; "Maximum Order Quantity")
                {
                    Visible = false;
                }
                field("Measuring Unit of Order Qty."; "Measuring Unit of Order Qty.")
                {
                }
                field("No. of Consumer Units"; "No. of Consumer Units")
                {
                }
                field("Packing Type"; "Packing Type")
                {
                    Visible = false;
                }
                field("EAN of Substitutes"; "EAN of Substitutes")
                {
                    Visible = false;
                }
                field(Colour; Colour)
                {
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
                }
                field("Product Group Code DTB"; "Product Group Code DTB")
                {
                    Visible = false;
                }
                field("Purchasing Dept. Code"; "Purchasing Dept. Code")
                {
                }
                field("PLU Text"; "PLU Text")
                {
                    Visible = false;
                }
                field("First Possible Order Date"; "First Possible Order Date")
                {
                }
                field("Last Possible Order Date"; "Last Possible Order Date")
                {
                }
                field("Earliest Delivery Date"; "Earliest Delivery Date")
                {
                }
                field("Latest Delivery Date"; "Latest Delivery Date")
                {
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
                field(Season; Season)
                {
                }
                field("Collection Code"; "Collection Code")
                {
                }
                field("Brand/Division"; "Brand/Division")
                {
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
                }
                field(NOS; NOS)
                {
                }
                field(Consignment; Consignment)
                {
                }
                field("Private Brand"; "Private Brand")
                {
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
                }
                field("Net Weight"; "Net Weight")
                {
                }
                field("Measuring Unit of Weights"; "Measuring Unit of Weights")
                {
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
                    Visible = false;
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
                }
                field(Responsibility; Responsibility)
                {
                    Visible = false;
                }
                field(VAT; VAT)
                {
                    Visible = false;
                }
                field("Product Group Fedas"; "Product Group Fedas")
                {
                    Visible = false;
                }
                field("Image No. 2"; "Image No. 2")
                {
                    Visible = false;
                }
                field("Image No. 3"; "Image No. 3")
                {
                    Visible = false;
                }
                field("Image No. 4"; "Image No. 4")
                {
                    Visible = false;
                }
                field("Season Code BTE"; "Season Code BTE")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}

