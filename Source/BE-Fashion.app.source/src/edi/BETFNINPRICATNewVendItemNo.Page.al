/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079456 "BET FN IN PRICAT NewVendItemNo"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'IN PRICAT New Vendor Item No.';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN PRICAT Line";
    SourceTableView = SORTING("EAN existing", "New Vendor Item No.")
                      WHERE("EAN existing" = CONST(true),
                           "New Vendor Item No." = CONST(true));

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Vendor Item No. (internal)"; "Vendor Item No. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No. (internal).';
                }
                field("EAN (internal)"; "EAN (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN (internal).';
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
                }
                field("Message Function Code"; "Message Function Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Function Code.';
                }
                field("Document Date"; "Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date.';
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
                }
                field("Product Group Type Code"; "Product Group Type Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Product Group Type Code.';
                }
                field("Product Group Code"; "Product Group Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Product Group Code.';
                }
                field("Product Group Text"; "Product Group Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Product Group Text.';
                }
                field("Position No."; "Position No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Position No.';
                }
                field("Action Request Code"; "Action Request Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Action Request Code.';
                }
                field("Availability Advice Code"; "Availability Advice Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Availability Advice Code.';
                }
                field(EAN; EAN)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN.';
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
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Form-/Model Code"; "Form-/Model Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Form-/Model Code.';
                }
                field("Tariff No."; "Tariff No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tariff No.';
                }
                field("Serial No."; "Serial No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Serial No.';
                }
                field("Vendor Item Description"; "Vendor Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item Description.';
                }
                field("Origin Country Code"; "Origin Country Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Origin Country Code.';
                }
                field("Starting Date Availability"; "Starting Date Availability")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Date Availability.';
                }
                field("Finish Date Availability"; "Finish Date Availability")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Finish Date Availability.';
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
                }
                field("Currency Code (Label)"; "Currency Code (Label)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code (Label).';
                }
                field("Minimum Order Quantity"; "Minimum Order Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Minimum Order Quantity.';
                }
                field("Maximum Order Quantity"; "Maximum Order Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Maximum Order Quantity.';
                }
                field("Measuring Unit of Order Qty."; "Measuring Unit of Order Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Measuring Unit of Order Qty.';
                }
                field("No. of Consumer Units"; "No. of Consumer Units")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Consumer Units.';
                }
                field("Packing Type"; "Packing Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Packing Type.';
                }
                field("EAN of Substitutes"; "EAN of Substitutes")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN of Substitutes.';
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Form-/Model Description"; "Form-/Model Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Form-/Model Description.';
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
                }
                field("PLU Text"; "PLU Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PLU Text.';
                }
                field("First Possible Order Date"; "First Possible Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Possible Order Date.';
                }
                field("Last Possible Order Date"; "Last Possible Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Possible Order Date.';
                }
                field("Earliest Delivery Date"; "Earliest Delivery Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Earliest Delivery Date.';
                }
                field("Latest Delivery Date"; "Latest Delivery Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Latest Delivery Date.';
                }
                field("Sales Campaign Code"; "Sales Campaign Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Campaign Code.';
                }
                field("Sales Campaign Price"; "Sales Campaign Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Campaign Price.';
                }
                field("First Validity Date (Cmp. Pr.)"; "First Validity Date (Cmp. Pr.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Validity Date (Cmp. Pr.).';
                }
                field("Last Validity Date (Cmp. Pr.)"; "Last Validity Date (Cmp. Pr.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Validity Date (Cmp. Pr.).';
                }
                field(Season; Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field("Collection Code"; "Collection Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Collection Code.';
                }
                field("Brand/Division"; "Brand/Division")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand/Division.';
                }
                field(Gender; Gender)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gender.';
                }
                field("Special Item"; "Special Item")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Special Item.';
                }
                field("Area Item"; "Area Item")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Area Item.';
                }
                field(NOS; NOS)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Item is a "Never Out of Stock"-Item.';
                }
                field(Consignment; Consignment)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item is a consignment item.';
                }
                field("Private Brand"; "Private Brand")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the brand is a Private Brand.';
                }
                field(Present; Present)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Present.';
                }
                field(Length; Length)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Length.';
                }
                field(Width; Width)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Width.';
                }
                field(Height; Height)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Height.';
                }
                field("Measuring Unit of Dimensions"; "Measuring Unit of Dimensions")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Measuring Unit of Dimensions.';
                }
                field("Gross Weight"; "Gross Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gross Weight.';
                }
                field("Net Weight"; "Net Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Net Weight.';
                }
                field("Measuring Unit of Weights"; "Measuring Unit of Weights")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Measuring Unit of Weights.';
                }
                field("Handling Instruction Code"; "Handling Instruction Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Handling Instruction Code.';
                }
                field("Handling Instruction Descr."; "Handling Instruction Descr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Handling Instruction Descr.';
                }
                field("Image No."; "Image No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Image No.';
                }
                field(Material; Material)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Material.';
                }
                field("Function"; "Function")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Function.';
                }
                field("Care Instruction Code"; "Care Instruction Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Care Instruction Code.';
                }
                field(Design; Design)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Design.';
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
                }
                field("Manufacturer Item No."; "Manufacturer Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manufacturer Item No.';
                }
                field("Manufacturer Colour"; "Manufacturer Colour")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manufacturer Colour.';
                }
                field("Manufacturer Size"; "Manufacturer Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manufacturer Size.';
                }
                field("Manufacturer Purch. Price"; "Manufacturer Purch. Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manufacturer Purch. Price.';
                }
                field("Base Price Group"; "Base Price Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Base Price Group.';
                }
                field("Base Price Group, Descr."; "Base Price Group, Descr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the description of the base price group.';
                }
                field("Rounding rule"; "Rounding rule")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Rounding rule.';
                }
                field("Area"; Area)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Area.';
                }
                field(Responsibility; Responsibility)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Responsibility.';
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
                Visible = true;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Move filtered EAN")
                {
                    ApplicationArea = All;
                    Caption = 'Move filtered EAN';
                    Tooltip = 'Move filtered EAN';
                    Image = MovementWorksheet;

                    trigger OnAction()
                    var
                        INPRICATLine_LT: Record "BET FN IN PRICAT Line";
                        MoveEanToCodesQst: Label 'Move all filtered EAN to internal codes?';
                    begin
                        if not Confirm(MoveEanToCodesQst) then
                            exit;

                        INPRICATLine_LT.Reset();
                        INPRICATLine_LT.CopyFilters(Rec);
                    end;
                }
            }
        }
    }
}

