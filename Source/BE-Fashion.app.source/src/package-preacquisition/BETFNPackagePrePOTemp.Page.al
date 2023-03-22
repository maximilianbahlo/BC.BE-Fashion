page 5581070 "BET FN Package Pre. P. O. Temp"
{
    Caption = 'Purchase Orders';
    PageType = List;
    SourceTable = "BET FN Package Pre. Purch. O.";
    SourceTableTemporary = true;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Transfer; Rec.Transfer)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this purchase order is to be assigned to the document.';
                }
                field("Purchase Order No."; Rec."Purchase Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the purchase order to assign to the document.';
                    Editable = false;
                }
                field("Purchase Order Quantity"; Rec."Purchase Order Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the outstanding and unassigned quantity of the purchase order.';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(TransferAction)
            {
                ApplicationArea = All;
                Caption = 'Transfer';
                ToolTip = 'The selected purchase orders will be transfered into the package preacquisition.';
                Image = SelectLineToApply;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                begin
                    CurrPage.Close();
                end;
            }
        }
    }

    procedure SetPurchaseOrder(var BETFNPackagePrePurchO: Record "BET FN Package Pre. Purch. O.")
    begin
        BETFNPackagePrePurchO.Reset();
        if BETFNPackagePrePurchO.FindSet(false, false) then
            repeat
                Rec.Init();
                Rec := BETFNPackagePrePurchO;
                Rec.Insert(false);
            until BETFNPackagePrePurchO.Next() = 0;
    end;

    procedure GetSelected(var BETFNPackagePrePurchO: Record "BET FN Package Pre. Purch. O.")
    begin
        Rec.Reset();
        Rec.SetRange(Transfer, true);
        if Rec.FindSet(false, false) then
            repeat
                BETFNPackagePrePurchO.Init();
                BETFNPackagePrePurchO := Rec;
                BETFNPackagePrePurchO.Insert(false);
            until Rec.Next() = 0;
    end;
}
