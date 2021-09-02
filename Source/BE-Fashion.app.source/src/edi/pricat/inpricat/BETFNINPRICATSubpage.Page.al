#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079451 "BET FN IN PRICAT Subpage"
{
    // BEDAV OL CZ 11.11.14 Felder für Artikelattribute hinzugefügt
    // beterna BL 10.05.2017 : Page nicht editierbar, Aktionen bearbeitet (#820)
    // beterna BL 30.07.2018 : Layout

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN IN PRICAT Line";
    SourceTableView = SORTING("Document No.", "Line No.");

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Has Error"; Rec."Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                    Editable = false;
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                    Editable = false;
                }
                field("No Process"; Rec."No Process")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if line should not be processed.';
                    Editable = false;
                }
                field("EDI Partner Description"; Rec."EDI Partner Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Description.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                    Editable = false;
                }
                field("Vendor Item No. (internal)"; Rec."Vendor Item No. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No. (internal).';
                    Editable = false;
                }
                field("Vendor Item Description"; Rec."Vendor Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item Description.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Size 1"; Rec."Size 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 1.';
                }
                field("Size 2"; Rec."Size 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 2.';
                }
                field(EAN; Rec.EAN)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN.';
                }
                field(Season; Rec.Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field("Brand/Division"; Rec."Brand/Division")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand/Division.';
                }
                field("Item No. (internal)"; Rec."Item No. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. (internal).';
                    Editable = false;
                }
                field("Variant Code (internal)"; Rec."Variant Code (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code (internal).';
                    Editable = false;
                }
                field("Record Key"; Rec."Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                    Editable = false;
                }
                field("Catalog Document No."; Rec."Catalog Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Catalog Document No.';
                    Visible = false;
                }
                field("Message Function Code"; Rec."Message Function Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Function Code.';
                    Visible = false;
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date.';
                    Visible = false;
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the vendor.';
                }
                field("Additional Partner ID Vendor"; Rec."Additional Partner ID Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Additional Partner ID Vendor.';
                    Visible = false;
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the customer.';
                }
                field("Additional Partner ID Customer"; Rec."Additional Partner ID Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Additional Partner ID Customer.';
                    Visible = false;
                }
                field("Product Group Type Code"; Rec."Product Group Type Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Product Group Type Code.';
                    Visible = false;
                }
                field("Product Group Code"; Rec."Product Group Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Product Group Code.';
                    Visible = false;
                }
                field("Product Group Text"; Rec."Product Group Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Product Group Text.';
                    Visible = false;
                }
                field("Position No."; Rec."Position No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Position No.';
                    Visible = false;
                }
                field("Action Request Code"; Rec."Action Request Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Action Request Code.';
                    Visible = false;
                }
                field("Availability Advice Code"; Rec."Availability Advice Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Availability Advice Code.';
                    Visible = false;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Item No.';
                    Visible = false;
                }
                field("Form-/Model Code"; Rec."Form-/Model Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Form-/Model Code.';
                    Visible = false;
                }
                field("Tariff No."; Rec."Tariff No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tariff No.';
                    Visible = false;
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Serial No.';
                    Visible = false;
                }
                field("Origin Country Code"; Rec."Origin Country Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Origin Country Code.';
                    Visible = false;
                }
                field("Starting Date Availability"; Rec."Starting Date Availability")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Date Availability.';
                }
                field("Finish Date Availability"; Rec."Finish Date Availability")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Finish Date Availability.';
                    Visible = false;
                }
                field("Catalog Price Purchase"; Rec."Catalog Price Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Catalog Price Purchase.';
                }
                field("Currency Code (Purch.)"; Rec."Currency Code (Purch.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code (Purch.).';
                }
                field("Suggested Retail Price"; Rec."Suggested Retail Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Suggested Retail Price.';
                }
                field("Currency Code (Sales)"; Rec."Currency Code (Sales)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code (Sales).';
                }
                field("Label Price (LCY)"; Rec."Label Price (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Label Price (LCY).';
                    Visible = false;
                }
                field("Currency Code (Label)"; Rec."Currency Code (Label)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code (Label).';
                    Visible = false;
                }
                field("Minimum Order Quantity"; Rec."Minimum Order Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Minimum Order Quantity.';
                    Visible = false;
                }
                field("Maximum Order Quantity"; Rec."Maximum Order Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Maximum Order Quantity.';
                    Visible = false;
                }
                field("Measuring Unit of Order Qty."; Rec."Measuring Unit of Order Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Measuring Unit of Order Qty.';
                    Visible = false;
                }
                field("No. of Consumer Units"; Rec."No. of Consumer Units")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Consumer Units.';
                    Visible = false;
                }
                field("Packing Type"; Rec."Packing Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Packing Type.';
                    Visible = false;
                }
                field("EAN of Substitutes"; Rec."EAN of Substitutes")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN of Substitutes.';
                    Visible = false;
                }
                field("Form-/Model Description"; Rec."Form-/Model Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Form-/Model Description.';
                    Visible = false;
                }
                field("Product Group Code Vendor"; Rec."Product Group Code Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Product Group Code Vendor.';
                }
                field("Product Group Code Customer"; Rec."Product Group Code Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Product Group Code Customer.';
                    Visible = false;
                }
                field("Product Group Code DTB"; Rec."Product Group Code DTB")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Product Group Code DTB.';
                }
                field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchasing Dept. Code.';
                    Visible = false;
                }
                field("PLU Text"; Rec."PLU Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PLU Text.';
                    Visible = false;
                }
                field("First Possible Order Date"; Rec."First Possible Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Possible Order Date.';
                    Visible = false;
                }
                field("Last Possible Order Date"; Rec."Last Possible Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Possible Order Date.';
                    Visible = false;
                }
                field("Earliest Delivery Date"; Rec."Earliest Delivery Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Earliest Delivery Date.';
                    Visible = false;
                }
                field("Latest Delivery Date"; Rec."Latest Delivery Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Latest Delivery Date.';
                    Visible = false;
                }
                field("Sales Campaign Code"; Rec."Sales Campaign Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Campaign Code.';
                    Visible = false;
                }
                field("Sales Campaign Price"; Rec."Sales Campaign Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Campaign Price.';
                    Visible = false;
                }
                field("First Validity Date (Cmp. Pr.)"; Rec."First Validity Date (Cmp. Pr.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Validity Date (Cmp. Pr.).';
                    Visible = false;
                }
                field("Last Validity Date (Cmp. Pr.)"; Rec."Last Validity Date (Cmp. Pr.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Validity Date (Cmp. Pr.).';
                    Visible = false;
                }
                field("Collection Code"; Rec."Collection Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Collection Code.';
                    Visible = false;
                }
                field(Gender; Rec.Gender)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gender.';
                    Visible = false;
                }
                field("Special Item"; Rec."Special Item")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Special Item.';
                    Visible = false;
                }
                field("Area Item"; Rec."Area Item")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Area Item.';
                    Visible = false;
                }
                field(NOS; Rec.NOS)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Item is a "Never Out of Stock"-Item.';
                    Visible = false;
                }
                field(Consignment; Rec.Consignment)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item is a consignment item.';
                    Visible = false;
                }
                field("Private Brand"; Rec."Private Brand")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the brand is a Private Brand.';
                    Visible = false;
                }
                field(Present; Rec.Present)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Present.';
                    Visible = false;
                }
                field(Length; Rec.Length)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Length.';
                    Visible = false;
                }
                field(Width; Rec.Width)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Width.';
                    Visible = false;
                }
                field(Height; Rec.Height)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Height.';
                    Visible = false;
                }
                field("Measuring Unit of Dimensions"; Rec."Measuring Unit of Dimensions")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Measuring Unit of Dimensions.';
                    Visible = false;
                }
                field("Gross Weight"; Rec."Gross Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gross Weight.';
                    Visible = false;
                }
                field("Net Weight"; Rec."Net Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Net Weight.';
                    Visible = false;
                }
                field("Measuring Unit of Weights"; Rec."Measuring Unit of Weights")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Measuring Unit of Weights.';
                    Visible = false;
                }
                field("Handling Instruction Code"; Rec."Handling Instruction Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Handling Instruction Code.';
                    Visible = false;
                }
                field("Handling Instruction Descr."; Rec."Handling Instruction Descr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Handling Instruction Descr.';
                    Visible = false;
                }
                field("Image No."; Rec."Image No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Image No.';
                    Visible = false;
                }
                field(Material; Rec.Material)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Material.';
                    Visible = false;
                }
                field("Function"; Rec."Function")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Function.';
                    Visible = false;
                }
                field("Care Instruction Code"; Rec."Care Instruction Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Care Instruction Code.';
                    Visible = false;
                }
                field(Design; Rec.Design)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Design.';
                    Visible = false;
                }
                field("Product Group Code BTE"; Rec."Product Group Code BTE")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Product Group Code BTE.';
                }
                field("GLN Manufacturer"; Rec."GLN Manufacturer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Manufacturer.';
                    Visible = false;
                }
                field("Manufacturer Item No."; Rec."Manufacturer Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manufacturer Item No.';
                    Visible = false;
                }
                field("Manufacturer Colour"; Rec."Manufacturer Colour")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manufacturer Colour.';
                    Visible = false;
                }
                field("Manufacturer Size"; Rec."Manufacturer Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manufacturer Size.';
                    Visible = false;
                }
                field("Manufacturer Purch. Price"; Rec."Manufacturer Purch. Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manufacturer Purch. Price.';
                    Visible = false;
                }
                field("Base Price Group"; Rec."Base Price Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Base Price Group.';
                    Visible = false;
                }
                field("Base Price Group, Descr."; Rec."Base Price Group, Descr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the description of the base price group.';
                    Visible = false;
                }
                field("Rounding rule"; Rec."Rounding rule")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Rounding rule.';
                    Visible = false;
                }
                field("Area"; Rec.Area)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Area.';
                    Caption = 'Area';
                    Visible = false;
                }
                field(Responsibility; Rec.Responsibility)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Responsibility.';
                    Caption = 'Responsibility';
                    Visible = false;
                }
                field(VAT; Rec.VAT)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT.';
                    Visible = false;
                }
                field(Fedas; Rec.Fedas)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fedas.';
                    Visible = false;
                }
                field("Picture No. 2"; Rec."Picture No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture No. 2.';
                    Visible = false;
                }
                field("Picture No. 3"; Rec."Picture No. 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture No. 3.';
                    Visible = false;
                }
                field("Picture No. 4"; Rec."Picture No. 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture No. 4.';
                    Visible = false;
                }
                field("BTE Season Code"; Rec."BTE Season Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the BTE Season Code.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("Fun&ction")
            {
                Caption = 'Fun&ction';
                action("Set ignore Line (Selection)")
                {
                    ApplicationArea = All;
                    Caption = 'Set ignore Line (Selection)';
                    Tooltip = 'Set ignore Line (Selection)';
                    Image = Approve;

                    trigger OnAction()
                    var
                        INPRICATLine_LT: Record "BET FN IN PRICAT Line";
                        INPRICATMgt_LC: Codeunit "BET FN IN PRICAT Mgt";
                    begin
                        // beterna BL 10.05.2017 ...
                        CurrPage.SetSelectionFilter(INPRICATLine_LT);
                        INPRICATMgt_LC.SetIgnoreLine(INPRICATLine_LT, true);
                        CurrPage.Update(false);

                        /*statt:
                        // BEDAV OL CZ 03.12.14
                        CurrPage.SetSelectionFilter(INPRICATLine_LT);
                        if not INPRICATLine_LT.IsEmpty() then
                          INPRICATLine_LT.ModifyAll("No Process",true);
                        */
                        // ... beterna BL 10.05.2017

                    end;
                }
                action("Reset ignore Line (Selection)")
                {
                    ApplicationArea = All;
                    Caption = 'Reset ignore Line (Selection)';
                    Tooltip = 'Reset ignore Line (Selection)';
                    Image = UnApply;

                    trigger OnAction()
                    var
                        INPRICATLine_LT: Record "BET FN IN PRICAT Line";
                        INPRICATMgt_LC: Codeunit "BET FN IN PRICAT Mgt";
                    begin
                        // beterna BL 10.05.2017 ...
                        CurrPage.SetSelectionFilter(INPRICATLine_LT);
                        INPRICATMgt_LC.SetIgnoreLine(INPRICATLine_LT, false);
                        CurrPage.Update(false);

                        /*statt:
                        // BEDAV OL CZ 03.12.14
                        CurrPage.SetSelectionFilter(INPRICATLine_LT);
                        if not INPRICATLine_LT.IsEmpty() then
                          INPRICATLine_LT.ModifyAll("No Process",false);
                        */
                        // ... beterna BL 10.05.2017

                    end;
                }
                separator(Action5079204)
                {
                }
                action("Change EAN")
                {
                    ApplicationArea = All;
                    Caption = 'Change EAN';
                    Tooltip = 'Change EAN';
                    Image = Edit;

                    trigger OnAction()
                    var
                        INPRICATMgt_LC: Codeunit "BET FN IN PRICAT Mgt";
                    begin
                        INPRICATMgt_LC.UpdateEAN(Rec);
                        CurrPage.Update(false);
                    end;
                }
                action(EANs)
                {
                    ApplicationArea = All;
                    Caption = 'EAN Codes';
                    Tooltip = 'Open the list of EAN Codes.';
                    Image = ListPage;
                    RunObject = Page "BET FN EAN List";
                    RunPageLink = "Item No." = FIELD("Item No. (internal)"),
                                  "Variant Code" = FIELD("Variant Code (internal)");
                }
            }
        }
    }
}
#endif