/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079236 "BET FN Warehouse Shpt Lt Ext" extends "Warehouse Shipment List"
{
    layout
    {
        addafter("No.")
        {
            field("BET FN Blocked"; Rec."BET FN Blocked")
            {
                ApplicationArea = All;
                Visible = false;
            }
            #region [pmde]
            field("BET FN Picking Type"; Rec."BET FN Picking Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the picking type.';
                Visible = false;
            }
            #endregion [pmde]
            field("BET FN Prepayment Necessary"; Rec."BET FN Prepayment Necessary")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Advance Prepayments"; Rec."BET FN Advance Prepayments")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }

        modify(Status)
        {
            Style = Attention;
            StyleExpr = StatusAttention_G;
        }

        addafter("Assignment Date")
        {
            field("BET FN Zone For Picking"; Rec."BET FN Zone For Picking")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Destination No"; Rec."BET FN Destination No")
            {
                ApplicationArea = All;
            }
        }

        addafter("Shipment Date")
        {
            field("BET FN Collective Delivery"; Rec."BET FN Collective Delivery")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Customer Name"; Rec."BET FN Customer Name")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Ship To Code"; Rec."BET FN Ship To Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Ship To Name"; Rec."BET FN Ship To Name")
            {
                ApplicationArea = All;
            }
            field("BET FN Ship To Name 2"; Rec."BET FN Ship To Name 2")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Ship To Address"; Rec."BET FN Ship To Address")
            {
                ApplicationArea = All;
            }
            field("BET FN Ship To Address 2"; Rec."BET FN Ship To Address 2")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Ship To City"; Rec."BET FN Ship To City")
            {
                ApplicationArea = All;
            }
            field("BET FN Ship To Contact"; Rec."BET FN Ship To Contact")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Ship To Posting Code"; Rec."BET FN Ship To Posting Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Ship To County"; Rec."BET FN Ship To County")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Ship To Cntry Rgn Code"; Rec."BET FN Ship To Cntry Rgn Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }

        addafter("Shipment Method Code")
        {
            field("BET FN Payment Terms Code"; Rec."BET FN Payment Terms Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Payment Method Code"; Rec."BET FN Payment Method Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Currency Code"; Rec."BET FN Currency Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Picking List Printed"; Rec."BET FN Picking List Printed")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN First Print D Pickg Lt"; Rec."BET FN First Print D Pickg Lt")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Per Order One Whse Shpt"; Rec."BET FN Per Order One Whse Shpt")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Charge Forward"; Rec."BET FN Charge Forward")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN No Printed"; Rec."BET FN No Printed")
            {
                ApplicationArea = All;
                BlankZero = true;
                Visible = false;
            }
            field("BET FN Total Quantity Outstd"; Rec."BET FN Total Quantity Outstd")
            {
                ApplicationArea = All;
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("BET FN Total Amount"; Rec."BET FN Total Amount")
            {
                ApplicationArea = All;
                BlankZero = true;
                Visible = false;
            }
            field("BET FN Total Amount LCY"; Rec."BET FN Total Amount LCY")
            {
                ApplicationArea = All;
                BlankZero = true;
                Visible = false;
            }
            field("BET FN Allocation Document No"; Rec."BET FN Allocation Document No")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
        modify("Re&lease")
        {
            Visible = false;
        }

        modify("Re&open")
        {
            Visible = false;
        }

        addafter("Re&open")
        {
            action("BET FN Re&lease (Selection)")
            {
                ApplicationArea = All;
                Caption = 'Release (Selection)';
                ToolTip = 'Release (Selection)';
                Image = ReleaseDoc;
                ShortcutKey = 'Ctrl+F9';

                trigger OnAction()
                var
                    WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
                    WhseShipmentReleFunctions_LC: Codeunit "BET FN Whse Shpt Rlse Funcs";
                begin
                    CurrPage.SetSelectionFilter(WarehouseShipmentHeader_LT);
                    WhseShipmentReleFunctions_LC.ReleaseWhsShipmInBatch_FN(WarehouseShipmentHeader_LT, true);
                    CurrPage.Update(false);
                end;
            }
            action("BET FN Re&open (Selection)")
            {
                ApplicationArea = All;
                Caption = 'Reopen (Selection)';
                ToolTip = 'Reopen (Selection)';
                Image = ReOpen;

                trigger OnAction()
                var
                    WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
                    WhseShipmentReleFunctions_LC: Codeunit "BET FN Whse Shpt Rlse Funcs";
                begin
                    CurrPage.SetSelectionFilter(WarehouseShipmentHeader_LT);
                    WhseShipmentReleFunctions_LC.ReopenWhsShipmInBatch_FN(WarehouseShipmentHeader_LT, true);
                    CurrPage.Update(false);
                end;
            }
        }

        addafter("F&unctions")
        {
            group("BET FN Print")
            {
                Caption = 'Print';
                action("BET FN Picking Document")
                {
                    ApplicationArea = All;
                    Caption = 'Picking Document';
                    ToolTip = 'Picking Document';
                    Image = Print;

                    trigger OnAction()
                    var
                        WhsShipHeader_LT: Record "Warehouse Shipment Header";
                        PickingDocument_LR: Report "BET FN Picking Document FN";
                    begin
                        Clear(WhsShipHeader_LT);
                        Clear(PickingDocument_LR);
                        CurrPage.SetSelectionFilter(WhsShipHeader_LT);
                        PickingDocument_LR.SetTableView(WhsShipHeader_LT);
                        PickingDocument_LR.RunModal();
                    end;
                }
            }
        }
        addlast(Category_Process)
        {
            actionref("BET FN Re&lease (Selection)_Promoted"; "BET FN Re&lease (Selection)")
            {
            }
            actionref("BET FN Re&open (Selection)_Promoted"; "BET FN Re&open (Selection)")
            {
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        StatusAttention_G := (Rec.Status = Rec.Status::Open);
    end;

    trigger OnOpenPage()
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;

    var
        StatusAttention_G: Boolean;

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
