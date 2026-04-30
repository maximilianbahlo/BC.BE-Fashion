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
                Editable = false;
                Visible = false;
            }
            field("BET FN Order Line No"; Rec."BET FN Order Line No")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
        }

        addafter("Item No.")
        {
            field("BET FN Item No 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Vendor Item No 50"; Rec."BET FN Vendor Item No 50")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }

        addafter(Description)
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Visible = false;
            }

            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
            }
            field("BET FN Vendor Colour Code"; Rec."BET FN Vendor Colour Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Vendor Colour Desc"; Rec."BET FN Vendor Colour Desc")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                ObsoleteState = Pending;
                ObsoleteReason = '#38558: replaced by BET FN GTIN Code, swtich to the new field immediately';
                ObsoleteTag = '26.3';
                Visible = false;
            }
            field("BET FN GTIN Code"; Rec."BET FN GTIN Code")
            {
                ApplicationArea = All;
            }
        }

        addafter("Qty. to Receive")
        {
            field("BET FN Change Outstanding Qty"; Rec."BET FN Change Outstanding Qty")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }

        addafter("Qty. per Unit of Measure")
        {
            field("BET FN Quantity To Rc Part QM"; Rec."BET FN Quantity To Rc Part QM")
            {
                ApplicationArea = All;
                Visible = false;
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
                    ToolTip = 'Enter Matrix';
                    Image = CalculateLines;
                    ShortcutKey = 'Alt+M';
                    Visible = false;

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
                    ToolTip = 'Get items from order';
                    Image = Item;
                    ShortcutKey = 'Shift+F11';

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
                    ToolTip = 'Insert not ordered line';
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
    trigger OnOpenPage()
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;

    var
        IsQSQuantEditable: Boolean;

    /// <summary>
    /// BETFNSetQSQuantEditable.
    /// </summary>
    /// <param name="QSQuantEditable_P">Boolean.</param>
    procedure BETFNSetQSQuantEditable(QSQuantEditable_P: Boolean)
    begin
        IsQSQuantEditable := QSQuantEditable_P;
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    [Obsolete('#39910 Pending removal - Remove. Use CheckLicense() in CU "BET FN License Check Mgt"', '27.0')]
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}
