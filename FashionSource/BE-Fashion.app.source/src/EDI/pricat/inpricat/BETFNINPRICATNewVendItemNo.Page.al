/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079456 "BET FN IN PRICAT NewVendItemNo"
{
    AccessByPermission = tabledata "BET FN EDI Setup" = R;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'IN PRICAT New Vendor Item No.';
    DeleteAllowed = false;
    Editable = false;
    Extensible = true;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN PRICAT Line";
    SourceTableView = sorting("EAN existing", "New Vendor Item No.")
                      where("EAN existing" = const(true),
                           "New Vendor Item No." = const(true));
    Permissions = tabledata "BET FN IN PRICAT Line" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Vendor No."; Rec."Vendor No.")
                {
                }
                field("Vendor Item No. (internal)"; Rec."Vendor Item No. (internal)")
                {
                }
                field("EAN (internal)"; Rec."EAN (internal)")
                {
                }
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
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                }
                field("Additional Partner ID Customer"; Rec."Additional Partner ID Customer")
                {
                }
                field("Product Group Type Code"; Rec."Product Group Type Code")
                {
                }
                field("Product Group Code"; Rec."Product Group Code")
                {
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
                }
                field("Tariff No."; Rec."Tariff No.")
                {
                }
                field("Serial No."; Rec."Serial No.")
                {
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
                }
                field("Currency Code (Label)"; Rec."Currency Code (Label)")
                {
                }
                field("Minimum Order Quantity"; Rec."Minimum Order Quantity")
                {
                }
                field("Maximum Order Quantity"; Rec."Maximum Order Quantity")
                {
                }
                field("Measuring Unit of Order Qty."; Rec."Measuring Unit of Order Qty.")
                {
                }
                field("No. of Consumer Units"; Rec."No. of Consumer Units")
                {
                }
                field("Packing Type"; Rec."Packing Type")
                {
                }
                field("EAN of Substitutes"; Rec."EAN of Substitutes")
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Form-/Model Description"; Rec."Form-/Model Description")
                {
                }
                field("Product Group Code Vendor"; Rec."Product Group Code Vendor")
                {
                }
                field("Product Group Code Customer"; Rec."Product Group Code Customer")
                {
                }
                field("Product Group Code DTB"; Rec."Product Group Code DTB")
                {
                }
                field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                {
                }
                field("PLU Text"; Rec."PLU Text")
                {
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
                }
                field("Sales Campaign Price"; Rec."Sales Campaign Price")
                {
                }
                field("First Validity Date (Cmp. Pr.)"; Rec."First Validity Date (Cmp. Pr.)")
                {
                }
                field("Last Validity Date (Cmp. Pr.)"; Rec."Last Validity Date (Cmp. Pr.)")
                {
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
                }
                field("Special Item"; Rec."Special Item")
                {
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
                }
                field(Length; Rec.Length)
                {
                }
                field(Width; Rec.Width)
                {
                }
                field(Height; Rec.Height)
                {
                }
                field("Measuring Unit of Dimensions"; Rec."Measuring Unit of Dimensions")
                {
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
                }
                field("Handling Instruction Descr."; Rec."Handling Instruction Descr.")
                {
                }
                field("Image No."; Rec."Image No.")
                {
                }
                field(Material; Rec.Material)
                {
                }
                field("Function"; Rec."Function")
                {
                }
                field("Care Instruction Code"; Rec."Care Instruction Code")
                {
                }
                field(Design; Rec.Design)
                {
                }
                field("Product Group Code BTE"; Rec."Product Group Code BTE")
                {
                }
                field("GLN Manufacturer"; Rec."GLN Manufacturer")
                {
                }
                field("Manufacturer Item No."; Rec."Manufacturer Item No.")
                {
                }
                field("Manufacturer Colour"; Rec."Manufacturer Colour")
                {
                }
                field("Manufacturer Size"; Rec."Manufacturer Size")
                {
                }
                field("Manufacturer Purch. Price"; Rec."Manufacturer Purch. Price")
                {
                }
                field("Base Price Group"; Rec."Base Price Group")
                {
                }
                field("Base Price Group, Descr."; Rec."Base Price Group, Descr.")
                {
                }
                field("Rounding rule"; Rec."Rounding rule")
                {
                }
                field("Area"; Rec.Area)
                {
                }
                field(Responsibility; Rec.Responsibility)
                {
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