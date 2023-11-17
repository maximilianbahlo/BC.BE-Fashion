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
    SourceTableView = sorting("Document No.", "Line No.");
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Has Error"; Rec."Has Error")
                {
                    ToolTip = 'Specifies if the document has an error.';
                    Editable = false;
                }
                field("Error Text"; Rec."Error Text")
                {
                    ToolTip = 'Specifies the Error Text.';
                    Editable = false;
                }
                field("No Process"; Rec."No Process")
                {
                    ToolTip = 'Specifies if line should not be processed.';
                    Editable = false;
                }
                field("EDI Partner Description"; Rec."EDI Partner Description")
                {
                    ToolTip = 'Specifies the EDI Partner Description.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                    Editable = false;
                }
                field("Vendor Item No. (internal)"; Rec."Vendor Item No. (internal)")
                {
                    ToolTip = 'Specifies the Vendor Item No. (internal).';
                    Editable = false;
                }
                field("Vendor Item Description"; Rec."Vendor Item Description")
                {
                    ToolTip = 'Specifies the Vendor Item Description.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Size 1"; Rec."Size 1")
                {
                    ToolTip = 'Specifies the Size 1.';
                }
                field("Size 2"; Rec."Size 2")
                {
                    ToolTip = 'Specifies the Size 2.';
                }
                field(EAN; Rec.EAN)
                {
                    ToolTip = 'Specifies the EAN.';
                }
                field(Season; Rec.Season)
                {
                    ToolTip = 'Specifies the Season.';
                }
                field("Brand/Division"; Rec."Brand/Division")
                {
                    ToolTip = 'Specifies the Brand/Division.';
                }
                field("Item No. (internal)"; Rec."Item No. (internal)")
                {
                    ToolTip = 'Specifies the Item No. (internal).';
                    Editable = false;
                }
                field("Variant Code (internal)"; Rec."Variant Code (internal)")
                {
                    ToolTip = 'Specifies the Variant Code (internal).';
                    Editable = false;
                }
                field("Record Key"; Rec."Record Key")
                {
                    ToolTip = 'Specifies the Record Key.';
                    Editable = false;
                }
                field("Catalog Document No."; Rec."Catalog Document No.")
                {
                    ToolTip = 'Specifies the Catalog Document No.';
                    Visible = false;
                }
                field("Message Function Code"; Rec."Message Function Code")
                {
                    ToolTip = 'Specifies the Message Function Code.';
                    Visible = false;
                }
                field("Document Date"; Rec."Document Date")
                {
                    ToolTip = 'Specifies the Document Date.';
                    Visible = false;
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                    ToolTip = 'Specifies the GLN of the vendor.';
                }
                field("Additional Partner ID Vendor"; Rec."Additional Partner ID Vendor")
                {
                    ToolTip = 'Specifies the Additional Partner ID Vendor.';
                    Visible = false;
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                    ToolTip = 'Specifies the GLN of the customer.';
                }
                field("Additional Partner ID Customer"; Rec."Additional Partner ID Customer")
                {
                    ToolTip = 'Specifies the Additional Partner ID Customer.';
                    Visible = false;
                }
                field("Product Group Type Code"; Rec."Product Group Type Code")
                {
                    ToolTip = 'Specifies the Product Group Type Code.';
                    Visible = false;
                }
                field("Product Group Code"; Rec."Product Group Code")
                {
                    ToolTip = 'Specifies the Product Group Code.';
                    Visible = false;
                }
                field("Product Group Text"; Rec."Product Group Text")
                {
                    ToolTip = 'Specifies the Product Group Text.';
                    Visible = false;
                }
                field("Position No."; Rec."Position No.")
                {
                    ToolTip = 'Specifies the Position No.';
                    Visible = false;
                }
                field("Action Request Code"; Rec."Action Request Code")
                {
                    ToolTip = 'Specifies the Action Request Code.';
                    Visible = false;
                }
                field("Availability Advice Code"; Rec."Availability Advice Code")
                {
                    ToolTip = 'Specifies the Availability Advice Code.';
                    Visible = false;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    ToolTip = 'Specifies the Customer Item No.';
                    Visible = false;
                }
                field("Form-/Model Code"; Rec."Form-/Model Code")
                {
                    ToolTip = 'Specifies the Form-/Model Code.';
                    Visible = false;
                }
                field("Tariff No."; Rec."Tariff No.")
                {
                    ToolTip = 'Specifies the Tariff No.';
                    Visible = false;
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ToolTip = 'Specifies the Serial No.';
                    Visible = false;
                }
                field("Origin Country Code"; Rec."Origin Country Code")
                {
                    ToolTip = 'Specifies the Origin Country Code.';
                    Visible = false;
                }
                field("Starting Date Availability"; Rec."Starting Date Availability")
                {
                    ToolTip = 'Specifies the Starting Date Availability.';
                }
                field("Finish Date Availability"; Rec."Finish Date Availability")
                {
                    ToolTip = 'Specifies the Finish Date Availability.';
                    Visible = false;
                }
                field("Catalog Price Purchase"; Rec."Catalog Price Purchase")
                {
                    ToolTip = 'Specifies the Catalog Price Purchase.';
                }
                field("Currency Code (Purch.)"; Rec."Currency Code (Purch.)")
                {
                    ToolTip = 'Specifies the Currency Code (Purch.).';
                }
                field("Suggested Retail Price"; Rec."Suggested Retail Price")
                {
                    ToolTip = 'Specifies the Suggested Retail Price.';
                }
                field("Currency Code (Sales)"; Rec."Currency Code (Sales)")
                {
                    ToolTip = 'Specifies the Currency Code (Sales).';
                }
                field("Label Price (LCY)"; Rec."Label Price (LCY)")
                {
                    ToolTip = 'Specifies the Label Price (LCY).';
                    Visible = false;
                }
                field("Currency Code (Label)"; Rec."Currency Code (Label)")
                {
                    ToolTip = 'Specifies the Currency Code (Label).';
                    Visible = false;
                }
                field("Minimum Order Quantity"; Rec."Minimum Order Quantity")
                {
                    ToolTip = 'Specifies the Minimum Order Quantity.';
                    Visible = false;
                }
                field("Maximum Order Quantity"; Rec."Maximum Order Quantity")
                {
                    ToolTip = 'Specifies the Maximum Order Quantity.';
                    Visible = false;
                }
                field("Measuring Unit of Order Qty."; Rec."Measuring Unit of Order Qty.")
                {
                    ToolTip = 'Specifies the Measuring Unit of Order Qty.';
                    Visible = false;
                }
                field("No. of Consumer Units"; Rec."No. of Consumer Units")
                {
                    ToolTip = 'Specifies the number of Consumer Units.';
                    Visible = false;
                }
                field("Packing Type"; Rec."Packing Type")
                {
                    ToolTip = 'Specifies the Packing Type.';
                    Visible = false;
                }
                field("EAN of Substitutes"; Rec."EAN of Substitutes")
                {
                    ToolTip = 'Specifies the EAN of Substitutes.';
                    Visible = false;
                }
                field("Form-/Model Description"; Rec."Form-/Model Description")
                {
                    ToolTip = 'Specifies the Form-/Model Description.';
                    Visible = false;
                }
                field("Product Group Code Vendor"; Rec."Product Group Code Vendor")
                {
                    ToolTip = 'Specifies the Product Group Code Vendor.';
                }
                field("Product Group Code Customer"; Rec."Product Group Code Customer")
                {
                    ToolTip = 'Specifies the Product Group Code Customer.';
                    Visible = false;
                }
                field("Product Group Code DTB"; Rec."Product Group Code DTB")
                {
                    ToolTip = 'Specifies the Product Group Code DTB.';
                }
                field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                {
                    ToolTip = 'Specifies the Purchasing Dept. Code.';
                    Visible = false;
                }
                field("PLU Text"; Rec."PLU Text")
                {
                    ToolTip = 'Specifies the PLU Text.';
                    Visible = false;
                }
                field("First Possible Order Date"; Rec."First Possible Order Date")
                {
                    ToolTip = 'Specifies the First Possible Order Date.';
                    Visible = false;
                }
                field("Last Possible Order Date"; Rec."Last Possible Order Date")
                {
                    ToolTip = 'Specifies the Last Possible Order Date.';
                    Visible = false;
                }
                field("Earliest Delivery Date"; Rec."Earliest Delivery Date")
                {
                    ToolTip = 'Specifies the Earliest Delivery Date.';
                    Visible = false;
                }
                field("Latest Delivery Date"; Rec."Latest Delivery Date")
                {
                    ToolTip = 'Specifies the Latest Delivery Date.';
                    Visible = false;
                }
                field("Sales Campaign Code"; Rec."Sales Campaign Code")
                {
                    ToolTip = 'Specifies the Sales Campaign Code.';
                    Visible = false;
                }
                field("Sales Campaign Price"; Rec."Sales Campaign Price")
                {
                    ToolTip = 'Specifies the Sales Campaign Price.';
                    Visible = false;
                }
                field("First Validity Date (Cmp. Pr.)"; Rec."First Validity Date (Cmp. Pr.)")
                {
                    ToolTip = 'Specifies the First Validity Date (Cmp. Pr.).';
                    Visible = false;
                }
                field("Last Validity Date (Cmp. Pr.)"; Rec."Last Validity Date (Cmp. Pr.)")
                {
                    ToolTip = 'Specifies the Last Validity Date (Cmp. Pr.).';
                    Visible = false;
                }
                field("Collection Code"; Rec."Collection Code")
                {
                    ToolTip = 'Specifies the Collection Code.';
                    Visible = false;
                }
                field(Gender; Rec.Gender)
                {
                    ToolTip = 'Specifies the Gender.';
                    Visible = false;
                }
                field("Special Item"; Rec."Special Item")
                {
                    ToolTip = 'Specifies the Special Item.';
                    Visible = false;
                }
                field("Area Item"; Rec."Area Item")
                {
                    ToolTip = 'Specifies the Area Item.';
                    Visible = false;
                }
                field(NOS; Rec.NOS)
                {
                    ToolTip = 'Specifies if the Item is a "Never Out of Stock"-Item.';
                    Visible = false;
                }
                field(Consignment; Rec.Consignment)
                {
                    ToolTip = 'Specifies if the item is a consignment item.';
                    Visible = false;
                }
                field("Private Brand"; Rec."Private Brand")
                {
                    ToolTip = 'Specifies if the brand is a Private Brand.';
                    Visible = false;
                }
                field(Present; Rec.Present)
                {
                    ToolTip = 'Specifies the Present.';
                    Visible = false;
                }
                field(Length; Rec.Length)
                {
                    ToolTip = 'Specifies the Length.';
                    Visible = false;
                }
                field(Width; Rec.Width)
                {
                    ToolTip = 'Specifies the Width.';
                    Visible = false;
                }
                field(Height; Rec.Height)
                {
                    ToolTip = 'Specifies the Height.';
                    Visible = false;
                }
                field("Measuring Unit of Dimensions"; Rec."Measuring Unit of Dimensions")
                {
                    ToolTip = 'Specifies the Measuring Unit of Dimensions.';
                    Visible = false;
                }
                field("Gross Weight"; Rec."Gross Weight")
                {
                    ToolTip = 'Specifies the Gross Weight.';
                    Visible = false;
                }
                field("Net Weight"; Rec."Net Weight")
                {
                    ToolTip = 'Specifies the Net Weight.';
                    Visible = false;
                }
                field("Measuring Unit of Weights"; Rec."Measuring Unit of Weights")
                {
                    ToolTip = 'Specifies the Measuring Unit of Weights.';
                    Visible = false;
                }
                field("Handling Instruction Code"; Rec."Handling Instruction Code")
                {
                    ToolTip = 'Specifies the Handling Instruction Code.';
                    Visible = false;
                }
                field("Handling Instruction Descr."; Rec."Handling Instruction Descr.")
                {
                    ToolTip = 'Specifies the Handling Instruction Descr.';
                    Visible = false;
                }
                field("Image No."; Rec."Image No.")
                {
                    ToolTip = 'Specifies the Image No.';
                    Visible = false;
                }
                field(Material; Rec.Material)
                {
                    ToolTip = 'Specifies the Material.';
                    Visible = false;
                }
                field("Function"; Rec."Function")
                {
                    ToolTip = 'Specifies the Function.';
                    Visible = false;
                }
                field("Care Instruction Code"; Rec."Care Instruction Code")
                {
                    ToolTip = 'Specifies the Care Instruction Code.';
                    Visible = false;
                }
                field(Design; Rec.Design)
                {
                    ToolTip = 'Specifies the Design.';
                    Visible = false;
                }
                field("Product Group Code BTE"; Rec."Product Group Code BTE")
                {
                    ToolTip = 'Specifies the Product Group Code BTE.';
                }
                field("GLN Manufacturer"; Rec."GLN Manufacturer")
                {
                    ToolTip = 'Specifies the GLN Manufacturer.';
                    Visible = false;
                }
                field("Manufacturer Item No."; Rec."Manufacturer Item No.")
                {
                    ToolTip = 'Specifies the Manufacturer Item No.';
                    Visible = false;
                }
                field("Manufacturer Colour"; Rec."Manufacturer Colour")
                {
                    ToolTip = 'Specifies the Manufacturer Colour.';
                    Visible = false;
                }
                field("Manufacturer Size"; Rec."Manufacturer Size")
                {
                    ToolTip = 'Specifies the Manufacturer Size.';
                    Visible = false;
                }
                field("Manufacturer Purch. Price"; Rec."Manufacturer Purch. Price")
                {
                    ToolTip = 'Specifies the Manufacturer Purch. Price.';
                    Visible = false;
                }
                field("Base Price Group"; Rec."Base Price Group")
                {
                    ToolTip = 'Specifies the Base Price Group.';
                    Visible = false;
                }
                field("Base Price Group, Descr."; Rec."Base Price Group, Descr.")
                {
                    ToolTip = 'Specifies the description of the base price group.';
                    Visible = false;
                }
                field("Rounding rule"; Rec."Rounding rule")
                {
                    ToolTip = 'Specifies the Rounding rule.';
                    Visible = false;
                }
                field("Area"; Rec.Area)
                {
                    ToolTip = 'Specifies the Area.';
                    Caption = 'Area';
                    Visible = false;
                }
                field(Responsibility; Rec.Responsibility)
                {
                    ToolTip = 'Specifies the Responsibility.';
                    Caption = 'Responsibility';
                    Visible = false;
                }
                field(VAT; Rec.VAT)
                {
                    ToolTip = 'Specifies the VAT.';
                    Visible = false;
                }
                field(Fedas; Rec.Fedas)
                {
                    ToolTip = 'Specifies the Fedas.';
                    Visible = false;
                }
                field("Picture No. 2"; Rec."Picture No. 2")
                {
                    ToolTip = 'Specifies the Picture No. 2.';
                    Visible = false;
                }
                field("Picture No. 3"; Rec."Picture No. 3")
                {
                    ToolTip = 'Specifies the Picture No. 3.';
                    Visible = false;
                }
                field("Picture No. 4"; Rec."Picture No. 4")
                {
                    ToolTip = 'Specifies the Picture No. 4.';
                    Visible = false;
                }
                field("BTE Season Code"; Rec."BTE Season Code")
                {
                    ToolTip = 'Specifies the BTE Season Code.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("Fun&ction")
            {
                Caption = 'Function';
                action("Set ignore Line (Selection)")
                {
                    Caption = 'Set ignore Line (Selection)';
                    ToolTip = 'Set ignore Line (Selection)';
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
                    Caption = 'Reset ignore Line (Selection)';
                    ToolTip = 'Reset ignore Line (Selection)';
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
                    Caption = 'Change EAN';
                    ToolTip = 'Change EAN';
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
                    Caption = 'EAN Codes';
                    ToolTip = 'Open the list of EAN Codes.';
                    Image = ListPage;
                    RunObject = page "BET FN EAN List";
                    RunPageLink = "Item No." = field("Item No. (internal)"),
                                  "Variant Code" = field("Variant Code (internal)");
                }
            }
        }
    }
}