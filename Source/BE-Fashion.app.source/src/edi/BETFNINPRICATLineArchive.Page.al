/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079466 "BET FN IN PRICAT Line Archive"
{
    // beterna BL 10.05.2017 : "No Process" eingefügt (#820)
    // beterna BL 30.07.2018 : Layout

    Caption = 'IN PRICAT Line Archive';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN PRICAT Line Archive";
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document was manually archived.';
                }
                field("Version No."; "Version No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Version No.';
                }
                field("Archived By"; "Archived By")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that has archived the document.';
                }
                field("Date Archived"; "Date Archived")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Archive Date.';
                }
                field("Time Archived"; "Time Archived")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Archive Time.';
                }
                field("Error Text"; "Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("No Process"; "No Process")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if line should not be processed.';
                }
                field("EAN created"; "EAN created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if EAN is created.';
                }
                field("EAN Creation Date"; "EAN Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN Creation Date.';
                }
                field("EAN Creation Time"; "EAN Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN Creation Time.';
                }
                field("Vendor Item No. (internal)"; "Vendor Item No. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No. (internal).';
                }
                field("Vendor Item Description"; "Vendor Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item Description.';
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Size 1"; "Size 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 1.';
                }
                field("Size 2"; "Size 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 2.';
                }
                field(EAN; EAN)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN.';
                }
                field("Brand/Division"; "Brand/Division")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand/Division.';
                }
                field(Season; Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field("EAN (internal)"; "EAN (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN (internal).';
                }
                field("Item No. (internal)"; "Item No. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. (internal).';
                }
                field("Variant Code (internal)"; "Variant Code (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code (internal).';
                }
                field("Catalog Price Purchase (int.)"; "Catalog Price Purchase (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Catalog Price Purchase (internal).';
                }
                field("Suggested Retail Price (int.)"; "Suggested Retail Price (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Suggested Retail Price (internal).';
                }
                field("Label Price (LCY) (internal)"; "Label Price (LCY) (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Label Price (LCY) (internal).';
                }
                field("New Vendor Item No."; "New Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New Vendor Item No.';
                }
                field("EAN existing"; "EAN existing")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the EAN exists already.';
                }
                field("New internal EAN-Code"; "New internal EAN-Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New internal EAN-Code.';
                    Visible = false;
                }
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Record Key"; "Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("Catalog Document No."; "Catalog Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Catalog Document No.';
                    Visible = false;
                }
                field("Message Function Code"; "Message Function Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Function Code.';
                    Visible = false;
                }
                field("Document Date"; "Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date.';
                    Visible = false;
                }
                field("GLN Vendor"; "GLN Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the vendor.';
                }
                field("Additional Partner ID Vendor"; "Additional Partner ID Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Additional Partner ID Vendor.';
                    Visible = false;
                }
                field("GLN Customer"; "GLN Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the customer.';
                }
                field("Additional Partner ID Customer"; "Additional Partner ID Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Additional Partner ID Customer.';
                    Visible = false;
                }
                field("Product Group Type Code"; "Product Group Type Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Product Group Type Code.';
                    Visible = false;
                }
                field("Product Group Code"; "Product Group Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Product Group Code.';
                    Visible = false;
                }
                field("Product Group Text"; "Product Group Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Product Group Text.';
                    Visible = false;
                }
                field("Position No."; "Position No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Position No.';
                    Visible = false;
                }
                field("Action Request Code"; "Action Request Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Action Request Code.';
                    Visible = false;
                }
                field("Availability Advice Code"; "Availability Advice Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Availability Advice Code.';
                    Visible = false;
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                }
                field("Customer Item No."; "Customer Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Item No.';
                    Visible = false;
                }
                field("Form-/Model Code"; "Form-/Model Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Form-/Model Code.';
                    Visible = false;
                }
                field("Tariff No."; "Tariff No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tariff No.';
                    Visible = false;
                }
                field("Serial No."; "Serial No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Serial No.';
                    Visible = false;
                }
                field("Origin Country Code"; "Origin Country Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Origin Country Code.';
                    Visible = false;
                }
                field("Starting Date Availability"; "Starting Date Availability")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Date Availability.';
                    Visible = false;
                }
                field("Finish Date Availability"; "Finish Date Availability")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Finish Date Availability.';
                    Visible = false;
                }
                field("Catalog Price Purchase"; "Catalog Price Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Catalog Price Purchase.';
                }
                field("Currency Code (Purch.)"; "Currency Code (Purch.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code (Purch.).';
                }
                field("Suggested Retail Price"; "Suggested Retail Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Suggested Retail Price.';
                }
                field("Currency Code (Sales)"; "Currency Code (Sales)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code (Sales).';
                }
                field("Label Price (LCY)"; "Label Price (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Label Price (LCY).';
                    Visible = false;
                }
                field("Currency Code (Label)"; "Currency Code (Label)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code (Label).';
                    Visible = false;
                }
                field("Minimum Order Quantity"; "Minimum Order Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Minimum Order Quantity.';
                    Visible = false;
                }
                field("Maximum Order Quantity"; "Maximum Order Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Maximum Order Quantity.';
                    Visible = false;
                }
                field("Measuring Unit of Order Qty."; "Measuring Unit of Order Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Measuring Unit of Order Qty.';
                    Visible = false;
                }
                field("No. of Consumer Units"; "No. of Consumer Units")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Consumer Units.';
                    Visible = false;
                }
                field("Packing Type"; "Packing Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Packing Type.';
                    Visible = false;
                }
                field("EAN of Substitutes"; "EAN of Substitutes")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN of Substitutes.';
                    Visible = false;
                }
                field("Form-/Model Description"; "Form-/Model Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Form-/Model Description.';
                    Visible = false;
                }
                field("Product Group Code Vendor"; "Product Group Code Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Product Group Code Vendor.';
                }
                field("Product Group Code Customer"; "Product Group Code Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Product Group Code Customer.';
                    Visible = false;
                }
                field("Product Group Code DTB"; "Product Group Code DTB")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Product Group Code DTB.';
                }
                field("Purchasing Dept. Code"; "Purchasing Dept. Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchasing Dept. Code.';
                    Visible = false;
                }
                field("PLU Text"; "PLU Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PLU Text.';
                    Visible = false;
                }
                field("First Possible Order Date"; "First Possible Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Possible Order Date.';
                    Visible = false;
                }
                field("Last Possible Order Date"; "Last Possible Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Possible Order Date.';
                    Visible = false;
                }
                field("Earliest Delivery Date"; "Earliest Delivery Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Earliest Delivery Date.';
                    Visible = false;
                }
                field("Latest Delivery Date"; "Latest Delivery Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Latest Delivery Date.';
                    Visible = false;
                }
                field("Sales Campaign Code"; "Sales Campaign Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Campaign Code.';
                    Visible = false;
                }
                field("Sales Campaign Price"; "Sales Campaign Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Campaign Price.';
                    Visible = false;
                }
                field("First Validity Date (Cmp. Pr.)"; "First Validity Date (Cmp. Pr.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Validity Date (Cmp. Pr.).';
                    Visible = false;
                }
                field("Last Validity Date (Cmp. Pr.)"; "Last Validity Date (Cmp. Pr.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Validity Date (Cmp. Pr.).';
                    Visible = false;
                }
                field("Collection Code"; "Collection Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Collection Code.';
                    Visible = false;
                }
                field(Gender; Gender)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gender.';
                    Visible = false;
                }
                field("Special Item"; "Special Item")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Special Item.';
                    Visible = false;
                }
                field("Area Item"; "Area Item")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Area Item.';
                    Visible = false;
                }
                field(NOS; NOS)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Item is a "Never Out of Stock"-Item.';
                    Visible = false;
                }
                field(Consignment; Consignment)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item is a consignment item.';
                    Visible = false;
                }
                field("Private Brand"; "Private Brand")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the brand is a Private Brand.';
                    Visible = false;
                }
                field(Present; Present)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Present.';
                    Visible = false;
                }
                field(Length; Length)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Length.';
                    Visible = false;
                }
                field(Width; Width)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Width.';
                    Visible = false;
                }
                field(Height; Height)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Height.';
                    Visible = false;
                }
                field("Measuring Unit of Dimensions"; "Measuring Unit of Dimensions")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Measuring Unit of Dimensions.';
                    Visible = false;
                }
                field("Gross Weight"; "Gross Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gross Weight.';
                    Visible = false;
                }
                field("Net Weight"; "Net Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Net Weight.';
                    Visible = false;
                }
                field("Measuring Unit of Weights"; "Measuring Unit of Weights")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Measuring Unit of Weights.';
                    Visible = false;
                }
                field("Handling Instruction Code"; "Handling Instruction Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Handling Instruction Code.';
                    Visible = false;
                }
                field("Handling Instruction Descr."; "Handling Instruction Descr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Handling Instruction Descr.';
                    Visible = false;
                }
                field("Image No."; "Image No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Image No.';
                    Visible = false;
                }
                field(Material; Material)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Material.';
                    Visible = false;
                }
                field("Function"; "Function")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Function.';
                    Visible = false;
                }
                field("Care Instruction Code"; "Care Instruction Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Care Instruction Code.';
                    Visible = false;
                }
                field(Design; Design)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Design.';
                    Visible = false;
                }
                field("Product Group Code BTE"; "Product Group Code BTE")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Product Group Code BTE.';
                }
                field("GLN Manufacturer"; "GLN Manufacturer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Manufacturer.';
                    Visible = false;
                }
                field("Manufacturer Item No."; "Manufacturer Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manufacturer Item No.';
                    Visible = false;
                }
                field("Manufacturer Colour"; "Manufacturer Colour")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manufacturer Colour.';
                    Visible = false;
                }
                field("Manufacturer Size"; "Manufacturer Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manufacturer Size.';
                    Visible = false;
                }
                field("Manufacturer Purch. Price"; "Manufacturer Purch. Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manufacturer Purch. Price.';
                    Visible = false;
                }
                field("Base Price Group"; "Base Price Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Base Price Group.';
                    Visible = false;
                }
                field("Base Price Group, Descr."; "Base Price Group, Descr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the description of the base price group.';
                    Visible = false;
                }
                field("Rounding rule"; "Rounding rule")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Rounding rule.';
                    Visible = false;
                }
                field("Area"; Area)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Area.';
                    Visible = false;
                }
                field(Responsibility; Responsibility)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Responsibility.';
                    Visible = false;
                }
                field(VAT; VAT)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT.';
                    Visible = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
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
                ApplicationArea = All;
                Caption = 'EANs';
                Tooltip = 'EANs';
                Image = ListPage;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "BET FN EAN List";
                RunPageLink = "Item No." = FIELD("Item No. (internal)"),
                              "Variant Code" = FIELD("Variant Code (internal)");
            }
            action(Item)
            {
                ApplicationArea = All;
                Caption = 'Item';
                Tooltip = 'Item';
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

