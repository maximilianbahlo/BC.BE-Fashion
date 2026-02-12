/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079451 "BET FN IN PRICAT Subpage"
{

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN IN PRICAT Line";
    SourceTableView = sorting("Document No.", "Line No.");
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN IN PRICAT Line" = rm;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Has Error"; Rec."Has Error")
                {
                    Editable = false;
                }
                field("Error Text"; Rec."Error Text")
                {
                    Editable = false;
                }
                field("No Process"; Rec."No Process")
                {
                    Editable = false;
                }
                field("EDI Partner Description"; Rec."EDI Partner Description")
                {
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    Editable = false;
                }
                field("Vendor Item No. (internal)"; Rec."Vendor Item No. (internal)")
                {
                    Editable = false;
                }
                field("Vendor Item Description"; Rec."Vendor Item Description")
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Colour Description"; Rec."Colour Description")
                {
                }
                field("Size 1"; Rec."Size 1")
                {
                }
                field("Size 2"; Rec."Size 2")
                {
                }
                field(EAN; Rec.EAN)
                {
                }
                field(Season; Rec.Season)
                {
                }
                field("Brand/Division"; Rec."Brand/Division")
                {
                }
                field("Item No. (internal)"; Rec."Item No. (internal)")
                {
                    Editable = false;
                }
                field("Variant Code (internal)"; Rec."Variant Code (internal)")
                {
                    Editable = false;
                }
                field("Record Key"; Rec."Record Key")
                {
                    Editable = false;
                }
                field("Catalog Document No."; Rec."Catalog Document No.")
                {
                    Visible = false;
                }
                field("Message Function Code"; Rec."Message Function Code")
                {
                    Visible = false;
                }
                field("Document Date"; Rec."Document Date")
                {
                    Visible = false;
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
                    Visible = false;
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
                    Visible = false;
                }
                field("Position No."; Rec."Position No.")
                {
                    Visible = false;
                }
                field("Action Request Code"; Rec."Action Request Code")
                {
                    Visible = false;
                }
                field("Availability Advice Code"; Rec."Availability Advice Code")
                {
                    Visible = false;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    Visible = false;
                }
                field("Form-/Model Code"; Rec."Form-/Model Code")
                {
                    Visible = false;
                }
                field("Tariff No."; Rec."Tariff No.")
                {
                    Visible = false;
                }
                field("Serial No."; Rec."Serial No.")
                {
                    Visible = false;
                }
                field("Origin Country Code"; Rec."Origin Country Code")
                {
                    Visible = false;
                }
                field("Starting Date Availability"; Rec."Starting Date Availability")
                {
                }
                field("Finish Date Availability"; Rec."Finish Date Availability")
                {
                    Visible = false;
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
                    Visible = false;
                }
                field("Minimum Order Quantity"; Rec."Minimum Order Quantity")
                {
                    Visible = false;
                }
                field("Maximum Order Quantity"; Rec."Maximum Order Quantity")
                {
                    Visible = false;
                }
                field("Measuring Unit of Order Qty."; Rec."Measuring Unit of Order Qty.")
                {
                    Visible = false;
                }
                field("No. of Consumer Units"; Rec."No. of Consumer Units")
                {
                    Visible = false;
                }
                field("Packing Type"; Rec."Packing Type")
                {
                    Visible = false;
                }
                field("EAN of Substitutes"; Rec."EAN of Substitutes")
                {
                    Visible = false;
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
                    Visible = false;
                }
                field("Product Group Code DTB"; Rec."Product Group Code DTB")
                {
                }
                field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                {
                    Visible = false;
                }
                field("PLU Text"; Rec."PLU Text")
                {
                    Visible = false;
                }
                field("First Possible Order Date"; Rec."First Possible Order Date")
                {
                    Visible = false;
                }
                field("Last Possible Order Date"; Rec."Last Possible Order Date")
                {
                    Visible = false;
                }
                field("Earliest Delivery Date"; Rec."Earliest Delivery Date")
                {
                    Visible = false;
                }
                field("Latest Delivery Date"; Rec."Latest Delivery Date")
                {
                    Visible = false;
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
                field("Collection Code"; Rec."Collection Code")
                {
                    Visible = false;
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
                    Visible = false;
                }
                field(NOS; Rec.NOS)
                {
                    Visible = false;
                }
                field(Consignment; Rec.Consignment)
                {
                    Visible = false;
                }
                field("Private Brand"; Rec."Private Brand")
                {
                    Visible = false;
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
                    Visible = false;
                }
                field("Net Weight"; Rec."Net Weight")
                {
                    Visible = false;
                }
                field("Measuring Unit of Weights"; Rec."Measuring Unit of Weights")
                {
                    Visible = false;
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
                field(Function; Rec."Function")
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
                    Caption = 'Area';
                    Visible = false;
                }
                field(Responsibility; Rec.Responsibility)
                {
                    Caption = 'Responsibility';
                    Visible = false;
                }
                field(VAT; Rec.VAT)
                {
                    Visible = false;
                }
                field(Fedas; Rec.Fedas)
                {
                    Visible = false;
                }
                field("Picture No. 2"; Rec."Picture No. 2")
                {
                    Visible = false;
                }
                field("Picture No. 3"; Rec."Picture No. 3")
                {
                    Visible = false;
                }
                field("Picture No. 4"; Rec."Picture No. 4")
                {
                    Visible = false;
                }
                field("BTE Season Code"; Rec."BTE Season Code")
                {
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
                        CurrPage.SetSelectionFilter(INPRICATLine_LT);
                        INPRICATMgt_LC.SetIgnoreLine(INPRICATLine_LT, true);
                        CurrPage.Update(false);

                        /*statt:
                        CurrPage.SetSelectionFilter(INPRICATLine_LT);
                        if not INPRICATLine_LT.IsEmpty() then
                          INPRICATLine_LT.ModifyAll("No Process",true);
                        */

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
                        CurrPage.SetSelectionFilter(INPRICATLine_LT);
                        INPRICATMgt_LC.SetIgnoreLine(INPRICATLine_LT, false);
                        CurrPage.Update(false);

                        /*statt:
                        CurrPage.SetSelectionFilter(INPRICATLine_LT);
                        if not INPRICATLine_LT.IsEmpty() then
                          INPRICATLine_LT.ModifyAll("No Process",false);
                        */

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
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38558: replaced by GTINs. Switch to the new action immediately.';
                    ObsoleteTag = '26.3';
                }
                action(GTINs)
                {
                    ApplicationArea = All;
                    Caption = 'GTINs', Locked = true;
                    ToolTip = 'Open the list of GTIN Codes.';
                    Image = ListPage;
                    RunObject = page "Item Reference List";
                    RunPageLink = "Item No." = field("Item No. (internal)"),
                                  "Variant Code" = field("Variant Code (internal)"),
                                  "Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN");
                }
            }
        }
    }
}