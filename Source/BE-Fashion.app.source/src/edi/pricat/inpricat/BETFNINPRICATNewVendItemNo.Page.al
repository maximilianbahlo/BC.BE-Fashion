/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079456 "BET FN IN PRICAT NewVendItemNo"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'IN PRICAT New Vendor Item No.';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN PRICAT Line";
    SourceTableView = sorting("EAN existing", "New Vendor Item No.")
                      where("EAN existing" = const(true),
                           "New Vendor Item No." = const(true));

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                }
                field("Vendor Item No. (internal)"; Rec."Vendor Item No. (internal)")
                {
                    ToolTip = 'Specifies the Vendor Item No. (internal).';
                }
                field("EAN (internal)"; Rec."EAN (internal)")
                {
                    ToolTip = 'Specifies the EAN (internal).';
                }
                field("Record Key"; Rec."Record Key")
                {
                    ToolTip = 'Specifies the Record Key.';
                }
                field("Catalog Document No."; Rec."Catalog Document No.")
                {
                    ToolTip = 'Specifies the Catalog Document No.';
                }
                field("Message Function Code"; Rec."Message Function Code")
                {
                    ToolTip = 'Specifies the Message Function Code.';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ToolTip = 'Specifies the Document Date.';
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                    ToolTip = 'Specifies the GLN of the vendor.';
                }
                field("Additional Partner ID Vendor"; Rec."Additional Partner ID Vendor")
                {
                    ToolTip = 'Specifies the Additional Partner ID Vendor.';
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                    ToolTip = 'Specifies the GLN of the customer.';
                }
                field("Additional Partner ID Customer"; Rec."Additional Partner ID Customer")
                {
                    ToolTip = 'Specifies the Additional Partner ID Customer.';
                }
                field("Product Group Type Code"; Rec."Product Group Type Code")
                {
                    ToolTip = 'Specifies the Product Group Type Code.';
                }
                field("Product Group Code"; Rec."Product Group Code")
                {
                    ToolTip = 'Specifies the Product Group Code.';
                }
                field("Product Group Text"; Rec."Product Group Text")
                {
                    ToolTip = 'Specifies the Product Group Text.';
                }
                field("Position No."; Rec."Position No.")
                {
                    ToolTip = 'Specifies the Position No.';
                }
                field("Action Request Code"; Rec."Action Request Code")
                {
                    ToolTip = 'Specifies the Action Request Code.';
                }
                field("Availability Advice Code"; Rec."Availability Advice Code")
                {
                    ToolTip = 'Specifies the Availability Advice Code.';
                }
                field(EAN; Rec.EAN)
                {
                    ToolTip = 'Specifies the EAN.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    ToolTip = 'Specifies the Customer Item No.';
                }
                field("Size 1"; Rec."Size 1")
                {
                    ToolTip = 'Specifies the Size 1.';
                }
                field("Size 2"; Rec."Size 2")
                {
                    ToolTip = 'Specifies the Size 2.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Form-/Model Code"; Rec."Form-/Model Code")
                {
                    ToolTip = 'Specifies the Form-/Model Code.';
                }
                field("Tariff No."; Rec."Tariff No.")
                {
                    ToolTip = 'Specifies the Tariff No.';
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ToolTip = 'Specifies the Serial No.';
                }
                field("Vendor Item Description"; Rec."Vendor Item Description")
                {
                    ToolTip = 'Specifies the Vendor Item Description.';
                }
                field("Origin Country Code"; Rec."Origin Country Code")
                {
                    ToolTip = 'Specifies the Origin Country Code.';
                }
                field("Starting Date Availability"; Rec."Starting Date Availability")
                {
                    ToolTip = 'Specifies the Starting Date Availability.';
                }
                field("Finish Date Availability"; Rec."Finish Date Availability")
                {
                    ToolTip = 'Specifies the Finish Date Availability.';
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
                }
                field("Currency Code (Label)"; Rec."Currency Code (Label)")
                {
                    ToolTip = 'Specifies the Currency Code (Label).';
                }
                field("Minimum Order Quantity"; Rec."Minimum Order Quantity")
                {
                    ToolTip = 'Specifies the Minimum Order Quantity.';
                }
                field("Maximum Order Quantity"; Rec."Maximum Order Quantity")
                {
                    ToolTip = 'Specifies the Maximum Order Quantity.';
                }
                field("Measuring Unit of Order Qty."; Rec."Measuring Unit of Order Qty.")
                {
                    ToolTip = 'Specifies the Measuring Unit of Order Qty.';
                }
                field("No. of Consumer Units"; Rec."No. of Consumer Units")
                {
                    ToolTip = 'Specifies the number of Consumer Units.';
                }
                field("Packing Type"; Rec."Packing Type")
                {
                    ToolTip = 'Specifies the Packing Type.';
                }
                field("EAN of Substitutes"; Rec."EAN of Substitutes")
                {
                    ToolTip = 'Specifies the EAN of Substitutes.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("Form-/Model Description"; Rec."Form-/Model Description")
                {
                    ToolTip = 'Specifies the Form-/Model Description.';
                }
                field("Product Group Code Vendor"; Rec."Product Group Code Vendor")
                {
                    ToolTip = 'Specifies the Product Group Code Vendor.';
                }
                field("Product Group Code Customer"; Rec."Product Group Code Customer")
                {
                    ToolTip = 'Specifies the Product Group Code Customer.';
                }
                field("Product Group Code DTB"; Rec."Product Group Code DTB")
                {
                    ToolTip = 'Specifies the Product Group Code DTB.';
                }
                field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                {
                    ToolTip = 'Specifies the Purchasing Dept. Code.';
                }
                field("PLU Text"; Rec."PLU Text")
                {
                    ToolTip = 'Specifies the PLU Text.';
                }
                field("First Possible Order Date"; Rec."First Possible Order Date")
                {
                    ToolTip = 'Specifies the First Possible Order Date.';
                }
                field("Last Possible Order Date"; Rec."Last Possible Order Date")
                {
                    ToolTip = 'Specifies the Last Possible Order Date.';
                }
                field("Earliest Delivery Date"; Rec."Earliest Delivery Date")
                {
                    ToolTip = 'Specifies the Earliest Delivery Date.';
                }
                field("Latest Delivery Date"; Rec."Latest Delivery Date")
                {
                    ToolTip = 'Specifies the Latest Delivery Date.';
                }
                field("Sales Campaign Code"; Rec."Sales Campaign Code")
                {
                    ToolTip = 'Specifies the Sales Campaign Code.';
                }
                field("Sales Campaign Price"; Rec."Sales Campaign Price")
                {
                    ToolTip = 'Specifies the Sales Campaign Price.';
                }
                field("First Validity Date (Cmp. Pr.)"; Rec."First Validity Date (Cmp. Pr.)")
                {
                    ToolTip = 'Specifies the First Validity Date (Cmp. Pr.).';
                }
                field("Last Validity Date (Cmp. Pr.)"; Rec."Last Validity Date (Cmp. Pr.)")
                {
                    ToolTip = 'Specifies the Last Validity Date (Cmp. Pr.).';
                }
                field(Season; Rec.Season)
                {
                    ToolTip = 'Specifies the Season.';
                }
                field("Collection Code"; Rec."Collection Code")
                {
                    ToolTip = 'Specifies the Collection Code.';
                }
                field("Brand/Division"; Rec."Brand/Division")
                {
                    ToolTip = 'Specifies the Brand/Division.';
                }
                field(Gender; Rec.Gender)
                {
                    ToolTip = 'Specifies the Gender.';
                }
                field("Special Item"; Rec."Special Item")
                {
                    ToolTip = 'Specifies the Special Item.';
                }
                field("Area Item"; Rec."Area Item")
                {
                    ToolTip = 'Specifies the Area Item.';
                }
                field(NOS; Rec.NOS)
                {
                    ToolTip = 'Specifies if the Item is a "Never Out of Stock"-Item.';
                }
                field(Consignment; Rec.Consignment)
                {
                    ToolTip = 'Specifies if the item is a consignment item.';
                }
                field("Private Brand"; Rec."Private Brand")
                {
                    ToolTip = 'Specifies if the brand is a Private Brand.';
                }
                field(Present; Rec.Present)
                {
                    ToolTip = 'Specifies the Present.';
                }
                field(Length; Rec.Length)
                {
                    ToolTip = 'Specifies the Length.';
                }
                field(Width; Rec.Width)
                {
                    ToolTip = 'Specifies the Width.';
                }
                field(Height; Rec.Height)
                {
                    ToolTip = 'Specifies the Height.';
                }
                field("Measuring Unit of Dimensions"; Rec."Measuring Unit of Dimensions")
                {
                    ToolTip = 'Specifies the Measuring Unit of Dimensions.';
                }
                field("Gross Weight"; Rec."Gross Weight")
                {
                    ToolTip = 'Specifies the Gross Weight.';
                }
                field("Net Weight"; Rec."Net Weight")
                {
                    ToolTip = 'Specifies the Net Weight.';
                }
                field("Measuring Unit of Weights"; Rec."Measuring Unit of Weights")
                {
                    ToolTip = 'Specifies the Measuring Unit of Weights.';
                }
                field("Handling Instruction Code"; Rec."Handling Instruction Code")
                {
                    ToolTip = 'Specifies the Handling Instruction Code.';
                }
                field("Handling Instruction Descr."; Rec."Handling Instruction Descr.")
                {
                    ToolTip = 'Specifies the Handling Instruction Descr.';
                }
                field("Image No."; Rec."Image No.")
                {
                    ToolTip = 'Specifies the Image No.';
                }
                field(Material; Rec.Material)
                {
                    ToolTip = 'Specifies the Material.';
                }
                field("Function"; Rec."Function")
                {
                    ToolTip = 'Specifies the Function.';
                }
                field("Care Instruction Code"; Rec."Care Instruction Code")
                {
                    ToolTip = 'Specifies the Care Instruction Code.';
                }
                field(Design; Rec.Design)
                {
                    ToolTip = 'Specifies the Design.';
                }
                field("Product Group Code BTE"; Rec."Product Group Code BTE")
                {
                    ToolTip = 'Specifies the Product Group Code BTE.';
                }
                field("GLN Manufacturer"; Rec."GLN Manufacturer")
                {
                    ToolTip = 'Specifies the GLN Manufacturer.';
                }
                field("Manufacturer Item No."; Rec."Manufacturer Item No.")
                {
                    ToolTip = 'Specifies the Manufacturer Item No.';
                }
                field("Manufacturer Colour"; Rec."Manufacturer Colour")
                {
                    ToolTip = 'Specifies the Manufacturer Colour.';
                }
                field("Manufacturer Size"; Rec."Manufacturer Size")
                {
                    ToolTip = 'Specifies the Manufacturer Size.';
                }
                field("Manufacturer Purch. Price"; Rec."Manufacturer Purch. Price")
                {
                    ToolTip = 'Specifies the Manufacturer Purch. Price.';
                }
                field("Base Price Group"; Rec."Base Price Group")
                {
                    ToolTip = 'Specifies the Base Price Group.';
                }
                field("Base Price Group, Descr."; Rec."Base Price Group, Descr.")
                {
                    ToolTip = 'Specifies the description of the base price group.';
                }
                field("Rounding rule"; Rec."Rounding rule")
                {
                    ToolTip = 'Specifies the Rounding rule.';
                }
                field("Area"; Rec.Area)
                {
                    ToolTip = 'Specifies the Area.';
                }
                field(Responsibility; Rec.Responsibility)
                {
                    ToolTip = 'Specifies the Responsibility.';
                }
            }
        }
        area(FactBoxes)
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
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Move filtered EAN")
                {
                    Caption = 'Move filtered EAN';
                    ToolTip = 'Move filtered EAN';
                    Image = MovementWorksheet;

                    trigger OnAction()
                    var
                        INPRICATLine_LT: Record "BET FN IN PRICAT Line";
                        ConfirmManagement: Codeunit "Confirm Management";
                        MoveEanToCodesQst: Label 'Move all filtered EAN to internal codes?';
                    begin
                        if not ConfirmManagement.GetResponse(MoveEanToCodesQst, false) then
                            exit;

                        INPRICATLine_LT.Reset();
                        INPRICATLine_LT.CopyFilters(Rec);
                    end;
                }
            }
        }
    }
}