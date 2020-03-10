codeunit 5232554 "Customer Functions"
{
    // beterna KWE 16.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CheckIfDeletionIsAllowed(var Customer_PT: Record Customer)
    var
        Customer_LT: Record Customer;
        CannotDeleteBecauseOutstandingSalesErr: Label 'You cannot delete %1 %2 because there is at least one outstanding Sales %3 for this customer.', Comment = '%1 %2 %3';
    begin
        // beterna KWE 16.08.2019
        // Übernommen aus TAB18 OnDelete().
        // Orig: Fashion BEDAV SF 14.03.16
        // Check Customer hierarchy
        with Customer_PT do begin
            Customer_LT.Reset();
            Customer_LT.SetCurrentKey("Head Establishment", "Organization Unit No.");
            Customer_LT.SetRange("Head Establishment", "No.");
            Customer_LT.SetFilter("No.", '<>%1', "No.");
            if not Customer_LT.IsEmpty() then
                Error(CannotDeleteBecauseOutstandingSalesErr, TableCaption(), "No.", FieldCaption("Head Establishment"));

            Customer_LT.Reset();
            Customer_LT.SetCurrentKey("Head Establishment", "Organization Unit No.");
            Customer_LT.SetRange("Organization Unit No.", "No.");
            Customer_LT.SetFilter("No.", '<>%1', "No.");
            if not Customer_LT.IsEmpty() then
                Error(CannotDeleteBecauseOutstandingSalesErr, TableCaption(), "No.", FieldCaption("Organization Unit No."));

            Customer_LT.Reset();
            Customer_LT.SetRange("Bill-to Customer No.", "No.");
            Customer_LT.SetFilter("No.", '<>%1', "No.");
            if not Customer_LT.IsEmpty() then
                Error(CannotDeleteBecauseOutstandingSalesErr, TableCaption(), "No.", FieldCaption("Bill-to Customer No."));
        end;
    end;

    [Scope('OnPrem')]
    procedure OnAfterDelete_FN(var Customer_PT: Record Customer)
    var
        Contact_LT: Record Contact;
        SupplierCondition_LT: Record "Supplier Condition";
    begin
        // beterna KWE 16.08.2019
        // Übernommen aus TAB18 OnDelete().
        with Customer_PT do begin
            Contact_LT.SetCurrentKey("Customer No.");
            Contact_LT.SetRange("Customer No.", "No.");
            Contact_LT.ModifyAll("Customer No.", '');

            SupplierCondition_LT.Reset();
            SupplierCondition_LT.SetRange(Type, SupplierCondition_LT.Type::Customer);
            SupplierCondition_LT.SetRange("Source No.", "No.");
            SupplierCondition_LT.DeleteAll(true);
        end;
    end;
}

