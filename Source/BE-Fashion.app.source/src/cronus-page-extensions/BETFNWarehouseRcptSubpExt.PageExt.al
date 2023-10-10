/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079240 "BET FN Warehouse Rcpt Subp Ext" extends "Whse. Receipt Subform"
{
    layout
    {
        modify("Source No.")
        {
            Visible = false;
        }
        modify("Source Document")
        {
            Visible = false;
        }

        addafter("Source No.")
        {
            field("BET FN Order No"; Rec."BET FN Order No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order No.';
                Editable = false;
                Visible = false;
            }
            field("BET FN Order Line No"; Rec."BET FN Order Line No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order Line No.';
                Editable = false;
                Visible = false;
            }
        }

        addafter("Item No.")
        {
            field("BET FN Item No 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
            }
            field("BET FN Vendor Item No"; Rec."BET FN Vendor Item No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Item No.';
            }
        }

        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }

            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
        }

        addafter(Description)
        {
            field("BET FN Vendor Colour Code"; Rec."BET FN Vendor Colour Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Colour Code.';
                Visible = false;
            }
            field("BET FN Vendor Colour Desc"; Rec."BET FN Vendor Colour Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Colour Description.';
                Visible = false;
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN Code.';
            }
        }

        addafter("Qty. to Receive")
        {
            field("BET FN Change Outstanding Qty"; Rec."BET FN Change Outstanding Qty")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if outstanding quantity should be changed.';
            }
        }

        addafter("Qty. per Unit of Measure")
        {
            field("BET FN Quantity To Rc Part QM"; Rec."BET FN Quantity To Rc Part QM")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "Qty. to Receive Part QM".';
                Visible = IsQSQuantEditable;
                Editable = IsQSQuantEditable;
            }
        }
    }

    actions
    {
        addfirst(processing)
        {
            group("BET FN Functions")
            {
                Caption = 'Functions';
                Image = "Action";
                action("BET FN Enter Matrix")
                {
                    ApplicationArea = All;
                    Caption = 'Enter Matrix';
                    Tooltip = 'Enter Matrix';
                    Image = CalculateLines;
                    ShortCutKey = 'Alt+M';

                    trigger OnAction()
                    var
                        WarehouseReceiptFunctions_LC: Codeunit "BET FN Warehouse Receipt Funcs";
                    begin
                        WarehouseReceiptFunctions_LC.CallEnterMatrix_FN(Rec);
                    end;
                }
                action("BET FN Get Items From Order")
                {
                    ApplicationArea = All;
                    Caption = 'Get items from order';
                    Tooltip = 'Get items from order';
                    Image = Item;
                    ShortCutKey = 'Shift+F11';

                    trigger OnAction()
                    var
                        WarehouseReceiptFunctions_LC: Codeunit "BET FN Warehouse Receipt Funcs";
                    begin
                        WarehouseReceiptFunctions_LC.GetOrderLinesFromReceiptLine_FN(Rec);

                        CurrPage.SaveRecord();
                        if Rec.FindLast() then;
                        CurrPage.Update(false);
                    end;
                }
                action("BET FN Insert Not Ordered Line")
                {
                    ApplicationArea = All;
                    Caption = 'Insert not ordered line';
                    Tooltip = 'Insert not ordered line';
                    Image = Insert;

                    trigger OnAction()
                    var
                        WarehouseReceiptFunctions_LC: Codeunit "BET FN Warehouse Receipt Funcs";
                    begin
                        WarehouseReceiptFunctions_LC.CallEnterNewSize_FN(Rec);
                    end;
                }
            }
        }
    }
    var
        IsQSQuantEditable: Boolean;

    procedure BETFNSetQSQuantEditable(QSQuantEditable_P: Boolean)
    begin
        IsQSQuantEditable := QSQuantEditable_P;
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;


}
