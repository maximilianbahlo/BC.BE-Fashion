/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079454 "BET FN OUT PRICAT Subpage"
{
    // BEDAV BL 11.03.2016 Layout

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN OUT PRICAT Line";
    SourceTableView = sorting("Document No.", "Line No.");
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Record Key"; Rec."Record Key")
                {
                }
                field("Catalog Document No."; Rec."Catalog Document No.")
                {
                }
                field("Message Function Code"; Rec."Message Function Code")
                {
                }
                field("Document Date"; Rec."Document Date")
                {
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                }
                field("Additional Partner ID Vendor"; Rec."Additional Partner ID Vendor")
                {
                    Visible = false;
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                }
                field("Additional Partner ID Customer"; Rec."Additional Partner ID Customer")
                {
                }
                field("Product Group Type Code"; Rec."Product Group Type Code")
                {
                    Visible = false;
                }
                field("Product Group Code"; Rec."Product Group Code")
                {
                    Visible = false;
                }
                field("Product Group Text"; Rec."Product Group Text")
                {
                }
                field("Position No."; Rec."Position No.")
                {
                }
                field("Action Request Code"; Rec."Action Request Code")
                {
                }
                field("Availability Advice Code"; Rec."Availability Advice Code")
                {
                    Visible = false;
                }
                field(EAN; Rec.EAN)
                {
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                }
                field("Size 1"; Rec."Size 1")
                {
                }
                field("Size 2"; Rec."Size 2")
                {
                }
                field("Colour Description"; Rec."Colour Description")
                {
                }
                field("Form-/Model Code"; Rec."Form-/Model Code")
                {
                    Visible = false;
                }
                field("Tariff No."; Rec."Tariff No.")
                {
                }
                field("Serial No."; Rec."Serial No.")
                {
                    Visible = false;
                }
                field("Vendor Item Description"; Rec."Vendor Item Description")
                {
                }
                field("Origin Country Code"; Rec."Origin Country Code")
                {
                }
                field("Starting Date Availability"; Rec."Starting Date Availability")
                {
                }
                field("Finish Date Availability"; Rec."Finish Date Availability")
                {
                }
                field("Catalog Price Purchase"; Rec."Catalog Price Purchase")
                {
                }
                field("Currency Code (Purch.)"; Rec."Currency Code (Purch.)")
                {
                }
                field("Suggested Retail Price"; Rec."Suggested Retail Price")
                {
                }
                field("Currency Code (Sales)"; Rec."Currency Code (Sales)")
                {
                }
                field("Label Price (LCY)"; Rec."Label Price (LCY)")
                {
                    Visible = false;
                }
                field("Currency Code (Label)"; Rec."Currency Code (Label)")
                {
                }
                field("Minimum Order Quantity"; Rec."Minimum Order Quantity")
                {
                }
                field("Maximum Order Quantity"; Rec."Maximum Order Quantity")
                {
                    Visible = false;
                }
                field("Measuring Unit of Order Qty."; Rec."Measuring Unit of Order Qty.")
                {
                }
                field("No. of Consumer Units"; Rec."No. of Consumer Units")
                {
                }
                field("Packing Type"; Rec."Packing Type")
                {
                    Visible = false;
                }
                field("EAN of Substitutes"; Rec."EAN of Substitutes")
                {
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Form-/Model Description"; Rec."Form-/Model Description")
                {
                    Visible = false;
                }
                field("Product Group Code Vendor"; Rec."Product Group Code Vendor")
                {
                }
                field("Product Group Code Customer"; Rec."Product Group Code Customer")
                {
                }
                field("Product Group Code DTB"; Rec."Product Group Code DTB")
                {
                    Visible = false;
                }
                field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                {
                }
                field("PLU Text"; Rec."PLU Text")
                {
                    Visible = false;
                }
                field("First Possible Order Date"; Rec."First Possible Order Date")
                {
                }
                field("Last Possible Order Date"; Rec."Last Possible Order Date")
                {
                }
                field("Earliest Delivery Date"; Rec."Earliest Delivery Date")
                {
                }
                field("Latest Delivery Date"; Rec."Latest Delivery Date")
                {
                }
                field("Sales Campaign Code"; Rec."Sales Campaign Code")
                {
                    Visible = false;
                }
                field("Sales Campaign Price"; Rec."Sales Campaign Price")
                {
                    Visible = false;
                }
                field("First Validity Date (Cmp. Pr.)"; Rec."First Validity Date (Cmp. Pr.)")
                {
                    Visible = false;
                }
                field("Last Validity Date (Cmp. Pr.)"; Rec."Last Validity Date (Cmp. Pr.)")
                {
                    Visible = false;
                }
                field(Season; Rec.Season)
                {
                }
                field("Collection Code"; Rec."Collection Code")
                {
                }
                field("Brand/Division"; Rec."Brand/Division")
                {
                }
                field(Gender; Rec.Gender)
                {
                    Visible = false;
                }
                field("Special Item"; Rec."Special Item")
                {
                    Visible = false;
                }
                field("Area Item"; Rec."Area Item")
                {
                }
                field(NOS; Rec.NOS)
                {
                }
                field(Consignment; Rec.Consignment)
                {
                }
                field("Private Brand"; Rec."Private Brand")
                {
                }
                field(Present; Rec.Present)
                {
                    Visible = false;
                }
                field(Length; Rec.Length)
                {
                    Visible = false;
                }
                field(Width; Rec.Width)
                {
                    Visible = false;
                }
                field(Height; Rec.Height)
                {
                    Visible = false;
                }
                field("Measuring Unit of Dimensions"; Rec."Measuring Unit of Dimensions")
                {
                    Visible = false;
                }
                field("Gross Weight"; Rec."Gross Weight")
                {
                }
                field("Net Weight"; Rec."Net Weight")
                {
                }
                field("Measuring Unit of Weights"; Rec."Measuring Unit of Weights")
                {
                }
                field("Handling Instruction Code"; Rec."Handling Instruction Code")
                {
                    Visible = false;
                }
                field("Handling Instruction Descr."; Rec."Handling Instruction Descr.")
                {
                    Visible = false;
                }
                field("Image No."; Rec."Image No.")
                {
                    Visible = false;
                }
                field(Material; Rec.Material)
                {
                    Visible = false;
                }
                field("Function"; Rec."Function")
                {
                    Visible = false;
                }
                field("Care Instruction Code"; Rec."Care Instruction Code")
                {
                    Visible = false;
                }
                field(Design; Rec.Design)
                {
                    Visible = false;
                }
                field("Product Group Code BTE"; Rec."Product Group Code BTE")
                {
                    Visible = false;
                }
                field("GLN Manufacturer"; Rec."GLN Manufacturer")
                {
                    Visible = false;
                }
                field("Manufacturer Item No."; Rec."Manufacturer Item No.")
                {
                    Visible = false;
                }
                field("Manufacturer Colour"; Rec."Manufacturer Colour")
                {
                    Visible = false;
                }
                field("Manufacturer Size"; Rec."Manufacturer Size")
                {
                    Visible = false;
                }
                field("Manufacturer Purch. Price"; Rec."Manufacturer Purch. Price")
                {
                    Visible = false;
                }
                field("Base Price Group"; Rec."Base Price Group")
                {
                    Visible = false;
                }
                field("Base Price Group, Descr."; Rec."Base Price Group, Descr.")
                {
                    Visible = false;
                }
                field("Rounding rule"; Rec."Rounding rule")
                {
                    Visible = false;
                }
                field("Area"; Rec.Area)
                {
                }
                field(Responsibility; Rec.Responsibility)
                {
                    Visible = false;
                }
                field(VAT; Rec.VAT)
                {
                    Visible = false;
                }
                field("Product Group Fedas"; Rec."Product Group Fedas")
                {
                    Visible = false;
                }
                field("Image No. 2"; Rec."Image No. 2")
                {
                    Visible = false;
                }
                field("Image No. 3"; Rec."Image No. 3")
                {
                    Visible = false;
                }
                field("Image No. 4"; Rec."Image No. 4")
                {
                    Visible = false;
                }
                field("Season Code BTE"; Rec."Season Code BTE")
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