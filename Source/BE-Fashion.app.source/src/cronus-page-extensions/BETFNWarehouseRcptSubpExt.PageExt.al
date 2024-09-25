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
                ToolTip = 'Specifies the Order No.';
                Editable = false;
                Visible = false;
            }
            field("BET FN Order Line No"; Rec."BET FN Order Line No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Order Line No.';
                Editable = false;
                Visible = false;
            }
        }

        addafter("Item No.")
        {
            field("BET FN Item No 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Item No. 2.';
            }
            field("BET FN Vendor Item No"; Rec."BET FN Vendor Item No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Vendor Item No.';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#29271 Pending removal - field will be replaced with field BET FN Vendor Item No 50';
                ObsoleteTag = '23.1';

            }
            field("BET FN Vendor Item No 50"; Rec."BET FN Vendor Item No 50")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Vendor Item No.';
            }
        }

        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour.';
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour Description.';
            }

            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size.';
            }
        }

        addafter(Description)
        {
            field("BET FN Vendor Colour Code"; Rec."BET FN Vendor Colour Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Vendor Colour Code.';
                Visible = false;
            }
            field("BET FN Vendor Colour Desc"; Rec."BET FN Vendor Colour Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Vendor Colour Description.';
                Visible = false;
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the EAN Code.';
            }
        }

        addafter("Qty. to Receive")
        {
            field("BET FN Change Outstanding Qty"; Rec."BET FN Change Outstanding Qty")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if outstanding quantity should be changed.';
            }
        }

        addafter("Qty. per Unit of Measure")
        {
            field("BET FN Quantity To Rc Part QM"; Rec."BET FN Quantity To Rc Part QM")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the "Qty. to Receive Part QM".';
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
                    ToolTip = 'Enter Matrix';
                    Image = CalculateLines;
                    ShortcutKey = 'Alt+M';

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
    begin
        // [licensing]
        CheckLicence();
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
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}
