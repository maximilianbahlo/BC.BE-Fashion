/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232554 "Customer Functions"
{
    // beterna KWE 16.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    /// <summary>
    /// Check if deletion is allowed (Customer hierarchy).
    /// </summary>
    /// <param name="Customer_PT">the customer that will be checked.</param>
    procedure CheckIfDeletionIsAllowed(var Customer_PT: Record Customer)
    var
        Customer_LT: Record Customer;
        CannotDeleteBecauseOutstandingSalesErr: Label 'You cannot delete %1 %2 because there is at least one outstanding Sales %3 for this customer.', Comment = '%1 %2 %3';
    begin
        // beterna KWE 16.08.2019
        // Übernommen aus TAB18 OnDelete().
        // Orig: Fashion BEDAV SF 14.03.16
        // Check Customer hierarchy
        Customer_LT.Reset();
        Customer_LT.SetCurrentKey("Head Establishment", "Organization Unit No.");
        Customer_LT.SetRange("Head Establishment", Customer_PT."No.");
        Customer_LT.SetFilter("No.", '<>%1', Customer_PT."No.");
        if not Customer_LT.IsEmpty() then
            Error(CannotDeleteBecauseOutstandingSalesErr, Customer_PT.TableCaption(), Customer_PT."No.", Customer_PT.FieldCaption(Customer_PT."Head Establishment"));

        Customer_LT.Reset();
        Customer_LT.SetCurrentKey("Head Establishment", "Organization Unit No.");
        Customer_LT.SetRange("Organization Unit No.", Customer_PT."No.");
        Customer_LT.SetFilter("No.", '<>%1', Customer_PT."No.");
        if not Customer_LT.IsEmpty() then
            Error(CannotDeleteBecauseOutstandingSalesErr, Customer_PT.TableCaption(), Customer_PT."No.", Customer_PT.FieldCaption(Customer_PT."Organization Unit No."));

        Customer_LT.Reset();
        Customer_LT.SetRange("Bill-to Customer No.", Customer_PT."No.");
        Customer_LT.SetFilter("No.", '<>%1', Customer_PT."No.");
        if not Customer_LT.IsEmpty() then
            Error(CannotDeleteBecauseOutstandingSalesErr, Customer_PT.TableCaption(), Customer_PT."No.", Customer_PT.FieldCaption(Customer_PT."Bill-to Customer No."));

    end;

    /// <summary>
    /// Reset "Customer No." on linked contacts.
    /// </summary>
    /// <param name="Customer_PT">source customer</param>
    procedure DeleteCustomerNoOnContacts(var Customer_PT: Record Customer)
    var
        Contact_LT: Record Contact;
    begin
        Contact_LT.SetCurrentKey("Customer No.");
        Contact_LT.SetRange("Customer No.", Customer_PT."No.");
        Contact_LT.ModifyAll("Customer No.", '');
    end;

    /// <summary>
    /// Delete supplier conditions for customer.
    /// </summary>
    /// <param name="Customer_PT">source customer</param>
    procedure DeleteSupplierConditions(var Customer_PT: Record Customer)
    var
        SupplierCondition_LT: Record "Supplier Condition";
    begin
        SupplierCondition_LT.Reset();
        SupplierCondition_LT.SetRange(Type, SupplierCondition_LT.Type::Customer);
        SupplierCondition_LT.SetRange("Source No.", Customer_PT."No.");
        SupplierCondition_LT.DeleteAll(true);
    end;
}

