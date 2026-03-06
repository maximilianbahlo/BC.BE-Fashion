namespace BeTerna.Fashion.Test.Inventory;

using Microsoft.Inventory.Transfer;

codeunit 92129 ItemRequestAssert
{
    Access = Public;

    var
        LibraryAssert: Codeunit Assert;

    procedure VerifyItemRequestCompletelyDeleted(DocumentNo2: Code[20])
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        BETFNTransOrderRejection: Record "BET FN Trans Order Rejection";
    begin
        BETFNItemRequestHeader.Reset();
        BETFNItemRequestHeader.SetRange("No.", DocumentNo2);
        LibraryAssert.RecordIsEmpty(BETFNItemRequestHeader);

        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", DocumentNo2);
        LibraryAssert.RecordIsEmpty(BETFNItemRequestLine);

        BETFNTransOrderRejection.Reset();
        BETFNTransOrderRejection.SetRange("Document No.", DocumentNo2);
        LibraryAssert.RecordIsEmpty(BETFNTransOrderRejection);
    end;

    procedure VerifyItemRequestArchived(DocumentNo2: Code[20]; ArchivIsActive: Boolean)
    var
        BETFNItemRequestHeadArchiv: Record "BET FN Item Request Head Arch";
    begin
        BETFNItemRequestHeadArchiv.Reset();
        BETFNItemRequestHeadArchiv.SetRange("No.", DocumentNo2);

        if ArchivIsActive then
            LibraryAssert.RecordIsNotEmpty(BETFNItemRequestHeadArchiv)
        else
            LibraryAssert.RecordIsEmpty(BETFNItemRequestHeadArchiv);
    end;

    procedure VerifyVersionNumberIncreased(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    var
        BETFNItemRequestHeadArchiv: Record "BET FN Item Request Head Arch";
    begin
        BETFNItemRequestHeadArchiv.Reset();
        BETFNItemRequestHeadArchiv.SetRange("No.", BETFNItemRequestHeader."No.");
        BETFNItemRequestHeadArchiv.SetRange("Version No.", 1);
        LibraryAssert.RecordIsNotEmpty(BETFNItemRequestHeadArchiv);

        BETFNItemRequestHeadArchiv.Reset();
        BETFNItemRequestHeadArchiv.SetRange("No.", BETFNItemRequestHeader."No.");
        BETFNItemRequestHeadArchiv.SetRange("Version No.", 2);
        LibraryAssert.RecordIsNotEmpty(BETFNItemRequestHeadArchiv);
    end;

    procedure VerifyItemRequestFields(var BETFNItemRequestHeader: Record "BET FN Item Request Header"; DocStatus: Enum "BET FN Item Request Status"; BETFNItemRequestSetup: Record "BET FN Item Request Setup")
    var
        BETFNItemRequestLine: Record "BET FN Item Request Line";
    begin
        BETFNItemRequestHeader.Get(BETFNItemRequestHeader."No.");
        BETFNItemRequestHeader.TestField(Status, DocStatus);
        BETFNItemRequestHeader.TestField("Salesperson Code");
        BETFNItemRequestHeader.TestField("Location Code");
        if not BETFNItemRequestHeader."Is New Contact" then
            BETFNItemRequestHeader.TestField("Contact No.")
        else
            VerifyContactFields(BETFNItemRequestHeader, BETFNItemRequestSetup);

        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
        if BETFNItemRequestLine.FindSet() then
            repeat
                BETFNItemRequestLine.TestField("Item No.");
                BETFNItemRequestLine.TestField("Size Run");
                BETFNItemRequestLine.TestField("Size");
                BETFNItemRequestLine.TestField("Colour");
                BETFNItemRequestLine.TestField(Quantity);
                BETFNItemRequestLine.TestField("Unit Price");
            until BETFNItemRequestLine.Next() = 0;
    end;

    local procedure VerifyContactFields(BETFNItemRequestHeader: Record "BET FN Item Request Header"; BETFNItemRequestSetup: Record "BET FN Item Request Setup")
    begin
        if BETFNItemRequestSetup."Salesperson mandatory" then
            BETFNItemRequestHeader.TestField("Salesperson Code");
        if BETFNItemRequestSetup."Address mandatory" then
            BETFNItemRequestHeader.TestField(Address);
        if BETFNItemRequestSetup."Post-Code mandatory" then
            BETFNItemRequestHeader.TestField("Post Code");
        if BETFNItemRequestSetup."City mandatory" then
            BETFNItemRequestHeader.TestField(City);
        if BETFNItemRequestSetup."Country/Region mandatory" then
            BETFNItemRequestHeader.TestField("Country/Region Code");
        if BETFNItemRequestSetup."E-Mail mandatory" then
            BETFNItemRequestHeader.TestField("E-Mail");
        if BETFNItemRequestSetup."Phone No. mandatory" then
            BETFNItemRequestHeader.TestField("Phone No.");
    end;

    procedure VerifyTransferOrder(BETFNItemRequestHeader: Record "BET FN Item Request Header")
    var
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        TransferOrderNotFoundErr: Label 'Transfer Order for item request %2 not found.', Comment = '%1 = transfer order, %2 = Item Request Header';
        TransferOrderLineNotFoundErr: Label 'Transfer Order %1 %2 for item request %3 %4 not found.', Comment = '%1 = transfer order, %2 = transfer order line, %3 = item request, %4 = item request line';
        InequalQtyErr: Label 'The Quantity of transfer order %1 %2 and item request %3 %4 are inequal!', Comment = '%1 = transfer order, %2 = transfer order line, %3 = item request, %4 = item request line';
    begin
        TransferHeader.Reset();
        TransferHeader.SetRange("BET FN Source No", BETFNItemRequestHeader."No.");
        if TransferHeader.IsEmpty() then
            Error(TransferOrderNotFoundErr, BETFNItemRequestLine."Document No.");

        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
        if BETFNItemRequestLine.FindSet() then
            repeat
                TransferLine.Reset();
                TransferLine.SetRange("BET FN Source Type", Database::"BET FN Item Request Line");
                TransferLine.SetRange("BET FN Source No", BETFNItemRequestLine."Document No.");
                TransferLine.SetRange("BET FN Source Line No", BETFNItemRequestLine."Line No.");
                TransferLine.CalcSums(Quantity);

                if TransferLine.IsEmpty() then
                    Error(TransferOrderLineNotFoundErr, TransferLine."Document No.", TransferLine."Line No.", BETFNItemRequestLine."Document No.", BETFNItemRequestLine."Line No.");
                if TransferLine.Quantity <> BETFNItemRequestLine.Quantity then
                    Error(InequalQtyErr, TransferLine."Document No.", TransferLine."Line No.", BETFNItemRequestLine."Document No.", BETFNItemRequestLine."Line No.");
            until BETFNItemRequestLine.Next() = 0;
    end;

    procedure VerifyItemRequestQtyAfterTransOrdPost(BETFNItemRequestHeader: Record "BET FN Item Request Header"; IsSubset: Boolean)
    var
        TransferLine: Record "Transfer Line";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        QuantityNotEqualErr: Label 'Quantity of item request %1 and transfer order %2 are not equal!', Comment = '%1 = BETFNItemRequestHeaderNo, %2 = TransferHeaderNo';
        ShippedQuantityNotEqualErr: Label 'Shipped quantity of item request %1 and transfer order %2 are not equal!', Comment = '%1 = BETFNItemRequestHeaderNo, %2 = TransferHeaderNo';
        ReceivedQuantityNotEqualErr: Label 'Received quantity of item request %1 and transfer order %2 are not equal!', Comment = '%1 = BETFNItemRequestHeaderNo, %2 = TransferHeaderNo';
    begin
        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
        BETFNItemRequestLine.CalcSums(Quantity);
        BETFNItemRequestLine.CalcSums("Quantity Shipped");
        BETFNItemRequestLine.CalcSums("Quantity Received");

        TransferLine.Reset();
        TransferLine.SetRange("Derived From Line No.", 0);
        TransferLine.SetRange("BET FN Source Type", Database::"BET FN Item Request Line");
        TransferLine.SetRange("BET FN Source No", BETFNItemRequestHeader."No.");
        TransferLine.CalcSums(Quantity);
        TransferLine.CalcSums("Quantity Shipped");
        TransferLine.CalcSums("Quantity Received");

        if not TransferLine.IsEmpty() then begin
            if not IsSubset then
                LibraryAssert.AreEqual(BETFNItemRequestLine.Quantity, TransferLine.Quantity,
                StrSubstNo(QuantityNotEqualErr, BETFNItemRequestHeader."No.", TransferLine."Document No."));
            LibraryAssert.AreEqual(BETFNItemRequestLine."Quantity Shipped", TransferLine."Quantity Shipped",
            StrSubstNo(ShippedQuantityNotEqualErr, BETFNItemRequestHeader."No.", TransferLine."Document No."));
            LibraryAssert.AreEqual(BETFNItemRequestLine."Quantity Received", TransferLine."Quantity Received",
            StrSubstNo(ReceivedQuantityNotEqualErr, BETFNItemRequestHeader."No.", TransferLine."Document No."));
        end else begin
            BETFNItemRequestLine.TestField("Outstanding Quantity", 0);
            BETFNItemRequestLine.TestField("Quantity Shipped");
            BETFNItemRequestLine.TestField("Quantity Received");
        end;
    end;

    procedure VerifyItemRequestQtyAfterTransOrdRejection(BETFNItemRequestHeader: Record "BET FN Item Request Header"; IsForwarding: Boolean)
    var
        TransferLine: Record "Transfer Line";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        NoTransferOrderErr: Label 'No transfer order found for item request %1!', Comment = '%1 = Item Request Header No';
        InvalidQtyErr: Label 'The item request %1 has invalid quantities.',
        Comment = '%1 = BETFNItemRequestHeaderNo';
    begin
        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");

        BETFNItemRequestLine.CalcSums(Quantity);
        BETFNItemRequestLine.CalcSums("Outstanding Quantity");
        BETFNItemRequestLine.CalcSums("Quantity Shipped");
        BETFNItemRequestLine.CalcSums("Quantity Received");
        BETFNItemRequestLine.CalcSums("Canceled Quantity");

        if BETFNItemRequestLine.Quantity <> BETFNItemRequestLine."Outstanding Quantity" +
                                            BETFNItemRequestLine."Quantity Shipped" +
                                            BETFNItemRequestLine."Canceled Quantity"
        then
            Error(InvalidQtyErr, BETFNItemRequestHeader."No.");

        if IsForwarding then begin
            TransferLine.Reset();
            TransferLine.SetRange("Derived From Line No.", 0);
            TransferLine.SetRange("BET FN Source Type", Database::"BET FN Item Request Line");
            TransferLine.SetRange("BET FN Source No", BETFNItemRequestHeader."No.");

            if TransferLine.IsEmpty() then
                Error(NoTransferOrderErr, BETFNItemRequestHeader."No.");

            BETFNItemRequestLine.TestField("Canceled Quantity", 0);
            BETFNItemRequestLine.TestField("Outstanding Quantity");
        end else
            if BETFNItemRequestLine."Canceled Quantity" = 0 then
                Error(InvalidQtyErr, BETFNItemRequestHeader."No.")
    end;

}
