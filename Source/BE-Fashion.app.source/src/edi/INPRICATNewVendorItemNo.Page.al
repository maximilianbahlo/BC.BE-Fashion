page 5079456 "IN PRICAT New Vendor Item No."
{
    Caption = 'IN PRICAT New Vendor Item No.';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "IN PRICAT Line";
    SourceTableView = SORTING("EAN existing", "New Vendor Item No.")
                      WHERE("EAN existing" = CONST(true),
                           "New Vendor Item No." =CONST(true));

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Vendor Item No. (internal)"; "Vendor Item No. (internal)")
                {
                }
                field("EAN (internal)"; "EAN (internal)")
                {
                }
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
                }
                field("GLN Customer"; "GLN Customer")
                {
                }
                field("Additional Partner ID Customer"; "Additional Partner ID Customer")
                {
                }
                field("Product Group Type Code"; "Product Group Type Code")
                {
                }
                field("Product Group Code"; "Product Group Code")
                {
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
                }
                field("Tariff No."; "Tariff No.")
                {
                }
                field("Serial No."; "Serial No.")
                {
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
                }
                field("Currency Code (Label)"; "Currency Code (Label)")
                {
                }
                field("Minimum Order Quantity"; "Minimum Order Quantity")
                {
                }
                field("Maximum Order Quantity"; "Maximum Order Quantity")
                {
                }
                field("Measuring Unit of Order Qty."; "Measuring Unit of Order Qty.")
                {
                }
                field("No. of Consumer Units"; "No. of Consumer Units")
                {
                }
                field("Packing Type"; "Packing Type")
                {
                }
                field("EAN of Substitutes"; "EAN of Substitutes")
                {
                }
                field(Colour; Colour)
                {
                }
                field("Form-/Model Description"; "Form-/Model Description")
                {
                }
                field("Product Group Code Vendor"; "Product Group Code Vendor")
                {
                }
                field("Product Group Code Customer"; "Product Group Code Customer")
                {
                }
                field("Product Group Code DTB"; "Product Group Code DTB")
                {
                }
                field("Purchasing Dept. Code"; "Purchasing Dept. Code")
                {
                }
                field("PLU Text"; "PLU Text")
                {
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
                }
                field("Sales Campaign Price"; "Sales Campaign Price")
                {
                }
                field("First Validity Date (Cmp. Pr.)"; "First Validity Date (Cmp. Pr.)")
                {
                }
                field("Last Validity Date (Cmp. Pr.)"; "Last Validity Date (Cmp. Pr.)")
                {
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
                }
                field("Special Item"; "Special Item")
                {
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
                }
                field(Length; Length)
                {
                }
                field(Width; Width)
                {
                }
                field(Height; Height)
                {
                }
                field("Measuring Unit of Dimensions"; "Measuring Unit of Dimensions")
                {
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
                }
                field("Handling Instruction Descr."; "Handling Instruction Descr.")
                {
                }
                field("Image No."; "Image No.")
                {
                }
                field(Material; Material)
                {
                }
                field("Function"; "Function")
                {
                }
                field("Care Instruction Code"; "Care Instruction Code")
                {
                }
                field(Design; Design)
                {
                }
                field("Product Group Code BTE"; "Product Group Code BTE")
                {
                }
                field("GLN Manufacturer"; "GLN Manufacturer")
                {
                }
                field("Manufacturer Item No."; "Manufacturer Item No.")
                {
                }
                field("Manufacturer Colour"; "Manufacturer Colour")
                {
                }
                field("Manufacturer Size"; "Manufacturer Size")
                {
                }
                field("Manufacturer Purch. Price"; "Manufacturer Purch. Price")
                {
                }
                field("Base Price Group"; "Base Price Group")
                {
                }
                field("Base Price Group, Descr."; "Base Price Group, Descr.")
                {
                }
                field("Rounding rule"; "Rounding rule")
                {
                }
                field("Area"; Area)
                {
                }
                field(Responsibility; Responsibility)
                {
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
                    Caption = 'Move filtered EAN';

                    trigger OnAction()
                    var
                        INPRICATLine_LT: Record "IN PRICAT Line";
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

